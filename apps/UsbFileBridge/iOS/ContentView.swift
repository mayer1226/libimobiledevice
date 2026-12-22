import SwiftUI

struct ContentView: View {
    @AppStorage("didCreateWelcomeFile") private var didCreateWelcomeFile = false
    @State private var documentsReady = false
    @State private var setupError: String?

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                Label("USB File Bridge", systemImage: "externaldrive.connected.to.line.below")
                    .font(.title2.weight(.semibold))

                Text("Thư mục tài liệu của app được chia sẻ với Files và có thể truy cập từ máy tính đã ghép đôi qua USB.")

                if let setupError {
                    Text("Không thể chuẩn bị thư mục chia sẻ: \(setupError)")
                        .foregroundStyle(.red)
                } else if documentsReady {
                    Label("Thư mục chia sẻ đã sẵn sàng.", systemImage: "checkmark.circle")
                        .foregroundStyle(.green)
                } else {
                    ProgressView("Đang chuẩn bị thư mục chia sẻ...")
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Chép file từ Files vào iPhone")
                        .font(.headline)
                    Text("Trong Files, mở Browse → On My iPhone → USB File Bridge. Chép file vào thư mục này.")

                    Text("Chép file giữa iPhone và Windows")
                        .font(.headline)
                    Text("Kết nối iPhone bằng cáp dữ liệu, mở khóa và chọn Trust. Trên Windows, mở USB File Bridge rồi tải lại thư mục.")
                }

                Spacer()
            }
            .padding(22)
            .navigationTitle("File Bridge")
        }
        .task {
            prepareSharedDocuments()
        }
    }

    private func prepareSharedDocuments() {
        do {
            let fileManager = FileManager.default
            let documents = try fileManager.url(
                for: .documentDirectory,
                in: .userDomainMask,
                appropriateFor: nil,
                create: true
            )
            try fileManager.createDirectory(at: documents, withIntermediateDirectories: true)

            if !didCreateWelcomeFile {
                let welcomeFile = documents.appendingPathComponent("Bat-dau-USB-File-Bridge.txt")
                if !fileManager.fileExists(atPath: welcomeFile.path) {
                    let instructions = """
                    USB File Bridge

                    Chép file vào thư mục này trong ứng dụng Files để truyền sang Windows.
                    Các file được chép từ Windows cũng sẽ xuất hiện tại đây.
                    Bạn có thể xóa file hướng dẫn này sau khi sử dụng.
                    """
                    try Data(instructions.utf8).write(to: welcomeFile, options: .withoutOverwriting)
                }
                didCreateWelcomeFile = true
            }

            setupError = nil
            documentsReady = true
        } catch {
            setupError = error.localizedDescription
            documentsReady = false
        }
    }
}

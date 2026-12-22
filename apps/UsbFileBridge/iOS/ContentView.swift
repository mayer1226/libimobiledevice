import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                Label("USB File Bridge", systemImage: "externaldrive.connected.to.line.below")
                    .font(.title2.weight(.semibold))

                Text("Thư mục tài liệu của app được chia sẻ với Files và có thể truy cập từ máy tính đã ghép đôi qua USB.")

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
    }
}

# USB File Bridge iOS

The **Build USB File Bridge iOS** GitHub Actions workflow builds an arm64 iPhone
app without signing and uploads `USB-File-Bridge-unsigned.ipa` as an artifact.
Download the artifact from the successful workflow run, sign the IPA with your
own signing tool and certificate, and install it on the iPhone. The artifact is
retained for 30 days. GitHub may require you to sign in to download artifacts.

The IPA is unsigned and cannot be installed until it is signed. It has not been
tested on a physical iPhone by the workflow. The app requires iOS 16 or newer.
Its bundle identifier is `com.connect.usbfilebridge`; if your signing tool
changes that identifier, the Windows client must use the installed identifier
instead of the hardcoded original identifier.

After installation, launch the app once. It creates its Documents folder and a
welcome file if needed, and shows an error if preparation fails. Move files to
**Files > On My iPhone > USB File Bridge**. The Windows application also needs
a compatible `afcclient.exe` and its runtime DLLs to transfer files via a
trusted USB connection.

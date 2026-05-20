# Cisco Secure Client Autologin Tool

**For Cisco Secure Client 5 VPN (Windows only)**

This simple VBScript automatically logs you into Cisco Secure Client VPN by entering your password **and accepting the Terms of Use popup**.

---

### How it Works

The script performs the following steps:
1. Launches Cisco Secure Client
2. Activates the application window
3. Navigates to the password field using Tab and Enter
4. Types your saved password and presses Enter
5. **Waits for the "Terms of Use" / Usage Conditions popup to appear**
6. **Automatically accepts the Terms of Use by sending a second Enter key**

This eliminates the need to manually type your password and click "Accept" every time.

---

### Setup Instructions

1. Copy the file `Cisco_Autologin.vbs` to your computer.
2. Edit the script and replace `YOUR_PASSWORD` with your actual password (keep the quotation marks).
3. Update the installation path if Cisco Secure Client is not installed on `C:` drive.
4. Save the file.
5. Double-click the `.vbs` file to run it.

---

### Disclaimer

**By using this script, you agree that the author is not responsible for any damage or loss resulting from its use.**  
The script is provided **"as is"** without any warranties. Use at your own risk.

The author shall not be liable for any direct, indirect, incidental, special, exemplary, or consequential damages. By using this script you automatically agree to these terms.

---

### Credit
Original script by **paveleremin**  
Modified to include automatic **Terms of Use acceptance**.

---

**Security Note:** Never share your script file containing your real password.

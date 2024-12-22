import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

// VerificationScreen (Halaman verifikasi kode)
class VerificationScreen extends StatefulWidget {
  @override
  _VerificationScreenState createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  TextEditingController _pinController = TextEditingController();
  bool isButtonEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text('Complete Profile', style: TextStyle(color: Colors.black)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Step 3 From 3',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 4,
                    color: Colors.blueAccent,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 4,
                    color: Colors.blueAccent,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 4,
                    color: Colors.grey[300],
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            Text(
              'Verification Security Code',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Please enter the security code again to confirm',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 40),

            // PinCodeTextField
            PinCodeTextField(
              appContext: context,
              length: 6,
              controller: _pinController, // Menggunakan controller
              obscureText: true,
              obscuringCharacter: '*',
              keyboardType: TextInputType.number,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.underline,
                fieldWidth: 40,
                inactiveColor: Colors.grey,
                activeColor: Colors.blue,
              ),
              onChanged: (value) {
                setState(() {
                  isButtonEnabled = value.length == 6; // Mengaktifkan tombol jika panjang input 6 karakter
                });
              },
            ),
            SizedBox(height: 20),


            // Next Button
            ElevatedButton(
              onPressed: isButtonEnabled
                  ? () {
                // Navigasi ke halaman SetUpSuccessScreen setelah verifikasi berhasil
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SetUpSuccessScreen()),
                );
              }
                  : null, // Tombol tidak aktif jika belum 6 digit
              style: ElevatedButton.styleFrom(
                backgroundColor: isButtonEnabled ? Colors.blue[100] : Colors.blue[50], // Warna tombol berubah sesuai status
                foregroundColor: Colors.blue, // Warna teks
                minimumSize: Size(double.infinity, 50), // Tombol lebar penuh
              ),
              child: Text(
                'Next',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// SetUpSuccessScreen (Halaman "Set up Successful")
class SetUpSuccessScreen extends StatefulWidget {
  @override
  _SetUpSuccessScreenState createState() => _SetUpSuccessScreenState();
}

class _SetUpSuccessScreenState extends State<SetUpSuccessScreen> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Bagian Logo Kocek di atas
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Kocek',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.green,
                      child: Text(
                        'EN',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                Spacer(),

                // Bagian Icon Checkmark dan pesan sukses di tengah
                Column(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: Colors.green,
                      size: 80,
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Set up Successful',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'You can now use and enjoy the features of Kocek directly!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                Spacer(),

                // Tombol "Start Kocek Now!" di bawah
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      isLoading = true;
                    });

                    // Simulasi proses setup dengan delay
                    Future.delayed(Duration(seconds: 3), () {
                      setState(() {
                        isLoading = false;
                      });
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Mengganti 'primary' dengan 'backgroundColor'
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Start Kocek Now!',
                        style: TextStyle(fontSize: 18),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Overlay untuk loading
          if (isLoading)
            Container(
              color: Colors.black54,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Wait a moment...\nWe will set up it for you :)',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

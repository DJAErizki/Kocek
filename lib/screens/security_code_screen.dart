import 'package:flutter/material.dart';

class SecurityCodeScreen extends StatefulWidget {
  @override
  _SecurityCodeScreenState createState() => _SecurityCodeScreenState();
}

class _SecurityCodeScreenState extends State<SecurityCodeScreen> {
  List<String> _pin = List.generate(6, (_) => ""); // Tempat penyimpanan digit PIN
  List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode()); // Fokus untuk tiap digit
  bool _obscurePin = true;
  bool isButtonEnabled = false;

  void _checkPinInput() {
    setState(() {
      isButtonEnabled = _pin.every((digit) => digit.isNotEmpty);
    });
  }

  @override
  void dispose() {
    // Dispose focus nodes ketika tidak diperlukan lagi
    _focusNodes.forEach((focusNode) => focusNode.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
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
              'Step 2 From 3',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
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
              'Make Security Code',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Keep your account and transactions secure',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 32),

            // PIN Input Display with Eye Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Container(
                  width: 40,
                  height: 40,
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey),
                  ),
                  child: TextField(
                    focusNode: _focusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    obscureText: _obscurePin,
                    maxLength: 1,
                    onChanged: (value) {
                      setState(() {
                        _pin[index] = value;
                      });

                      // Beralih ke kotak berikutnya secara otomatis
                      if (value.isNotEmpty && index < 5) {
                        _focusNodes[index + 1].requestFocus();
                      }

                      _checkPinInput();
                    },
                    style: TextStyle(fontSize: 24),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      counterText: "",
                    ),
                  ),
                );
              }),
            ),

            SizedBox(height: 16),

            // Eye Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(
                    _obscurePin ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePin = !_obscurePin;
                    });
                  },
                ),
              ],
            ),
            Spacer(),

            // Next Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isButtonEnabled
                    ? () {
                  // Navigasi ke VerificationScreen
                  Navigator.pushNamed(context, '/verification');
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isButtonEnabled
                      ? Colors.blueAccent
                      : Colors.blueAccent.withOpacity(0.5),
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Next',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

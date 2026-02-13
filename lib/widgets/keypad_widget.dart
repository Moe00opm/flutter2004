import 'package:flutter/material.dart';

class KeypadWidget extends StatelessWidget {
  final Function(String) onKeyPressed;
  final bool isLoginScreen;

  const KeypadWidget({
    super.key,
    required this.onKeyPressed,
    this.isLoginScreen = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKey('1', subText: 'ABC'),
              _buildKey('2', subText: 'DEF'),
              _buildKey('3'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKey('4', subText: 'GHI'),
              _buildKey('5', subText: 'JKL'),
              _buildKey('6', subText: 'MNO'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKey('7', subText: 'PQRS'),
              _buildKey('8', subText: 'TUV'),
              _buildKey('9', subText: 'WXYZ'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 80),
              _buildKey('0'),
              const SizedBox(width: 80),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKey(String number, {String? subText}) {
    return GestureDetector(
      onTap: () => onKeyPressed(number),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white, // خلفية بيضاء
          borderRadius: BorderRadius.circular(20), // تقوس اكبر
          border: Border.all(
            color: const Color(0xFF2E7D32).withOpacity(0.3), // اخضر فاتح للحدود
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2E7D32).withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              number,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32), // اخضر غامق للارقام
              ),
            ),
            if (subText != null && subText.isNotEmpty)
              Text(
                subText,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF2E7D32).withOpacity(0.7), // اخضر شفاف
                ),
              ),
          ],
        ),
      ),
    );
  }
}
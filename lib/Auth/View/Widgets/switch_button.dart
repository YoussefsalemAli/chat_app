import 'package:flutter/material.dart';

class ToggleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const ToggleButton({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 40,
        decoration: BoxDecoration(
          border: BorderDirectional(
            bottom: BorderSide(
              width: 3,
              color: selected
                  ? const Color.fromARGB(255, 3, 55, 128)
                  : Colors.white,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: selected
                  ? const Color.fromARGB(255, 3, 55, 128)
                  : Colors.black,
              size: 30,
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: selected ? FontWeight.bold : FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

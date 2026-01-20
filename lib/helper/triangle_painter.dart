import 'package:flutter/material.dart';
import 'package:foodie/utils/consts.dart';

class Trianglepainter extends CustomPainter {
  // ignore: prefer_typing_uninitialized_variables
  var mSize;
  Trianglepainter(this.mSize);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint();
    paint.color = SECONDARY_COLOR;

    var upPath = Path();
    upPath.moveTo(mSize.width / 3, 0);
    upPath.lineTo(mSize.width, 0);
    upPath.lineTo(mSize.width, mSize.height / 3);
    upPath.close();

    var downPath = Path();
    downPath.moveTo(0, (mSize.height / 5) * 3);
    downPath.lineTo(0, mSize.height);
    downPath.lineTo(mSize.width / 3 * 2, mSize.height);
    downPath.close();

    canvas.drawPath(upPath, paint);
    canvas.drawPath(downPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

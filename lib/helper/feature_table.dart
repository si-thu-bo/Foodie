import 'package:flutter/material.dart';
import 'package:foodie/models/product_model.dart';
import 'package:foodie/utils/consts.dart';

class FeatureTable extends StatelessWidget {
  final Product product;
  const FeatureTable({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    String colors = product.colors.join(',');
    return Table(
      border: TableBorder.all(color: NOMAL_COLOR),
      children: [
        TableRow(
          children: [_makeTableTitle('Feature'), _makeTableTitle('Value')],
        ),
        TableRow(
          children: [_makeTableData('Size'), _makeTableData('26,27,28,29')],
        ),
        TableRow(children: [_makeTableData('Color'), _makeTableData(colors)]),
        TableRow(
          children: [_makeTableData('Size'), _makeTableData('26,27,28,29')],
        ),
        TableRow(children: [_makeTableData('Color'), _makeTableData(colors)]),
        TableRow(
          children: [_makeTableData('Size'), _makeTableData('26,27,28,29')],
        ),
        TableRow(children: [_makeTableData('Color'), _makeTableData(colors)]),
      ],
    );
  }

  _makeTableTitle(text) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'Title',
            color: ACCENT_COLOR,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  _makeTableData(text) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'Title',
            color: NOMAL_COLOR,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

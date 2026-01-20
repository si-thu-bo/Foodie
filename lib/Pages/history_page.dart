import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodie/models/history_model.dart';
import 'package:foodie/providers/ApiProvider.dart';
import 'package:foodie/utils/vary.dart';
import 'package:foodie/utils/consts.dart';

class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    final histories = ref.watch(historyProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Orders')),
      body: Column(
        children: [
          histories.when(
            data: (histories) {
              if (histories.isEmpty) {
                return Center(child: Text('No orders found'));
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: histories.length,
                  itemBuilder:
                      (context, index) => _buildOrder(histories[index]),
                ),
              );
            },
            error: (error, stackTrace) => Center(child: Text('Error: $error'),),
            loading: () => Center(child: CircularProgressIndicator(),),
          ),
        ],
      ),
    );
  }

  _buildOrder(History history) {
    return SizedBox(
      child: ExpansionTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(Vary.getDate(history.created)),
            Text('${history.total} Ks '),
          ],
        ),
        children: [
          ...List.generate(
            history.items.length,
            (index) => _buildOrderItem(history.items[index]),
          ),
        ],
      ),
    );
  }

  _buildOrderItem(Item item) {
    return Container(
      color: NOMAL_COLOR,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(3)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network(item.images[0], width: 100, height: 50),
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Column(
                  children: [
                    Text(
                      item.name,
                      style: TextStyle(
                        fontFamily: 'Title',
                        fontSize: 20.0,
                        color: NOMAL_COLOR,
                      ),
                    ),
                    Text(
                      "${item.price} * ${item.count} = ${item.price * item.count} Ks",
                      style: TextStyle(
                        fontFamily: 'Title',
                        fontSize: 16.0,
                        color: NOMAL_COLOR,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:southsea_cinema/widgets/basket_button.dart';

class OrdersScreen extends StatefulWidget {
    const OrdersScreen({super.key});

    @override
  State<StatefulWidget> createState() {
    return _OrdersScreenState();
  }
}

class _OrdersScreenState extends State<OrdersScreen> {
    List<Booking> _book = [];
    bool _loading = true;
    String _errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    try {

    } catch (e) {
        
    }
  }


}
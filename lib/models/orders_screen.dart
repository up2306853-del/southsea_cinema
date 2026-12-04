import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:southsea_cinema/widgets/basket_button.dart';
import 'package:southsea_cinema/widgets/orders_button.dart';


class OrdersScreen extends StatefulWidget {
    const OrdersScreen({super.key});

    @override
  State<StatefulWidget> createState() {
    return _OrdersScreenState();
  }
}

class _OrdersScreenState extends State<OrdersScreen> {
    List<Booking> _booking = [];
    bool _loading = true;
    String _errorMessage = '';

  @override
  Widget build(BuildContext context) {
    final Widget body;
    if(_loading) {
        body = const Center(child: CircularProgressIndicator());
    } else if (_errorMessage.isNotEmpty) {
        body = Center(child: Text(_errorMessage));
    } else if (_booking.isEmpty) {
        body = const Center(
            child: Padding(
                padding: EdgeInsets.symmetric(vertical: 32.0),
                child: Text(
                    'No bookings yet',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                )),
        );
    } else {
        body = ListView.builder(
            itemCount: _booking.length,
            itemBuilder: (BuildContext context,int index) {
              return _buildOrderCard(_booking[index]);
            });
    }
    return body;
  }

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    try {
        final List<Booking> booking = 
            await CinemaDatabase.instance.getAllOrders();
        if (!mounted) {
            return;
        }
        setState(() {
          _booking = booking;
          _loading = false;
        });
    } catch (error) {
        if (!mounted) {
            return;
        }
        setState(() {
          _errorMessage = 'Could not load booking: $error';
          _loading = false;
        });
        
    }
  }

  Widget _buildOrderCard(Booking book){
    return Card(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Padding(
            padding: const EdgeInsetsGeometry.all(16.0),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                            Text(
                                'Booking #${book.bookingNumber}',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('£${book.total.toStringAsFixed(2)}'),
                        ],                            
                    ),
                    const SizedBox(height: 4),
                    Text(book.summary),
                    const SizedBox(height: 4),
                    Text(
                        book.date,
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                    )
                ],
            )),
    );
  }


}
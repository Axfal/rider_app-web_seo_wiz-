import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/route/routes_name.dart';
import '../model/orders_model.dart';
import '../provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<RiderProvider>(context, listen: false);
      provider.currentOrder();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final provider = Provider.of<RiderProvider>(context, listen: false);
      provider.currentOrder();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RiderProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4511E),
        title: Text(
          "Rider App",
          style: GoogleFonts.poppins(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white, size: 28),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            onSelected: (value) {
              if (value == "onHold") {
                provider.onHoldOrders();
              } else if (value == "currentOrders") {
                provider.currentOrder();
              } else if (value == "cancelledOrders") {
                provider.getCancelledOrder();
              } else if (value == "logout") {
                provider.logout();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RoutesName.login,
                  (route) => false,
                );
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem<String>(
                value: "currentOrders",
                child: Text(
                  "Current Orders",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const PopupMenuItem<String>(
                value: "onHold",
                child: Text(
                  "On Hold Orders",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const PopupMenuItem<String>(
                value: "cancelledOrders",
                child: Text(
                  "Cancelled Orders",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const PopupMenuItem<String>(
                value: "logout",
                child: Text(
                  "Logout",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ],
      ),
      body: provider.load
          ? const Center(child: CupertinoActivityIndicator())
          : (provider.orders.isEmpty)
          ? Center(
              child: Text(
                'No orders found',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
            )
          : SafeArea(
              child: RefreshIndicator(
                backgroundColor: const Color(0xFFF4511E),
                color: Colors.white,
                onRefresh: () {
                  if (provider.title == 'On Hold Orders') {
                    return provider.onHoldOrders();
                  } else if (provider.title == 'Current Orders') {
                    return provider.currentOrder();
                  } else if (provider.title == 'Cancelled Orders') {
                    return provider.getCancelledOrder();
                  }
                  return Future.value();
                },
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 24,
                  ),
                  itemCount: provider.orders.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          provider.title ?? '',
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFF4511E),
                          ),
                        ),
                      );
                    }
                    final order = provider.orders[index - 1];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RoutesName.orderDetails,
                          arguments: {
                            'orderNumber': order.id ?? '',
                            'clientName': order.client?.name ?? "Unknown",
                            'clientPhone':
                                order.client?.phone?.isNotEmpty == true
                                ? order.client!.phone!.join(", ")
                                : "XXX",
                            'clientAddress': order.client?.address ?? "XXX",
                            'paymentMethod': order.paymentMethod ?? '',
                            'totalAmount': order.totalAmount ?? 0.0,
                            'status': order.status ?? '',
                            'products':
                                order.products
                                    ?.map(
                                      (p) => {
                                        'name': p.product?.name ?? '',
                                        'qty': p.quantity ?? 0,
                                        'price': p.price ?? 0.0,
                                      },
                                    )
                                    .toList() ??
                                [],
                          },
                        );
                      },
                      child: OrderCard(order: order),
                    );
                  },
                ),
              ),
            ),
    );
  }
}

class OrderCard extends StatelessWidget {
  final Order order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final client = order.client;
    final phone = client?.phone?.isNotEmpty == true
        ? client!.phone!.first
        : "N/A";

    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.deepOrangeAccent.withValues(
                    alpha: 0.2,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 32,
                    color: Color(0xFFF4511E),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        client?.name ?? 'Unknown Client',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        phone,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: order.status == "Order Started"
                        ? Colors.green[600]
                        : Colors.orangeAccent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status ?? 'Pending',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.local_shipping_outlined,
                      size: 20,
                      color: Colors.deepOrangeAccent,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        'Order #: ${order.orderNumber ?? "N/A"}',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.deepOrangeAccent,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    order.duration ?? 'Unknown duration',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

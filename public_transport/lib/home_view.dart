import 'package:flutter/material.dart';
import 'package:public_transport/widgets.dart/buy_ticket.dart';
import 'widgets.dart/app_bar.dart';
import 'widgets.dart/route_header.dart';
import 'widgets.dart/route_info.dart';
import 'widgets.dart/seat_grid.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 189, 180, 56),
              Color.fromARGB(255, 41, 41, 41),
              Color(0xFF121212),
            ],
            stops: [0.0, 0.2, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              CustomAppBar(),
              SizedBox(height: 20),
              RouteHeader(),
              SizedBox(height: 12),
              RouteInfoBar(),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SeatGrid(selectedSeats: ['A1', 'A15']),
              ),
              BuyTicketButton(),
            ],
          ),
        ),
      ),
    );
  }
}
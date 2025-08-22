import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../providers/vehicle_provider.dart';
import '../widgets/vehicle_card.dart';
import '../widgets/stats_card.dart';
import 'vehicle_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Carrega dados mockados quando a tela é inicializada
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VehicleProvider>().loadMockData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // Logo SVG com padding para não ficar colada nas bordas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SvgPicture.asset(
                'assets/images/Logo Site.svg',
                height: 48,
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.transparent, // Transparente para o gradiente
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF2c3e50), // --primary-color
                Color(0xFF3498db), // --secondary-color
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              // TODO: Navegar para tela de adicionar veículo
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Funcionalidade será implementada na próxima etapa'),
                ),
              );
            },
            tooltip: 'Adicionar Veículo',
          ),
        ],
      ),
      body: Consumer<VehicleProvider>(
        builder: (context, vehicleProvider, child) {
          if (vehicleProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final vehicles = vehicleProvider.searchVehicles(_searchQuery);
          final totalVehicles = vehicleProvider.vehicles.length;
          final totalValue = vehicleProvider.vehicles.fold<double>(
            0, (sum, vehicle) => sum + (vehicle.price * vehicle.stockQuantity)
          );

          return Column(
            children: [
              // Barra de pesquisa
              Container(
                padding: const EdgeInsets.all(16),
                color: const Color(0xFFF1F5F9), // Azul muito claro
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Pesquisar veículos...',
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF64748B)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
              ),

              // Cards de estatísticas
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: StatsCard(
                        title: 'Total de Veículos',
                        value: totalVehicles.toString(),
                        icon: Icons.directions_car,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: StatsCard(
                        title: 'Valor Total',
                        value: 'R\$ ${totalValue.toStringAsFixed(2)}',
                        icon: Icons.attach_money,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),

              // Lista de veículos
              Expanded(
                child: vehicles.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isEmpty
                                  ? 'Nenhum veículo cadastrado'
                                  : 'Nenhum veículo encontrado para "$_searchQuery"',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: vehicles.length,
                        itemBuilder: (context, index) {
                          final vehicle = vehicles[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                                                          child: VehicleCard(
                                vehicle: vehicle,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => VehicleDetailsScreen(vehicle: vehicle),
                                    ),
                                  );
                                },
                              ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

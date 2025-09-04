import 'package:flutter/material.dart';
import 'package:petcareclinic/booking.dart';
import 'package:petcareclinic/clinic_detail.dart';

class Clinic {
  final String name;
  final String location;
  final String status;
  final String imageUrl;

  Clinic({
    required this.name,
    required this.location,
    required this.status,
    required this.imageUrl,
  });
}

class ClinicListScreen extends StatefulWidget {
  @override
  _ClinicListScreenState createState() => _ClinicListScreenState();
}

class _ClinicListScreenState extends State<ClinicListScreen> {
  List<Clinic> clinics = [
    Clinic(
      name: 'Praktek Dokter Hewan RNA Petcare',
      location: 'Kab. Bekasi',
      status: 'Online',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbGhduFjMO4xGdWlcdF92wDTCQ4MXN9YITZA&s',
    ),
    Clinic(
      name: 'Petshop BS',
      location: 'Kab. Bekasi',
      status: 'Offline',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRPbpnePja4UGHxLXLzg0DqajS4FozXU4o-1g&s',
    ),
    Clinic(
      name: 'Petshop Maman Rabbit Mania (MRM)',
      location: 'Kab. Bekasi',
      status: 'Online',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiuLs74-7WdVEHPmb4uZ5oIXPUcq8NN1yARA&s',
    ),
    Clinic(
      name: 'Pono Petshop',
      location: 'Kab. Bekasi',
      status: 'Online',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRX-rnpVXVNAshM9rPf7ylV_GBcZdJZphhorg&s',
    ),
    Clinic(
      name: 'Karina Petcare Praktek Dokter hewan',
      location: 'Kab. Bekasi',
      status: 'Online',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbiEtpmdfhIz01ne-dKNhfqfsoa4Op3k1Wrw&s',
    ),
  ];

  List<Clinic> filteredClinics = [];

  @override
  void initState() {
    super.initState();
    filteredClinics = clinics;
  }

  void _filterClinics(String query) {
    final filteredList =
        clinics.where((clinic) {
          final nameLower = clinic.name.toLowerCase();
          final locationLower = clinic.location.toLowerCase();
          final queryLower = query.toLowerCase();
          return nameLower.contains(queryLower) ||
              locationLower.contains(queryLower);
        }).toList();

    setState(() {
      filteredClinics = filteredList;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('List Pet Care'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            color: Color(0xFFFFF99A),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                onChanged: _filterClinics,
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: filteredClinics.length,
              itemBuilder: (context, index) {
                final clinic = filteredClinics[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => ClinicDetailScreen(clinic: clinic),
                      ),
                    );
                  },
                  child: Card(
                    margin: EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomLeft: Radius.circular(12),
                          ),
                          child: Image.network(
                            clinic.imageUrl,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  clinic.name,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      size: 16,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(width: 4),
                                    Text(clinic.location),
                                  ],
                                ),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      size: 12,
                                      color:
                                          clinic.status == 'Online'
                                              ? Colors.green
                                              : Colors.red,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      clinic.status,
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => BookingScreen(
                                                clinicName: clinic.name,
                                                location: clinic.location,
                                                imageUrl: clinic.imageUrl,
                                              ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green[800],
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                    ),
                                    child: Text('Book an appointment'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:my_first_app/config/config.dart';
import 'package:http/http.dart' as http;
import 'package:my_first_app/model/response/trip_get_res.dart';
import 'package:my_first_app/pages/profile.dart';
import 'package:my_first_app/pages/trip.dart';

class ShowTripPage extends StatefulWidget {
  int cid = 0;
  ShowTripPage({super.key, required this.cid});

  @override
  State<ShowTripPage> createState() => _ShowTripPageState();
}

class _ShowTripPageState extends State<ShowTripPage> {
  String url = '';
  List<TripGetRespone> tripGetRespone = [];
  late Future<void> loadData;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Configuration.getConfig().then((config) {
      url = config['apiEndpoint'];
    });
    loadData = getTrips();
  }

  @override
  Widget build(BuildContext context) {
    log(widget.cid.toString());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('รายการทริป'),
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              if (value == 'profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(idx: widget.cid),
                  ),
                );
              } else if (value == 'logout') {
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(child: Text('ข้อมูลส่วนตัว'), value: 'profile'),
              PopupMenuItem(child: Text('ออกจากระบบ'), value: 'logout'),
            ],
          ),
        ],
      ),
      body: FutureBuilder(
        future: loadData,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            //wairing
            return Center(child: CircularProgressIndicator());
          }
          //done
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text('ปลายทาง'),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: FilledButton(
                        onPressed: () async {
                          await getTrips();
                          setState(() {});
                        },
                        child: const Text('ทั้งหมด'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: FilledButton(
                        onPressed: () async {
                          await getTrips();
                          log("เอเชีย");
                          List<TripGetRespone> europTrips = [];
                          for (var trip in tripGetRespone) {
                            if (trip.destinationZone == 'เอเชีย') {
                              europTrips.add(trip);
                            }
                          }
                          setState(() {
                            tripGetRespone = europTrips;
                          });
                        },
                        child: const Text('เอเชีย'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: FilledButton(
                        onPressed: () async {
                          await getTrips();
                          log("ยุโรป");
                          List<TripGetRespone> europTrips = [];
                          for (var trip in tripGetRespone) {
                            if (trip.destinationZone == 'ยุโรป') {
                              europTrips.add(trip);
                            }
                          }
                          setState(() {
                            tripGetRespone = europTrips;
                          });
                        },
                        child: const Text('ยุโรป'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: FilledButton(
                        onPressed: () async {
                          await getTrips();
                          log("อาเซียน");
                          List<TripGetRespone> europTrips = [];
                          for (var trip in tripGetRespone) {
                            if (trip.destinationZone ==
                                'เอเชียตะวันออกเฉียงใต้') {
                              europTrips.add(trip);
                            }
                          }
                          setState(() {
                            tripGetRespone = europTrips;
                          });
                        },
                        child: const Text('อาเซียน'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: FilledButton(
                        onPressed: () async {
                          await getTrips();
                          log("ไทย");
                          List<TripGetRespone> europTrips = [];
                          for (var trip in tripGetRespone) {
                            if (trip.destinationZone == 'ประเทศไทย') {
                              europTrips.add(trip);
                            }
                          }
                          setState(() {
                            tripGetRespone = europTrips;
                          });
                        },
                        child: const Text('ไทย'),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  children: tripGetRespone.map((e) {
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                      margin: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                        top: 12,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 12),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  child: Image.network(
                                    e.coverimage,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SizedBox(height: 120, width: 160);
                                    },
                                    height: 120,
                                    width: 160,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('ประเทศไทย${e.country}'),
                                      Text('ระยะเวลา${e.duration}วัน'),
                                      Text('ราคา${e.price} บาท'),
                                      FilledButton(
                                        onPressed: () => gotoTrip(e.idx),
                                        child: const Text(
                                          'รายละเอียดเพิ่มเติม',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                  // children: [
                  //

                  // ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void gotoTrip(int idex) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TripPage(idx: idex)),
    );
  }

  Future<void> getTrips() async {
    // http.get(Uri.parse("$url/trips")).then((value) {
    //   log(value.body);
    //   setState(() {
    //     tripGetRespone = tripGetResponeFromJson(value.body);
    //     log(tripGetRespone.length.toString());
    //   });
    // });

    var config = await Configuration.getConfig();
    url = config['apiEndpoint'];

    var res = await http.get(Uri.parse('$url/trips'));
    tripGetRespone = tripGetResponeFromJson(res.body);
    log(tripGetRespone.length.toString());
  }
}

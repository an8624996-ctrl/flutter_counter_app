


import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key, required String title});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  int _value = 0;
  int _currentIndex = 0;

  void add(){

    setState(() {

      _value++;


    });
  }

  void sub(){

    setState(() {

      if(_value > 0){

        _value--;

      }
    });
  }

  void reset(){

    setState(() {

      _value = 0;

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      //This is one of the design of AppBar



      backgroundColor: Colors.grey[1000],

      appBar: AppBar(
        elevation: 5,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [Colors.grey,Colors.blue
                ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,

            ),
          ),
        ),
        title: Text("Counter Page",
          style: TextStyle(color: Colors.black,
            fontSize: 18,
          fontWeight: FontWeight.bold,
          ),
        ),
      ),


      //This is one of the design of Body


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              height: 170,
              width: 170,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black,
                  width: 1,
                ),
                shape: BoxShape.circle,
                color: Colors.teal,

                boxShadow: const[
                  BoxShadow(
                    color: Colors.teal,
                    blurRadius: 0,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Text(
                _value.toString(),
                style: TextStyle(
                    color: Colors.amber,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign:TextAlign.center,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: Colors.grey,
                      width: 1,
                    ),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
                    child: Text("Alhamdulillah",
                      style: TextStyle(color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                SizedBox(width: 20),
                Container(
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: Colors.grey,
                      width: 1,
                    ),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
                    child: Text("Subhanallah",
                      style: TextStyle(color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                SizedBox(width: 20),
                Container(
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: Colors.grey,
                      width: 1,
                    ),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
                    child: Text("Allahuakbar",
                      style: TextStyle(color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

              ],
            ),

            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  heroTag: "add",
                    onPressed: add,
                  backgroundColor: Colors.redAccent[100],
                  child: Icon(Icons.add,color: Colors.black),
                ),

                FloatingActionButton(
                  heroTag: "sub",
                  onPressed: sub,
                  backgroundColor: Colors.redAccent[100],
                  child: Icon(Icons.remove,color: Colors.black),
                ),

                FloatingActionButton(
                  heroTag: "reset",
                  onPressed: reset,
                  backgroundColor: Colors.redAccent[100],
                  child: Icon(Icons.refresh,color: Colors.black),
                ),


              ],
            )
          ],
        ),
      ),

      //This is one of the design of BottomNavigationBar

     bottomNavigationBar: BottomNavigationBar(
       currentIndex: _currentIndex,
         backgroundColor: Colors.white,
         selectedItemColor: Colors.teal,
         unselectedItemColor: Colors.grey,
         onTap: (index){
         setState(() {
           _currentIndex=index;
           
         });
         },
         items: const[
           BottomNavigationBarItem(icon: Icon(Icons.save),label:"Save"),
           BottomNavigationBarItem(icon: Icon(Icons.dashboard),label: "Custom"),
           BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile Page"),
         ],
     ),

    );
  }
}

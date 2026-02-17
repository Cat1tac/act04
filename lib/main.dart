import 'package:flutter/material.dart';

void main() => runApp(MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application name
      title: 'Stateful Widget',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // A widget that will be started on the application startup
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  //initial couter value
  int _counter = 0;
  int _lastCount = 0;
  double _max = 100;
  double _min = 0;
  String _previoustext = 'Count Log';
  final textController = TextEditingController();
  final txt = TextEditingController();
  final scroll = ScrollController();

  @override
  void dispose(){
    textController.dispose();
    super.dispose();
  }
  void inecrement(){
    if (_counter != _max){
      setState(() {_lastCount = _counter;});
      setState(() {_counter++;});
      update();
    }
  }

  void decrement(){
    if (_counter != _min){
      setState(() {_lastCount = _counter;});
      setState(() {_counter--;});
      update();
    }
  }
  void resetCount() {
    setState(() {_lastCount = _counter;});
    setState((){_counter = 0;});
    update();
  }
  void setCountFromText(){
    int? num = int.tryParse(textController.text);
    if (num != null){
      if (_counter + num <= 100){
        setState(() {_lastCount = _counter;});
        setState(() {_counter += num;});
        update();
      }
    }
  }

  Color setColor() {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.black;
  }

  void updateText() {
    setState(() {_previoustext = _previoustext + '\nLogged count: $_counter';});
    txt.text = _previoustext;
    scroll.animateTo(
      scroll.position.maxScrollExtent, 
      duration: const Duration(milliseconds: 200), 
      curve: Curves.easeOut,
    );
  }
  void update(){
    updateText();
    setColor();
    alertmsg();
  }
  void undo(){
    setState(() {_counter = _lastCount;});
  }
  void alertmsg(){
    if (_counter == 50 || _counter == 100){
      String msg = '';
      if (_counter == 50){
        msg = 'You have reached 50!';
      }
      if(_counter == 100){
        msg = 'You have reached 100!!';
      }
      showDialog(context: context, 
        builder: (ctx) => AlertDialog(
          title: const Text("Alert Dialog"),
          content:  Text(msg),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text("okay"),
            )
          ]
        )
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(   
    appBar: AppBar(
      title: const Text('Stateful Widget'),
    ),
    body: Column(
      
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Container(
            color: const Color.fromARGB(255, 159, 193, 221),
            child: Text(
            //displays the current number
              '$_counter',
              style: TextStyle(fontSize: 50.0, color: setColor()),
            ),
          ),
        ),
        Slider(
            min: _min,
            max: _max,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {_lastCount = _counter;});
              setState(() {
                _counter = value.toInt();
              });
              update();
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          Center(
            child: Container(
              color: Colors.white,
              child: Text(
              //displays the current number
                _counter != _max ? '' : "Max number Reached",
                style: TextStyle(fontSize: 50.0),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: inecrement,
                child: const Text('Increase count'),
              ),
              ElevatedButton(
                onPressed: decrement,
                child: const Text('Drcrease count'),
              ),
            ],
          ),
          
          ElevatedButton(
            onPressed: resetCount,
           child: const Text('Reset count'),
          ),
          SizedBox(
            width: 230,
            child: TextField(
              controller: textController,
              decoration: InputDecoration(
                border:OutlineInputBorder(),
                hintText: 'Enter Increment amount'
              ),
            ),
          ),
          ElevatedButton(
            onPressed: setCountFromText,
            child: const Text('Use Text Input'),
          ),
          ElevatedButton(
            onPressed: undo,
           child: const Text('Undo'),
          ),
          SizedBox(
            width: 200,
            height: 200,
            child: TextField(
              readOnly: true,
              controller: txt,
              scrollController: scroll,
              keyboardType: TextInputType.multiline,
              minLines: 1,
              maxLines: null,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              )
            )
          ),
        ],
      ),
    );
  }
}

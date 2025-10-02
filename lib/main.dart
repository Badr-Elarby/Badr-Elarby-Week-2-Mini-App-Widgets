import 'package:flutter/material.dart';

void main() {
  runApp(const WidgetCatalogApp());
}

class WidgetCatalogApp extends StatelessWidget {
  const WidgetCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Widget Catalog',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WidgetCatalogHomePage(),
    );
  }
}

class WidgetCatalogHomePage extends StatelessWidget {
  const WidgetCatalogHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widget Catalog')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SliderDemo(),
          SizedBox(height: 20),
          AnimatedCrossFadeDemo(),
          SizedBox(height: 20),
          RichTextDemo(),
          SizedBox(height: 20),
          DraggableScrollableSheetDemo(),
          SizedBox(height: 20),
          CarouselViewDemo(),
        ],
      ),
    );
  }
}

class SliderDemo extends StatefulWidget {
  const SliderDemo({super.key});

  @override
  State<SliderDemo> createState() => _SliderDemoState();
}

class _SliderDemoState extends State<SliderDemo> {
  double _sliderValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Slider Widget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text('Value: ${_sliderValue.toStringAsFixed(2)}'),
            Slider(
              value: _sliderValue,
              min: 0.0,
              max: 1.0,
              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Container(
              height: 50,
              color: Colors.blue.withOpacity(_sliderValue),
              child: const Center(
                child: Text(
                  'Opacity controlled by slider',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DraggableScrollableSheetDemo extends StatelessWidget {
  const DraggableScrollableSheetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'DraggableScrollableSheet Widget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Tap the button to show a draggable scrollable sheet with a list of items.',
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (BuildContext context) {
                    return DraggableScrollableSheet(
                      expand: false,
                      builder:
                          (
                            BuildContext context,
                            ScrollController scrollController,
                          ) {
                            return Container(
                              color: Colors.white,
                              child: ListView.builder(
                                controller: scrollController,
                                itemCount: 20,
                                itemBuilder: (BuildContext context, int index) {
                                  return ListTile(title: Text('Item $index'));
                                },
                              ),
                            );
                          },
                    );
                  },
                );
              },
              child: const Text('Show Draggable Sheet'),
            ),
          ],
        ),
      ),
    );
  }
}

class CarouselViewDemo extends StatelessWidget {
  const CarouselViewDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CarouselView Widget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('A horizontal carousel displaying colored containers.'),
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: CarouselView(
                itemExtent: 200,
                children: [
                  Container(
                    color: Colors.red,
                    child: const Center(
                      child: Text(
                        'Item 1',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.green,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.blue,
                    child: const Center(
                      child: Text(
                        'Item 3',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.yellow,
                    child: const Center(
                      child: Text(
                        'Item 4',
                        style: TextStyle(color: Colors.black, fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedCrossFadeDemo extends StatefulWidget {
  const AnimatedCrossFadeDemo({super.key});

  @override
  State<AnimatedCrossFadeDemo> createState() => _AnimatedCrossFadeDemoState();
}

class _AnimatedCrossFadeDemoState extends State<AnimatedCrossFadeDemo> {
  bool _isFirst = true;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AnimatedCrossFade Widget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isFirst = !_isFirst;
                });
              },
              child: const Text('Toggle'),
            ),
            const SizedBox(height: 16),
            AnimatedCrossFade(
              duration: const Duration(seconds: 1),
              firstChild: Container(
                height: 100,
                color: Colors.red,
                child: const Center(
                  child: Text(
                    'First Child',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              secondChild: Container(
                height: 100,
                color: Colors.green,
                child: const Center(
                  child: Text(
                    'Second Child',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              crossFadeState: _isFirst
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
            ),
          ],
        ),
      ),
    );
  }
}

class RichTextDemo extends StatelessWidget {
  const RichTextDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'RichText Widget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 16, color: Colors.black),
                children: [
                  TextSpan(text: 'This is '),
                  TextSpan(
                    text: 'bold',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: ' and this is '),
                  TextSpan(
                    text: 'italic',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                  TextSpan(text: ' and this is '),
                  TextSpan(
                    text: 'colored',
                    style: TextStyle(color: Colors.blue),
                  ),
                  TextSpan(text: '.'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

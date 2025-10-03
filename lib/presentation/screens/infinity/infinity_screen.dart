import 'package:flutter/material.dart';

class CustomImg extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  const CustomImg({
    super.key,
    required this.url,
    this.height = 100,
    this.width = 100,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInImage.assetNetwork(
      placeholder:
          'assets/images/cartoon-snail-loading-loading-gif-animation_2734139.png!sw800',
      image: url,
      height: height,
      width: width,
      fit: BoxFit.cover,
      fadeInDuration: const Duration(milliseconds: 600),
    );
  }
}

class InfinityScreen extends StatefulWidget {
  const InfinityScreen({super.key});

  @override
  State<InfinityScreen> createState() => _InfinityScreenState();
}

class _InfinityScreenState extends State<InfinityScreen> {
  List<int> imagesId = [1, 2, 3, 4, 5, 6];
  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: ListView.builder(
          itemCount: imagesId.length,

          itemBuilder: (context, index) {
            return SizedBox(
              width: screen.width,
              height: 300,
              child: CustomImg(
                url: 'https://picsum.photos/id/${imagesId[index]}/1080/1920',
              ),
            );
          },
        ),
      ),
    );
  }
}

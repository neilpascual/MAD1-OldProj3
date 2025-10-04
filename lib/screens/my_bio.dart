import 'package:flutter/material.dart';

class myBiography extends StatefulWidget {
  const myBiography({super.key});

  @override
  State<myBiography> createState() => _myBiographyState();
}

class _myBiographyState extends State<myBiography> {
  bool showBio = false;

  String aboutMe =
      """I am a tall, affable young man with a penchant for humor and a passion for creativity. Standing head and shoulders above most, my height often becomes a topic of conversation, but it's my jovial nature and quick wit that truly define me. Laughter has always been my favored language, and I cherish every opportunity to bring smiles to the faces of those around me.

A dedicated third-year college student, I am fervently pursuing my academic aspirations. The pursuit of knowledge and the thrill of learning have always been my driving force, propelling me to delve into subjects that captivate my curiosity. It's this hunger for understanding that keeps me engaged and motivated, seeking out challenges that expand my horizons.

Beyond the classroom, my true passion lies in the world of art. Drawing has become an inseparable part of my life, a creative outlet through which I can express my innermost thoughts and emotions. Whether it's with a pencil and paper or through digital mediums, I find solace in bringing images to life, each stroke imbued with a piece of my soul. The process is not just a hobby; it's a form of meditation, a space where I can lose myself in the flow of creativity.

When not engrossed in the world of art, I find solace in the realm of videos. From thought-provoking documentaries to lighthearted web series, I relish the diverse spectrum of visual storytelling. It's a realm where I can immerse myself in different perspectives, explore new cultures, and find inspiration for my own creative endeavors. Through this medium, I connect with narratives that leave a lasting impact, reminding me of the power that storytelling holds.

One facet of my life that is particularly significant to me is my role as a return missionary in our church. Having spent time away from home, I had the privilege of engaging with diverse communities, experiencing cultures that broadened my worldview. This experience not only deepened my faith but also instilled in me a profound appreciation for the richness of human connection. It taught me the importance of service, compassion, and understanding in building meaningful relationships.

While my days are filled with academic pursuits and creative endeavors, my evenings often unfold with the company of cherished friends and family. It's in these moments that my inner joker truly shines. I take delight in regaling those around me with tales and anecdotes, injecting levity into every situation. There's a unique joy in being the person who can elicit laughter, in finding the humor that unites us all.

In essence, I am a tall, creative, and intellectually curious individual, finding joy in laughter, art, and the pursuit of knowledge. As a return missionary, I carry with me the lessons of service and compassion, striving to build bridges of understanding in a world that often craves connection. With each day, I seek to leave a mark, not only through my academic pursuits but through the laughter and creativity I share with those around me.""";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Bio'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20.0),
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/neil_aron.jpg'),
              ),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showBio = !showBio;
                });
              },
              child: const Text('View My Bio'),
            ),
            if (showBio)
              Container(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  aboutMe,
                  style: TextStyle(fontSize: 18.0),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

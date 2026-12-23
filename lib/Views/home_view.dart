import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:session_1/Controllers/app_controller.dart';
import 'package:session_1/model/quote.dart';
import 'package:session_1/services/quoteapi.dart';

class homeScreen extends ConsumerStatefulWidget {
  const homeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _homeScreenState();
}

class _homeScreenState extends ConsumerState<homeScreen> {
  QuoteModel quote = QuoteModel(quote: "man jadda wajad", author: "random guy");
  bool isLoading = false;

  Future<void> fetchQuote() async {
    setState(() {
      isLoading = true;
    });
    quote =
        await QuoteAPI().fetchRandomQuote() ??
        QuoteModel(quote: "", author: "unknown");

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchQuote();
  }

  @override
  Widget build(BuildContext context) {
    final account = ref.read(userProvider);
    String name = account.user?.name ?? "User";
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        backgroundColor: Colors.yellow[200], // UI FIX 2: pale yellow app bar
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            account.signOut();
            if (mounted && !account.isUserSignedIn) {
              Navigator.pushReplacementNamed(context, "/login");
            }
          },
          icon: Icon(Icons.logout_outlined, color: Colors.red, size: 30),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            isLoading
                ? CircularProgressIndicator()
                : Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(
                        255,
                        143,
                        240,
                        193,
                      ), // UI FIX 3: mint quote box
                      borderRadius: BorderRadius.circular(16),
                    ),
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    margin: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // quote
                        Text(
                          quote.quote,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        //author
                        Text(
                          quote.author,
                          style: TextStyle(fontWeight: FontWeight.w200),
                        ),
                      ],
                    ),
                  ),
            SizedBox(height: 40), // UI FIX 6: was 200, too much empty space
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    "https://img.magnific.com/free-photo/little-cat-sitting-grass_1150-17019.jpg",
                  ),
                ),
                // Container(
                //   width: 200,
                //   height: 200,
                //   decoration: BoxDecoration(
                //     shape: BoxShape.circle,
                //     image: DecorationImage(
                //       image: NetworkImage(
                //         "https://img.magnific.com/free-photo/little-cat-sitting-grass_1150-17019.jpg",
                //       ),
                //       fit: BoxFit.cover,
                //     ),
                //   ),
                // ),
                SizedBox(height: 10),
                Text(
                  "Welcome, $name",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ), // UI FIX 7: bold + gap under the avatar
                // ElevatedButton(onPressed: () {}, child: Text("")),
                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    // Navigator.pushReplacementNamed(context, "/toDo");
                    Navigator.pushNamed(context, "/toDo");
                    //  Navigator.pushReplacement(
                    //   context,
                    //   MaterialPageRoute(builder: (ctx) => TodoScreen()),
                    // );
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (ctx) => TodoScreen()),
                    // );
                  },
                  child: Text("Go to To-DO List"), // UI FIX 8: default size
                ),
                SizedBox(height: 10), // UI FIX 8: gap between the buttons

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "/counter");
                  },
                  child: Text("Go to Counter Page"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

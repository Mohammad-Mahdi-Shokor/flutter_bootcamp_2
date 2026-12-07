class QuoteModel {
  final String quote;
  final String author;

  QuoteModel({required this.quote, required this.author});

  factory QuoteModel.fromMapToQuote(Map<String, dynamic> map) {
    return QuoteModel(
      quote: map["quote"]?.toString() ?? "",
      author: map["author"]?.toString() ?? "Unknown",
    );
  }
}

class Invoice {
  String id;
  String clientId;
  String caseId;
  double amount;
  DateTime date;
  String description;

  Invoice({
    required this.id,
    required this.clientId,
    required this.caseId,
    required this.amount,
    required this.date,
    required this.description,
  });
}

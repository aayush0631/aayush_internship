class BankAccount {

  final String owner;
  double _balance;        // private — not accessible outside this file
  late double _interestRate;
  int _transactionCount=0;
  static late int noOfAccount;


  BankAccount(this.owner, double initialBalance)
    : _balance = initialBalance;

  void deposit(double amount) {
    if (amount <= 0) throw ArgumentError('Amount must be positive');
    _balance += amount;
    _transactionCount++;
    print('Deposited ${amount.toStringAsFixed(2)}');
  }

  bool withdraw(double amount) {
    if (amount <= 0 || amount > _balance) return false;
    _balance -= amount;
    _transactionCount++;
    return true;
  }

  double get balance => _balance;

  set interestRate(double interest){
    if(interest <0 || interest>1){print('interest rate should be between 0 and 1');}
    _interestRate=interest;
  }

  double get interestRate => _interestRate;

  int get transactionCount => _transactionCount;

}

void main (){
  BankAccount account1=BankAccount('aayush', 10000);
  account1.deposit(10000);
  print(account1._balance);
}
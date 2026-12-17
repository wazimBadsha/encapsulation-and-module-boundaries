use encapsulation_and_module_boundaries::account::Account;

fn main() {
    let mut account = Account::new(1_000).expect("valid opening balance");
    account.deposit(250).expect("valid deposit");

    println!("Balance through public API: {}", account.balance());
}

mod account {
    pub struct Account {
        balance: i64,
    }

    impl Account {
        pub fn new(balance: i64) -> Self {
            Self { balance }
        }
    }
}

fn main() {
    let value = account::Account::new(1_000);

    // Expected compiler privacy error: this field is private to account.
    println!("{}", value.balance);
}

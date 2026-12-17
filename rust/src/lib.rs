//! A small library demonstrating Rust module visibility.

pub mod account {
    /// The type is public, but its state is private to this module hierarchy.
    pub struct Account {
        balance: i64,
    }

    impl Account {
        pub fn new(opening_balance: i64) -> Result<Self, &'static str> {
            if opening_balance < 0 {
                return Err("opening balance cannot be negative");
            }

            Ok(Self {
                balance: opening_balance,
            })
        }

        pub fn deposit(&mut self, amount: i64) -> Result<(), &'static str> {
            if amount <= 0 {
                return Err("deposit must be positive");
            }

            self.balance += amount;
            Ok(())
        }

        pub fn balance(&self) -> i64 {
            self.balance
        }
    }
}

#[cfg(test)]
mod tests {
    use crate::account::Account;

    #[test]
    fn public_api_preserves_the_state_boundary() {
        let mut account = Account::new(1_000).expect("valid opening balance");
        account.deposit(250).expect("valid deposit");
        assert_eq!(account.balance(), 1_250);
    }

    #[test]
    fn invalid_inputs_are_rejected() {
        assert!(Account::new(-1).is_err());

        let mut account = Account::new(0).expect("zero is valid");
        assert!(account.deposit(0).is_err());
    }
}

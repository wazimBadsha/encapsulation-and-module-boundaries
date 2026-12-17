package com.example.account;

public final class Account {
    private long balance;

    public Account(long openingBalance) {
        if (openingBalance < 0) {
            throw new IllegalArgumentException("opening balance cannot be negative");
        }
        this.balance = openingBalance;
    }

    public void deposit(long amount) {
        if (amount <= 0) {
            throw new IllegalArgumentException("deposit must be positive");
        }
        this.balance += amount;
    }

    public long balance() {
        return balance;
    }
}

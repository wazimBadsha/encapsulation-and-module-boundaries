package com.example.consumer;

import com.example.account.Account;

public final class Demo {
    private Demo() {
    }

    public static void main(String[] args) {
        Account account = new Account(1_000);
        account.deposit(250);

        if (account.balance() != 1_250) {
            throw new IllegalStateException("unexpected balance");
        }

        System.out.println("Balance through public API: " + account.balance());
    }
}

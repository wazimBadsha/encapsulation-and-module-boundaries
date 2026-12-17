package com.example.consumer;

import com.example.account.Account;

public final class Consumer {
    public static void main(String[] args) {
        Account account = new Account(1_000);

        // Expected compiler error: balance has private access in Account.
        System.out.println(account.balance);
    }
}

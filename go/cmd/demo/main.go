package main

import (
	"fmt"
	"log"

	"github.com/wazimbadsha/encapsulation-and-module-boundaries/go/account"
)

func main() {
	account, err := account.NewAccount(1_000)
	if err != nil {
		log.Fatal(err)
	}

	if err := account.Deposit(250); err != nil {
		log.Fatal(err)
	}

	fmt.Println("Balance through exported API:", account.Balance())
}

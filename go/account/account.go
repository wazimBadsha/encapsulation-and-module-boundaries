// Package account exposes a small API while keeping its state unexported.
package account

import "errors"

var (
	ErrNegativeOpeningBalance = errors.New("opening balance cannot be negative")
	ErrInvalidDeposit         = errors.New("deposit must be positive")
)

type Account struct {
	balance int64
}

func NewAccount(openingBalance int64) (*Account, error) {
	if openingBalance < 0 {
		return nil, ErrNegativeOpeningBalance
	}

	return &Account{balance: openingBalance}, nil
}

func (a *Account) Deposit(amount int64) error {
	if amount <= 0 {
		return ErrInvalidDeposit
	}

	a.balance += amount
	return nil
}

func (a *Account) Balance() int64 {
	return a.balance
}

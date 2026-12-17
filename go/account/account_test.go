package account_test

import (
	"errors"
	"testing"

	"github.com/wazimbadsha/encapsulation-and-module-boundaries/go/account"
)

func TestPublicAPI(t *testing.T) {
	t.Parallel()

	got, err := account.NewAccount(1_000)
	if err != nil {
		t.Fatalf("NewAccount() error = %v", err)
	}

	if err := got.Deposit(250); err != nil {
		t.Fatalf("Deposit() error = %v", err)
	}

	if got.Balance() != 1_250 {
		t.Fatalf("Balance() = %d, want 1250", got.Balance())
	}
}

func TestInvalidInput(t *testing.T) {
	t.Parallel()

	if _, err := account.NewAccount(-1); !errors.Is(err, account.ErrNegativeOpeningBalance) {
		t.Fatalf("NewAccount(-1) error = %v, want %v", err, account.ErrNegativeOpeningBalance)
	}

	got, err := account.NewAccount(0)
	if err != nil {
		t.Fatalf("NewAccount(0) error = %v", err)
	}
	if err := got.Deposit(0); !errors.Is(err, account.ErrInvalidDeposit) {
		t.Fatalf("Deposit(0) error = %v, want %v", err, account.ErrInvalidDeposit)
	}
}

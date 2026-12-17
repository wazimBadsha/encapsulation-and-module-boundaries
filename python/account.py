"""A module-level state example for demonstrating Python visibility conventions."""

_balance = 1_000

__all__ = ["balance", "deposit"]


def balance() -> int:
    """Return the current balance through the intended public API."""
    return _balance


def deposit(amount: int) -> int:
    """Increase the balance through the intended public API."""
    if amount <= 0:
        raise ValueError("amount must be positive")

    global _balance
    _balance += amount
    return _balance

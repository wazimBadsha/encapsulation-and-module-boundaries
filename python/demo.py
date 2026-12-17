"""Demonstrate that an underscore-prefixed module attribute is still accessible."""

import account


def main() -> None:
    print("Initial balance through public API:", account.balance())
    print("Internal attribute is still readable:", account._balance)

    # This direct assignment is intentionally an anti-pattern used to expose
    # the runtime behavior being discussed. Application code should use APIs.
    account._balance = -50
    print("Public API observes externally modified module state:", account.balance())


if __name__ == "__main__":
    main()

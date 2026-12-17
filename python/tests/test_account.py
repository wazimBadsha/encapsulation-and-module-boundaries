import unittest

import account


class AccountModuleTests(unittest.TestCase):
    def setUp(self) -> None:
        self.original_balance = account._balance

    def tearDown(self) -> None:
        account._balance = self.original_balance

    def test_public_api_updates_balance(self) -> None:
        self.assertEqual(account.balance(), 1_000)
        self.assertEqual(account.deposit(250), 1_250)
        self.assertEqual(account.balance(), 1_250)

    def test_non_positive_deposit_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            account.deposit(0)

    def test_underscore_attribute_is_accessible_and_assignable(self) -> None:
        account._balance = -5
        self.assertEqual(account.balance(), -5)

    def test_all_documents_wildcard_import_surface(self) -> None:
        self.assertEqual(account.__all__, ["balance", "deposit"])
        self.assertNotIn("_balance", account.__all__)


if __name__ == "__main__":
    unittest.main()

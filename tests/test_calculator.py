import unittest

from app.calculator import add_numbers, subtract_numbers, multiply_numbers, divide_numbers


class TestCalculator(unittest.TestCase):

    def test_add(self):
        self.assertEqual(add_numbers(2, 3), 5)
        self.assertEqual(add_numbers(-1, 1), 0)

    def test_subtract(self):
        self.assertEqual(subtract_numbers(7, 4), 3)

    def test_multiply(self):
        self.assertEqual(multiply_numbers(6, 5), 30)

    def test_divide(self):
        self.assertEqual(divide_numbers(10, 4), 2.5)

    def test_divide_by_zero(self):
        with self.assertRaises(ValueError):
            divide_numbers(1, 0)


if __name__ == "__main__":
    unittest.main()

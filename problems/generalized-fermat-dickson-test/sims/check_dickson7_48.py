"""Exact n=7 certificate, reusing the pinned Dickson witness checker."""
import sys
from check_dickson48 import witness

if __name__ == '__main__':
    if hasattr(sys, 'set_int_max_str_digits'):
        sys.set_int_max_str_digits(0)
    witness(7, 69650321979931910130518296056249604838410,
            196002643346460554954903773880698489798657, 5, 3)

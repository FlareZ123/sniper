#!/usr/bin/env python3
"""Compare the full positive-marker support histogram with literal minima."""
from argparse import ArgumentParser
from collections import Counter
from itertools import product
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from naples_aggregate79 import literal_minima
from naples_support79 import marker_counts, substitute


def verify(nmax: int = 6) -> None:
    if nmax < 1:
        raise ValueError("nmax must be positive")
    _, _, marked = marker_counts(nmax)
    total_words = total_pairs = 0
    for n in range(1, nmax + 1):
        literal = Counter()
        for preference in product(range(1, n + 1), repeat=n):
            literal.update(sum(budget > 0 for budget in strategy)
                           for strategy in literal_minima(preference))
        predicted = Counter(substitute(marked[n]))
        predicted += Counter()
        assert literal == predicted, (n, literal, predicted)
        words, pairs = n ** n, sum(literal.values())
        total_words += words
        total_pairs += pairs
        print(f"n={n}: histogram={dict(sorted(literal.items()))}; "
              f"words={words}; minimal_pairs={pairs}; "
              f"marker_monomials={len(marked[n])}")
    print(f"PASS: {total_words} words, {total_pairs} minimal pairs "
          f"through n={nmax}")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--n", type=int, default=6)
    verify(parser.parse_args().n)

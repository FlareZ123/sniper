"""Independent small-instance audit of the K=5,6,7 orbit certificate encoding.

For each balanced tiny shape, feed every literal assignment code to the orbit
verifier and compare its answer with a direct labelled-graph BFS. Then compare
the C++ generator's certificate/null decision with the same brute-force answer.
"""
from itertools import product
from pathlib import Path
import json
import random
import subprocess

from verify_orbit39 import verify, brute

RNG = random.Random(530711)
GENERATOR = Path(__file__).with_name("orbit39")


def matrix(slots):
    out = [0] * 16
    for a, b in slots:
        out[(a - 1) * 4 + b - 1] += 1
    return out


def balanced_shape():
    n = RNG.choice((2, 3, 4))
    types = RNG.sample((1, 2, 3, 4), n)
    slots = [(types[i], types[(i + 1) % n]) for i in range(n)]
    while len(slots) < 4 and RNG.random() < 0.45:
        a = RNG.randrange(1, 5)
        slots.append((a, a))
    return slots


def main():
    cases = 0
    for k in (5, 6, 7):
        for _ in range(12):
            slots = balanced_shape()
            mat = matrix(slots)
            all_codes = list(range(k ** len(slots)))
            expected = brute(k, mat)
            actual = verify(k, mat, all_codes)
            assert actual == expected, (
                "full-code verifier mismatch", k, slots, actual, expected
            )
            p = subprocess.run(
                [str(GENERATOR), str(k)],
                input=" ".join(map(str, mat)) + "\n",
                text=True,
                capture_output=True,
                check=True,
                timeout=120,
            )
            cert = json.loads(p.stdout)
            if cert is None:
                assert not expected, (
                    "generator missed aligned tiny shape", k, slots, p.stderr
                )
            else:
                assert expected and verify(k, mat, cert), (
                    "bad generated certificate", k, slots, p.stderr
                )
            cases += 1

    # A nontrivial, visible seven-letter diagonal stock checks the high-N path.
    mat = matrix(
        [(1, 1)] * 6 + [(2, 2)] * 3 + [(3, 3)] * 2 + [(4, 4)]
    )
    p = subprocess.run(
        [str(GENERATOR), "7"],
        input=" ".join(map(str, mat)) + "\n",
        text=True,
        capture_output=True,
        check=True,
        timeout=120,
    )
    cert = json.loads(p.stdout)
    assert cert is not None and verify(7, mat, cert), p.stderr
    print(
        f"PASS: {cases} tiny balanced shapes; K=5,6,7; "
        "full-code verifier agrees with literal BFS; generator agrees; "
        f"visible diagonal K=7 certificate has {len(cert)} codes"
    )


if __name__ == "__main__":
    main()

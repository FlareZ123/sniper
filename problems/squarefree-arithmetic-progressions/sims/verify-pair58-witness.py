#!/usr/bin/env python3
"""Independent exact check of the witness emitted by pair58-sharp.cpp."""
from hashlib import sha256
from pathlib import Path
import sys

path = Path(sys.argv[1] if len(sys.argv) > 1 else "pair58-sharp-witness.txt")
w = path.read_text(encoding="ascii").strip()


def square_free(s: str) -> bool:
    n = len(s)
    for half in range(1, n // 2 + 1):
        for start in range(n - 2 * half + 1):
            if s[start : start + half] == s[start + half : start + 2 * half]:
                return False
    return True


streams = (w, w[::5], w[::8])
lengths = tuple(map(len, streams))
assert lengths == (3536, 708, 442), lengths
assert set(w) <= set("012"), set(w)
assert all(square_free(s) for s in streams)
digest = sha256(w.encode("ascii")).hexdigest()
assert digest == "cca7a2d3e113194e54ce73541958363d4bec6f80ff98caed6e38414460c97312", digest
print(f"PASS lengths={lengths} letters_sha256={digest}")

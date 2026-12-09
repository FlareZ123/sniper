#!/usr/bin/env python3
"""Exact witnesses for overlapping-triangle common domino figures.
Agent14, 2026-12-03. No solver or third-party dependency is needed.
The bitset uses lexicographic (x,y,z), least significant bit first.
"""
import base64
import hashlib
import itertools
import zlib

# b: (cardinality, inclusive lower bounds, upper bounds, compressed bitset, SHA256)
WITNESSES = {
    5: (1280, (-4, -24, -5), (4, 24, 5),
        'eNp1kbEJwzAQRWUMcmUywBXeQl3wKkqvGYzdZB6PoJAiK6Q0ZAGXKkScLyIpONZ9uEafd3pw5KbWWyme9mSWRokctdaETsxTFzrBJ6KYYa37+YIBgyKiGI9O3+Wg0VX8Jp1QilYpNqHJqpCysNH15hoFK3IPbI/oGNZjpwjmAL+vZeGMkn+d37dra5Zus1JFFNM7gLt/y8JjRqNVtfv3Z3VMWTiEuAsewgqzF+TCCv9f8AM35Z/Z',
        '41125a6dfcb35f304248a8aaa902741c98d798a35eb235a12dd1f80514357bc2'),
    6: (1248, (-4, -32, -5), (4, 32, 5),
        'eNrVkjEKg0AQRUcW1kaxDQjxClZWCV5Fe9MnjVkRUglexTSp9RaCjZALmM5CQv4oC+lsYpFt3u7sn/+HZd2WeLltLQOQURlcYSSR4C3gsoxRS1pktLK0sjdDNgTGxuEkIIATISnKvYllyptwz0mAHmgtQEt+N7qv5na/yuwIBBYXdUoE1XTjY4eUIoYbwjJb7Iged3sJhXw2gWy2syJtrAxrgXMmNnTSQey5Z3p6CUk/GcprKw/9q8BDHMemvBx6o0OxiklUTfiO0VWLdMhNdMlBmdaX7aajb//qf/BhPk6MnNw=',
        '4203389f1b0ceee671cd66a0bf449f4d3b7a7b99bfc027190ad4bcb6eca44932'),
    7: (1280, (-4, -37, -5), (4, 37, 5),
        'eNqNkr2Kg0AUhW8Y0EaxFQaSV7CyCuRVBtKaPpVM2GKrfRe32Xokxb6CsI2PYGkh2b0//swGJN7q4p05nvvN0Q1wNS7Iqx11eXWLC/lYGEUD7ml+i6mjOQ6ojNKwqUZtqOqklLtl93YYqLHx0IZatHVj47ITUZq3Idtow9Nic9P/rLeClruaVlzceCuMogsCGDddKwd8IeUL0ROT4oz2g0yEiZnhczTXkNkdGP0D/x05hm7YuOiB12c2vjqVYhcQEytM+m9kEhl8l9/+/eLU3l1dUnZ7ZHYMOhsW99OjDuhEjkeZhlME3bFkeDQsCQbU/MOxj5jZM5OvT2SCd3hVsp7xOYlFiqrVx2ViP+bC8IqZh2yt5iAtTOa8yWPqV0HdUksC+joRJgkxkSc8DEaxNrpZDepkc1vuvRUmJnPe2M3LoP4BriWf2Q==',
        '2a6c0da3c1c2fc65d59ca159b84841d21d1b89733213afadd318b852ebb90240'),
}

def figure(b):
    count, lo, hi, encoded, sha = WITNESSES[b]
    data = zlib.decompress(base64.b64decode(encoded, validate=True))
    points = list(itertools.product(*(range(a, c+1) for a, c in zip(lo, hi))))
    assert len(data) == (len(points)+7)//8
    assert hashlib.sha256(data).hexdigest() == sha
    assert all(not (data[i//8] & (1 << (i%8))) for i in range(len(points), 8*len(data)))
    S = {p for i, p in enumerate(points) if data[i//8] & (1 << (i%8))}
    assert len(S) == count > 0
    return S

def matching(S, d):
    # Increasing dot product is a strict topological order along each d-line.
    remaining = set(S)
    pairs = []
    for p in sorted(S, key=lambda p: sum(a*b for a,b in zip(p,d))):
        if p not in remaining:
            continue
        q = tuple(a+b for a,b in zip(p,d))
        assert q in remaining, (d,p,q)
        remaining.remove(p)
        remaining.remove(q)
        pairs.append((p,q))
    assert not remaining and 2*len(pairs) == len(S)
    return pairs

def main():
    for b in sorted(WITNESSES):
        S = figure(b)
        ds = [(1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,b+1,1)]
        counts = [len(matching(S,d)) for d in ds]
        print(f"({b},{b+1}) {len(S)} points; matching sizes {counts}: PASS")

if __name__ == "__main__":
    main()

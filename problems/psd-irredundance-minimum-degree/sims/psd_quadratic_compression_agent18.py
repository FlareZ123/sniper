"""Exact arithmetic regression for Agent18's joint linear-forest inequality."""
from functools import lru_cache

@lru_cache(None)
def parts(n, k):
    if n == 0:
        return ((),)
    return tuple((a,) + b for a in range(min(n, k), 0, -1)
                 for b in parts(n-a, a))

count = 0
for r in range(1, 21):
    for total in range(1, r+1):
        for ts in parts(total, r-1):
            s = r-total
            h = r-max(ts)
            base = sum(t*max(t+s, 2*s) for t in ts)
            for p in range(1, r+1):
                for t in set(ts):
                    q = base-t*max(t+s, 2*s)+t*max(t+s+p, 2*(s+p))
                    assert 2*(r*(r+p)-q) >= s*h, (r, ts, p, t)
                    count += 1
    for p in range(1, r+1):
        assert r*(r+p)-(r-1)*max(r+p, 2*(p+1)) >= 1
assert count == 535935
print("exact integer simplex-extreme checks", count, "PASS")

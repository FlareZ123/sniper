"""Exact independent perfect-matching recurrence and convolution checks."""
from functools import lru_cache
from math import comb, factorial

def cm(r, j):
    if j < 0 or 2*j > r:
        return 0
    return factorial(r)//(factorial(r-2*j)*2**j*factorial(j))

def tm(b, c, e, j):
    return sum(cm(b, i)*cm(c, l)*cm(e, j-i-l)
               for i in range(j+1) for l in range(j-i+1))

@lru_cache(None)
def pm(a, b, c, e):
    if a == 0:
        if b%2 or c%2 or e%2:
            return 0
        return cm(b, b//2)*cm(c, c//2)*cm(e, e//2)
    ans = 0
    if b:
        ans += b*pm(a-1, b-1, c, e)
    if c:
        ans += c*pm(a-1, b, c-1, e)
    if e:
        ans += e*pm(a-1, b, c, e-1)
    return ans

scaled = (tm(33,33,33,20), 30*tm(33,33,33,19),
          360*tm(33,33,33,18)+720*3*33**2*tm(32,32,33,16))
actual = tuple(comb(65,u)*pm(65-u,33,33,33)
               + (3*33**2*pm(65,32,32,33) if u == 2 else 0)
               for u in (6,4,2))
assert all(720*x == factorial(65)*y for x,y in zip(actual,scaled))
assert actual[0] > actual[1] < actual[2]
assert scaled == (535515355988159239736855926725298512825000,
                  534487968877468693530415613331019329000000,
                  538368995419124664972220017280664207850000)
assert (comb(124,4),30*comb(124,3),3240*comb(124,2)) == (9381251,9303720,24708240)
for b in range(4,1000):
    assert (comb(b,4) > 30*comb(b,3) < 3240*comb(b,2)) == (124<=b<=325)
print("scaled 164-vertex counts:", scaled)
print("positive gaps:", scaled[0]-scaled[1], scaled[2]-scaled[1])
print("perfect-matching recurrence:", pm.cache_info())
print("original 494-vertex witness and full claimed interval: PASS")
print("independent exact cross-check: PASS")

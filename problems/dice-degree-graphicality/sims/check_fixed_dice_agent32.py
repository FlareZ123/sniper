"""Exact histogram census; no dependencies beyond Python standard library."""
from math import comb

def compositions(n, m):
    if m == 1:
        yield (n,)
    else:
        for i in range(n + 1):
            for rest in compositions(n - i, m - 1):
                yield (i,) + rest

def eg(d):
    d = sorted(d, reverse=True)
    return sum(d) % 2 == 0 and all(sum(d[:k]) <= k*(k-1)+sum(min(k,v) for v in d[k:]) for k in range(1,len(d)+1))

def hh(d):
    d = list(d)
    while True:
        d.sort(reverse=True)
        if not d or d[0] == 0:
            return True
        v = d.pop(0)
        if v < 0 or v > len(d):
            return False
        for i in range(v):
            d[i] -= 1
            if d[i] < 0:
                return False

def count(n,m):
    good = evenbad = hist = total = 0
    for h in compositions(n,m):
        d = [v for v,a in enumerate(h,1) for _ in range(a)]
        w = 1
        left = n
        for a in h:
            w *= comb(left,a)
            left -= a
        hist += 1
        total += w
        e = eg(d)
        assert e == hh(d), (n,m,h)
        if e:
            good += w
        elif sum(d)%2 == 0:
            evenbad += w
    assert total == m**n
    return good,evenbad,hist

if __name__ == "__main__":
    expected = [1,4,31,327,4421,72789,682070,4803198,30008463,181262139,1088339919,6530336140,39182081047,235092492288,1410554953728]
    for n,target in enumerate(expected,2):
        result = count(n,6)
        assert result[0]==target
        print(n,*result)
    for m in range(2,7):
        T=(m+2)**2//4
        n=T-2
        ks=[k for k in range(1,n+1) if k*(m+2-k)==T]
        assert count(n,m)[1]==sum(comb(n,k) for k in ks)
        assert count(n+1,m)[1]==0

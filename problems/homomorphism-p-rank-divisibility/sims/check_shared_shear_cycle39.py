"""Finite-field verification of the shared-short cycle support enumeration."""
import itertools


def counts(p):
    z = [0] * (1 << p)
    u = [0] * (1 << p)
    for t in itertools.product(range(p), repeat=p):
        s = sum((x != 0) << i for i, x in enumerate(t))
        if all(not x or (x-t[(i+1)%p]) % p == 0 for i,x in enumerate(t)):
            z[s] += 1
        if all(not x or (x-t[(i+1)%p]-1) % p == 0 for i,x in enumerate(t)):
            u[s] += 1
    assert z == [1]+[0]*((1<<p)-2)+[p-1]
    assert u == [1]*((1<<p)-1)+[0]
    for m in range(5):
        X=p**(1<<m)
        L=(1<<p)-1
        prefix=1
        for i in range(m): prefix *= 1+p**(1<<i)
        total=sum(v*X**j for j,v in enumerate(z))+(p-1)*prefix*sum(v*X**j for j,v in enumerate(u))
        assert total == p**(1+L*(1<<m))
    print(f'p={p}: {p**p} vectors, all {(1<<p)} supports, 5 carries: PASS')


if __name__ == '__main__':
    for p in (3,5,7): counts(p)

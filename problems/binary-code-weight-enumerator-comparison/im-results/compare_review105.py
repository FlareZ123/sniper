"""Independent exact enumeration of connectedization and coset concatenation.
No external dependencies. Rank and Hamming weights are computed over F_2.
The unrestricted proof is in review-agent105.md; these are finite cross-checks.
"""
from collections import Counter
from itertools import product
from random import Random


def rank(rows):
    p = {}
    for row in rows:
        while row:
            h = row.bit_length() - 1
            if h in p:
                row ^= p[h]
            else:
                p[h] = row
                break
    return len(p)


def words(rows):
    w = [0]
    for r in rows:
        w += [c ^ r for c in w]
    assert len(set(w)) == len(w)
    return w


def enum(rows):
    return Counter(c.bit_count() for c in words(rows))


def cols_to_rows(cols, k):
    return [sum(((c >> i) & 1) << j for j, c in enumerate(cols)) for i in range(k)]


def poly_mul(p, q):
    out = Counter()
    for i, a in p.items():
        for j, b in q.items():
            out[i+j] += a*b
    return out


def poly_pow(p, n):
    out = Counter({0: 1})
    for _ in range(n):
        out = poly_mul(out, p)
    return out


def connectedize(cols, k):
    assert all(cols)
    t = 1 << k
    return [c for g in cols for c in (g, g ^ t)] + [t]


def coset_concat(rows, n, B, u, m):
    # Outer generators and an independent copy of B in each block.
    a = [sum(u << (m*j) for j in range(n) if (r >> j) & 1) for r in rows]
    a += [v << (m*j) for j in range(n) for v in B]
    return a


def expected_concat(rows, n, B, u):
    f0 = enum(B)
    f1 = Counter((c ^ u).bit_count() for c in words(B))
    out = Counter()
    for w, count in enum(rows).items():
        for j, a in poly_mul(poly_pow(f0,n-w),poly_pow(f1,w)).items():
            out[j] += count*a
    return out


def dual_distance(rows, n):
    return min((v.bit_count() for v in range(1,1<<n)
                if all((v&r).bit_count()%2==0 for r in rows)), default=n+1)


def series_columns(cols, k, m):
    assert m >= 3 and m%2
    out=[]
    for j,g in enumerate(cols):
        e = [1 << (k+j*(m-1)+h) for h in range(m-1)]
        out.extend(g ^ x for x in e)
        out.append(g ^ sum(e))
    return out


def main():
    rng = Random(10520261214)
    connected = series = cosets = 0
    for k in (1,2):
        for n in range(k,5):
            for cols in product(range(1,1<<k),repeat=n):
                if rank(cols) != k:
                    continue
                rows = cols_to_rows(cols,k)
                out = connectedize(cols,k)
                e = Counter({2*w:a for w,a in enum(rows).items()})
                e[n+1] += 1 << k
                assert enum(cols_to_rows(out,k+1)) == e
                connected += 1
                for m in (3,5):
                    if n*m>15:
                        continue
                    new = series_columns(cols,k,m)
                    assert all(new) and len(set(new)) == n*m
                    assert rank(new)==k+n*(m-1)
                    newrows=cols_to_rows(new,k+n*(m-1))
                    B=[(1<<j) | (1<<(m-1)) for j in range(m-1)]
                    u=(1<<m)-1
                    assert enum(newrows)==expected_concat(rows,n,B,u)
                    oldd=dual_distance(rows,n)
                    expectedd = n*m+1 if oldd>n else m*oldd
                    assert dual_distance(newrows,n*m)==expectedd
                    series += 1
    for _ in range(120):
        k=rng.randrange(1,3)
        n=rng.randrange(k,4)
        while True:
            cols=[rng.randrange(1,1<<k) for _ in range(n)]
            if rank(cols)==k: break
        m=rng.randrange(2,5)
        d=rng.randrange(0,m)
        while True:
            inner=[rng.randrange(1,1<<m) for _ in range(d+1)]
            if rank(inner)==d+1: break
        B,u=inner[:-1],inner[-1]
        rows=cols_to_rows(cols,k)
        out=coset_concat(rows,n,B,u,m)
        assert rank(out)==k+n*d
        assert enum(out)==expected_concat(rows,n,B,u)
        assert min(c.bit_count() for c in words(out) if c)>=min(c.bit_count() for c in words(inner) if c)
        assert dual_distance(out,n*m)>=dual_distance(B,m)
        cosets+=1
    print(f'PASS {connected} connectedization cases; {series} odd-series cases; {cosets} arbitrary coset-concatenation cases')

if __name__=='__main__':main()

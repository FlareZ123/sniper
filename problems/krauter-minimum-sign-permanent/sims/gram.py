"""Exact parity/feasibility tests for 15 paired rows, orders 33..46."""
import argparse
from pathlib import Path

def rank(rows):
    basis = {}
    for row in rows:
        while row:
            i = row.bit_length()-1
            if i in basis:
                row ^= basis[i]
            else:
                basis[i] = row
                break
    return len(basis)

def gram(rows):
    return [sum(((x&y).bit_count()&1)<<j for j,y in enumerate(rows)) for x in rows]

def read_rows(path):
    a = Path(path).read_text().splitlines()
    n = len(a[0])
    assert 33<=n<=46 and all(len(x)==n and set(x)<=set('+-') for x in a)
    assert all(a[2*i]==a[2*i+1] for i in range(15))
    assert a[30]=='+'*n
    return n, [sum((c=='-')<<j for j,c in enumerate(s)) for s in a[31:]],len(a)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('matrix')
    a=p.parse_args()
    n, rows, nr = read_rows(a.matrix)
    d=len(rows)
    rr=rank(rows); rg=rank(gram(rows)); en=rank(rows+[(1<<n)-1])==rr
    if nr==n:
        print(f'order={n}: minimal valuation: {rg==d}; Gram rank {rg}/{d}')
        return rg!=d
    assert nr in (n-1,n-2)
    missing=n-nr
    feasible=rr==d and not en and d-rg<=missing
    print(f'order={n}: valuation completion feasible: {feasible}; rank={rr}/{d}, radical={d-rg}, ones_in_span={en}')
    return not feasible

if __name__=='__main__':
    raise SystemExit(main())

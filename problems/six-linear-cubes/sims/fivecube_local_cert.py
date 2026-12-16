"""Deterministic generator and exact verifier for the finite small-prime witnesses."""
from pathlib import Path

PRIMES = [5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83]

def find(p, n):
    state = 10800000 + 100*p+n
    cubes = {a**3 % p:a for a in range(1,p)}
    for r in range(p):
        m = (n-r**3)*pow(6,-1,p) % p
        b = [(m+1)%p,(m-1)%p,-m%p,-m%p,r,0]
        piv = next(i for i in range(5) if b[i])
        ids = [i for i in range(5) if i!=piv]
        iv = pow(b[piv]**2,-1,p)
        for _ in range(100*p):
            a = [0]*6
            for i in ids:
                state = (state*1664525+1013904223) % 2**32
                a[i] = state % p
            a[piv] = -iv*sum(b[i]**2*a[i] for i in ids) % p
            if sum(b[i]*a[i]**2 for i in range(5)) % p: continue
            F = -sum(a[i]**3 for i in range(5)) % p
            if F not in cubes: continue
            a[5] = cubes[F]
            if not any((b[i]**2*b[j]*a[j]-b[j]**2*b[i]*a[i])%p
                       for i in range(5) for j in range(i+1,5)): continue
            return (p,n,r,m,*a)
    raise RuntimeError(f"missing witness p={p}, n={n}")

def check(row):
    p,n,r,m,*a=row
    b=[(m+1)%p,(m-1)%p,-m%p,-m%p,r,0]
    assert p in PRIMES and 0<=n<p and len(a)==6
    assert all(0<=x<p for x in [r,m,*a]) and a[5]!=0
    assert (6*m+r**3)%p==n and sum(x**3 for x in b)%p==n
    assert sum(x**3 for x in a)%p==0
    assert sum(x*x*y for x,y in zip(a,b))%p==0
    assert sum(x*y*y for x,y in zip(a,b))%p==0
    # dC independent of dL,dQ because a6!=0 and b6=0; check rank of dL,dQ.
    assert any((b[i]**2*b[j]*a[j]-b[j]**2*b[i]*a[i])%p
               for i in range(5) for j in range(i+1,5))

if __name__=='__main__':
    rows=[find(p,n) for p in PRIMES for n in range(p)]
    assert len(rows)==869
    for row in rows:check(row)
    assert [(row[0],row[1]) for row in rows]==[(p,n) for p in PRIMES for n in range(p)]
    out=Path(__file__).with_name('fivecube_local_witnesses.csv')
    out.write_text('p,N,r,m,a1,a2,a3,a4,a5,a6\n'+''.join(','.join(map(str,row))+'\n' for row in rows))
    print(f'{len(rows)} exact witnesses over {len(PRIMES)} primes; all moment and rank checks PASS')

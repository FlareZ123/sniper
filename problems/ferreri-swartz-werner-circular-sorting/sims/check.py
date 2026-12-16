from math import isqrt
from pathlib import Path
import sys

def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def cycles(f,j):
    p=len(f); seen=bytearray(p); ls=[]
    for x in range(p):
        if seen[x]: continue
        y=x; n=0
        while not seen[y]:
            seen[y]=1; n+=1; y=(f[y]+j)%p
        assert y==x
        ls.append(n)
    return ls

def check(row,full=False):
    p,g,a,b,c=row
    assert prime(p) and p%12==7
    order=[]; x=1
    for _ in range(p-1): order.append(x);x=x*g%p
    assert x==1 and len(set(order))==p-1
    f=[0]*p
    for i,x in enumerate(order):f[x]=x*[a,b,c][i%3]%p
    assert sorted(f)==list(range(p))
    assert sorted((y-x)%p for x,y in enumerate(f))==list(range(p))
    assert all(f[(g**3*x)%p]==(g**3*f[x])%p for x in range(p))
    for j in (range(p) if full else [0,1,g,g*g%p]):
        ls=cycles(f,j)
        assert ls.count(1)==1 and all(n%2==0 for n in ls if n!=1)
        assert (p-len(ls))%2==0
    return f

if __name__=='__main__':
    rows=[tuple(map(int,l.split())) for l in (Path(__file__).parent.parent/'im-results/certificates.tsv').read_text().splitlines() if l.strip()]
    published={1039,1171,1279,1579,1723}
    target={p for p in range(1000,5001) if p%12==7 and prime(p)}
    assert len(rows)==len(set(r[0] for r in rows))==122
    assert {r[0] for r in rows}==target-published
    for row in rows:check(row,'--full' in sys.argv)
    print(f'{len(rows)} exact certificates; complete range {len(target)} primes incl {len(published)} prior; all selected rotations verified')

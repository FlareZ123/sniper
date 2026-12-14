"""Exact all-shift certificate verifier for arbitrary coset index."""
from pathlib import Path
from math import isqrt

def prime(p): return p > 1 and all(p%k for k in range(2,isqrt(p)+1))

def check(row):
    p,g,d,*a=row
    assert prime(p) and p%4==3 and d%2==1 and (p-1)%d==0 and len(a)==d
    x=1; xs=[]; f=[0]*p
    for i in range(p-1):
        xs.append(x); f[x]=a[i%d]*x%p; x=x*g%p
    assert x==1 and sorted(xs)==list(range(1,p))
    assert sorted(f)==list(range(p)) and sorted((f[x]-x)%p for x in range(p))==list(range(p))
    for t in range(p):
        seen=set(); lengths=[]
        for x in range(p):
            if x in seen: continue
            y=x; n=0
            while y not in seen:
                seen.add(y); n+=1; y=(f[y]+t)%p
            assert y==x
            lengths.append(n)
        assert lengths.count(1)==1 and all(l==1 or l%2==0 for l in lengths) and (p-len(lengths))%2==0
    return p,p*p

if __name__=='__main__':
    rows=[list(map(int,l.split())) for l in (Path(__file__).parent.parent/'im-results'/'additional-coset-certificates.tsv').read_text().splitlines() if l.strip()]
    stats=[check(row) for row in rows]
    assert len(set(r[0] for r in rows))==len(rows)==8
    print(len(rows),sum(x for x,y in stats),sum(y for x,y in stats),[r[0] for r in rows])

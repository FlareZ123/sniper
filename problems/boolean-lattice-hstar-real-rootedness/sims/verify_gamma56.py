"""Replay the exact h-star/gamma transform and root-separation certificates."""
from math import comb
import json,sys
from pathlib import Path

def transform(vals,n):
    d=2**n
    assert len(vals)==d+1
    h=[sum((-1)**j*comb(d+1,j)*vals[k-j] for j in range(k+1)) for k in range(d+1)]
    while h[-1]==0:h.pop()
    D=len(h)-1
    assert D==d-n-1 and h==h[::-1]
    g=[]
    for i in range(D//2+1):
        g.append(h[i]-sum(g[j]*comb(D-2*j,i-j) for j in range(i)))
    assert all(c>0 for c in g)
    for i in range(D+1):
        assert h[i]==sum(g[j]*comb(D-2*j,i-j) for j in range(len(g)) if 0<=i-j<=D-2*j)
    return h,g

def scaled(cs,a,b):
    v,p=0,1
    for c in reversed(cs):
        v=v*a+c*p
        p*=b
    return v

def verify(n,vals,cert):
    h,g=transform(vals,n)
    assert g==cert['gamma']
    pts=cert['points']; d=len(g)-1
    assert len(pts)==d+1
    assert all(b>0 and a<=0 for a,b in pts)
    assert all(a*d<c*b for (a,b),(c,d) in zip(pts,pts[1:]))
    for i,(a,b) in enumerate(pts):
        assert scaled(g,a,b)*(-1)**(d-i)>0,(n,i,a,b)
    print(n,'h degree',len(h)-1,'gamma degree',d,'strict negative-root intervals',d,flush=True)

if __name__=='__main__':
    cert=json.loads(Path(sys.argv[1]).read_text())
    for n in range(1,7):
        vals=[int(l.split()[1]) for l in Path(sys.argv[2],f'boolean{n}.txt').read_text().splitlines()]
        verify(n,vals,cert[str(n)])

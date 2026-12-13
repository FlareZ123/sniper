"""Check literal central certificates and independent near-tight construction."""
import json
from pathlib import Path

def near_tight(r,d):
    assert 1 <= d and 2*d-1 <= r <= 3*d-2
    k=r-2*d+1
    a=d+k
    b=d-k-1
    blocks=[(0,0,a),(2*a,2*r-b,b),(4*d-2,a,k),
            (1,a+k,d-1),(2*d-1,r+k,a)]
    p=[None]*(2*r)
    for i,j,L in blocks:
        assert L>=0
        for t in range(L):
            assert p[i+2*t] is None
            p[i+2*t]=j+L-1-t
    assert sorted(p)==list(range(2*r))
    assert sorted(i+p[i] for i in range(2*r))==list(range(r-d,2*r-d))+list(range(2*r+d-1,3*r+d-1))
    return p

def pad(core,sigma,H):
    """sigma is a one-based signed Langford permutation of length 2t."""
    t=len(sigma)//2
    d=H+1
    assert t>=2*H+1 and sorted(sigma)==list(range(1,2*t+1))
    assert sorted(i-j for i,j in enumerate(sigma,1))==list(range(-d-t+1,-d+1))+list(range(d,d+t))
    h=H+3*t
    out=list(core)
    for i,j in enumerate(sigma,1):
        a,b,c=i-j,-(d+t-1+i),d+t-1+j
        out.extend(((a,b,c),(b,c,a),(c,a,b)))
    assert all(sum(x)==0 for x in out)
    assert all(sorted(x[j] for x in out)==list(range(-h,h+1)) for j in range(3))
    return out

if __name__=='__main__':
    certs=json.loads(Path(__file__).with_name('central_witness_agent7.json').read_text())
    needed={h for h in range(3,36) if h<7*(3+h%3)+3}
    assert set(map(int,certs))==needed
    for hs,p in certs.items():
        h=int(hs)
        assert sorted(p)==list(range(2*h+1))
        assert p[h]==h
        assert sorted(i+j for i,j in enumerate(p))==list(range(h,3*h+1))
    print(len(certs),'exact central witnesses: PASS')
    ct=0
    for d in range(1,151):
        for r in range(2*d-1,3*d-1):
            near_tight(r,d);ct+=1
    print(ct,'near-tight block checks: PASS')

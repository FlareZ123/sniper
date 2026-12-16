from fractions import Fraction
from math import lcm
from collections import Counter
import sys
import hashlib
import numpy as np
from scipy.optimize import linprog
n=10
E=[(i,j) for j in range(1,n) for i in range(j)]
C=np.array([[int(bool(s>>i&1)!=bool(s>>j&1)) for i,j in E] for s in range(2,1<<n,2)],dtype=np.int8)

def lower(mask):
    ix=[k for k in range(len(E)) if mask>>k&1]; A=C[:,ix]
    r=linprog(-2*np.ones(len(C)),A_ub=A.T,b_ub=np.ones(len(ix)),bounds=(0,None),method='highs')
    assert r.success
    nonzero=[(i,Fraction(float(v)).limit_denominator(10000)) for i,v in enumerate(r.x) if abs(v)>1e-8]
    s=lcm(*(v.denominator for i,v in nonzero));w=[(i,int(v*s)) for i,v in nonzero]
    assert all(v>=0 for i,v in w)
    # Exact Python integer verification, independent of solver tolerances.
    for j in ix:
        assert sum(v for i,v in w if C[i,j])<=s
    return max(Fraction(n),Fraction(2*sum(v for i,v in w),s)),s,w

def verify(path):
    data=open('candidates10.txt','rb').read()
    assert hashlib.sha256(data).hexdigest()=='507e19ec42a654b71c529b15b2073d841ee3bc61079b4f7acca824772229d20e'
    lines=[tuple(map(int,l.split())) for l in data.splitlines()]
    rows=open(path).read().splitlines();assert len(rows)==len(lines)==38709
    hist=Counter();winners=[];maxden=0
    for (m,T),l in zip(lines,rows):
        a,b,L,d,w=l.split();assert (int(a),int(b))==(m,T)
        d=int(d);assert d>0;maxden=max(d,maxden)
        pairs=[tuple(map(int,x.split(':'))) for x in w.split(',')]
        weights=dict(pairs);assert len(weights)==len(pairs)
        assert all(k in range(len(C)) and v>=0 for k,v in weights.items())
        for j,(u,v) in enumerate(E):
            if m>>j&1:
                assert sum(x for k,x in weights.items() if bool((2*(k+1))>>u&1)!=bool((2*(k+1))>>v&1))<=d
        F=max(Fraction(10),Fraction(2*sum(weights.values()),d))
        assert F==Fraction(L) and 8*F>=7*T
        hist[Fraction(T)/F]+=1
        if 8*F==7*T:winners.append((m,T,F))
    assert winners==[(26976756925600,12,Fraction(21,2))]
    m=26976756925600
    one=[(2,3),(1,4),(0,5),(0,6),(5,7),(4,8),(3,9)]
    half=[(1,2),(1,6),(2,6),(7,8),(7,9),(8,9)]
    w={e:2 for e in one};w.update({e:1 for e in half})
    assert all(sum(v for e,v in w.items() if i in e)==4 for i in range(10))
    assert all(sum(v for (i,j),v in w.items() if bool(s>>i&1)!=bool(s>>j&1))>=4 for s in range(2,1024,2))
    assert all((m>>E.index(e)&1) for e in one+half if e!=(1,2))
    assert (m>>E.index((1,6))&1) and (m>>E.index((2,6))&1) and not (m>>E.index((1,2))&1)
    assert sum(w.values())+1==21
    print('checked',len(lines),'maxden',maxden,'hist',hist,'winners',winners)

if __name__=='__main__':
    if sys.argv[1]=='verify':
        verify(sys.argv[2]);sys.exit()
    h=Counter(); best=Fraction(0)
    lines=[tuple(map(int,l.split())) for l in open('candidates10.txt')]
    lo,hi=map(int,sys.argv[1:])
    for i,(m,T) in enumerate(lines[lo:hi],lo):
        L,s,w=lower(m);r=T/L;h[r]+=1
        if r>best: best=r; print('best',i,m,T,L,r,flush=True,file=sys.stderr)
        print(m,T,L,s,','.join(f'{j}:{v}' for j,v in w),flush=True)
    print('hist',sorted(h.items()),file=sys.stderr)

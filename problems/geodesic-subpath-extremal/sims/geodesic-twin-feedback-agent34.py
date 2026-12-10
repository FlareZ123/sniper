#!/usr/bin/env python3
"""Exact all-graph certificate for orders 60..64, using the Director's
pinned directional-feedback checker and certified upper-bound table.
Run without -O: python3 geodesic-twin-feedback-agent34.py
"""
from pathlib import Path
from hashlib import sha1
from runpy import run_path

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / 'geodesic-directional-feedback-director.py'
raw = SOURCE.read_bytes()
assert sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest() == 'fe1616c92a1dddd270c3effc90e7bd123cda492b'
D = run_path(str(SOURCE))
c2, layered, canonical, tables, root_bound = (D[x] for x in ('choose2','layered','canonical','tables','root_bound'))
# Orders 15..64, exact U values in the Director output blob
# 490a237e310ddff301733af0bcc8de07c8817887 at commit 9aee0b759d7d355d61d7911fd22b6dd834211616.
SEED = [1866,2658,4171,6083,8525,12305,16719,24160,32764,46955,
        67032,92884,132539,186277,260278,369395,520837,730607,1030313,1449279,
        2041965,2876095,4035011,5639875,8091902,11323634,15798672,22346037,32330474,45042550,
        63179312,89962595,126051433,179409450,253019326,360002397,507843977,714779114,1007401165,1445401564,
        2087407526,2967748853,4219009425,5920646288,8576521372,12305443591,17420362581,24994433153,35509993784,51748723574]

def side_at_upper(m,a,l,b,x,T):
    F,W,P,U,A,B,H=T
    e=c2(a)*P[m-a]
    return min([U[m]+b*e]+[U[m+q]-q*(1+x)-a*c2(q)+(b-q)*e for q in range(1,min(b,l-1)+1)])

def cut_mask(n,L,T):
    F,W,P,U,A,B,H=T
    masks=[[0]*(s+1) for s in range(n+1)]
    canon=canonical(n)
    for s in range(5,n-4):
        t=n-s
        w=W[s][::-1]+W[t]
        v=layered(w)
        assert v<L or (v==L and w in (canon,canon[::-1]))
        for a in range(1,s+1):
            x,u=A[s][a],B[s][a]
            for b in range(1,t+1):
                y,v=A[t][b],B[t][b]
                ex=side_at_upper(s,a,t,b,u,T)
                ey=side_at_upper(t,b,s,a,v,T)
                if u*v+ex+ey>=L:continue
                if a==W[s][0] and x*v+H[s]+b*c2(a)+ey>=L:continue
                if b==W[t][0] and u*y+ex+H[t]+a*c2(b)>=L:continue
                masks[s][a]|=1<<b
    return masks

def forbidden_mask(n,L,U,P,d):
    rows=[[0]*(s+1) for s in range(n+1)]
    cols=[[0]*(s+1) for s in range(n+1)]
    for s in range(1,n):
        t=n-s
        for a in range(1,s+1):
            for b in range(1,t+1):
                ex=min(U[s+b]-s-b,U[s]+b*c2(a)*P[s-a])
                ey=min(U[t+a]-t-a,U[t]+a*c2(b)*P[t-b])
                if s*d-c2(s)+ey<L:cols[s][a]|=1<<b
                if t*d-c2(t)+ex<L:rows[s][a]|=1<<b
    return rows,cols

def certify(n,T,L):
    z=cut_mask(n,L,T)
    d=root_bound(n,z)
    target=2*L-n
    hist=[d]
    while n*d>=target:
        d1=root_bound(n,z,forbidden_mask(n,L,T[3],T[2],d))
        if d1>=d:return False,hist,target
        d=d1;hist.append(d)
    return True,hist,target

if __name__=='__main__':
    T=tables(64)
    U=T[3]
    assert len(SEED)==50
    U[15:65]=SEED
    for n in range(60,65):
        L=layered(canonical(n))
        ok,h,target=certify(n,T,L)
        print(n,'PASS' if ok else 'OPEN','root-bounds',','.join(map(str,h)),'n*D',n*h[-1],'target',target,flush=True)
        assert ok,(n,h,target)
        U[n]=L
    print('PASS 5 orders 60..64; conditional on the pinned prior Director upper bounds.')

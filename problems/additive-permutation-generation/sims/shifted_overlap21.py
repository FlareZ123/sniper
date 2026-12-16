"""Exact shifted router and linked inverse diagnostics (uses frozen_route21.py)."""
from itertools import product
import random
from frozen_route21 import primitive, initial_ok, index, radix_matching
from routed_orbits21 import flat, complete, holes


def valid(x,s,r):return [i for i in range(3) if -r<=x[i]-s<=r]
def route(x,s,r,p,step=1):
    ds=valid(x,s,r);assert p in ds and len(ds)>=2
    return ds[(ds.index(p)+step)%len(ds)]

def virt(x,f):return tuple(tuple(sorted((a,b))) for a,b in zip(x,f))

def pivot(J,idx,x,s,y):
    W=idx[y][x[y]-s];assert W in J
    E=tuple(W[i] if i==y else x[i] for i in range(3));assert sum(E)==0
    xx=tuple(x[i] if i==y else W[i] for i in range(3));assert sum(xx)==s
    assert xx==tuple(W[i]+(s if i==y else 0) for i in range(3))
    J.remove(W);J.add(E)
    for i in range(3):del idx[i][W[i]];idx[i][E[i]]=E
    return xx,W,E

def forward(H,orig,J,P,U,s,q0,frozen,F,L):
    n=len(H);r=(n-1)//2;V=orig[q0][U[q0]+s]
    if V in F or not initial_ok(P,V):return []
    assert V in J
    x=tuple(V[i] if i==q0 else U[i] for i in range(3));f=tuple(U[i] if i==q0 else V[i] for i in range(3))
    assert sum(x)==s and sum(f)==-s
    root_free={(i,U[i]) for i in range(3)}-({frozen} if frozen is not None else set())
    external=P-root_free
    J=J-{V};idx=index(J);used=F|{V};p=q0;ans=[]
    for t in range(1,L+1):
        y=route(x,s,r,p);W=orig[y][x[y]-s]
        if W in used:break
        xx,W0,E=pivot(J,idx,x,s,y);assert W0==W;used.add(W)
        x=xx;p=y
        current=external|(set(flat(virt(x,f)))-({frozen} if frozen is not None else set()))
        if not primitive([v for _,v in current]):break
        assert not complete(virt(x,f)) and current==set(flat(holes(J,n)))
        assert len(J)==n-len(current)//3
        fnew=(p,W[p]);assert {(i,x[i]) for i in range(3) if i!=p}=={(i,W[i]) for i in range(3) if i!=p}
        ans.append((J.copy(),current,W,fnew,used.copy(),x,f,p,t))
    return ans

def reverse(J,x,f,p,frozen,n):
    r=(n-1)//2;s=sum(x);J=J.copy();idx=index(J);t=0
    assert s!=0
    while not complete(virt(x,f)):
        x,W,E=pivot(J,idx,x,s,p);p=route(x,s,r,p,-1);t+=1
    roots=[e for e in product(*virt(x,f)) if sum(e)==0];assert len(roots)==2
    U=next(e for e in roots if e[p]==f[p]);V=next(e for e in roots if e!=U)
    assert V[p]==U[p]+s
    if frozen is None:return J|{U,V},U,V,p,t
    assert (p,U[p])==frozen
    return J|{V},U,V,p,t

def range_check():
    ct=0
    for r in range(1,9):
        for x in product(range(-r,r+1),repeat=3):
            s=sum(x)
            if not 0<abs(s)<=r:continue
            ds=valid(x,s,r);assert len(ds)>=2
            for i in ds:
                y=route(x,s,r,i);assert y!=i and route(x,s,r,y,-1)==i
            ct+=1
    print('range and cycle',ct,'PASS')

def witness(level,m,rng):
    H=radix_matching(level,rng);n=len(H);r=(n-1)//2;orig=index(H)
    U=next(e for e in rng.sample(H,100) if primitive(e));P={(i,U[i]) for i in range(3)}
    J=set(H)-{U};F={U};frozen=None;hist=[];q0=0
    for d in range(2,m+1):
        for trial in range(500):
            s=(-1 if U[q0]>=0 else 1)*rng.randint(1,r//2)
            paths=forward(H,orig,J,P,U,s,q0,frozen,F,5)
            if paths:break
        else:raise AssertionError(('no witness',n,d))
        J2,P2,U2,f2,F2,x,f,p,t=rng.choice(paths)
        hist.append((J.copy(),P.copy(),U,s,q0,frozen,x,f,p,t));J,P,U,frozen,F=J2,P2,U2,f2,F2;q0=f2[0]
    for d,(prev,prevP,u,s,q0,fr,x,f,p,t) in reversed(list(enumerate(hist,2))):
        actual=set(flat(virt(x,f)))-({fr} if fr is not None else set())
        if fr is not None:
            counts=[sum(i==a for i,v in actual) for a in range(3)]
            assert (counts.index(1),-sum(v for i,v in actual))==fr
        J,ru,rv,qq,t0=reverse(J,x,f,p,fr,n)
        assert t==t0 and ru==u and rv==orig[q0][u[q0]+s] and qq==q0
        if fr is None:assert J==set(H)
        else:assert J==prev and set(flat(holes(J,n)))==prevP
    known=rng.sample(H,min(200,len(H)));D={z:0 for z in range(-r,r+1) if z}
    for t in range(3):
        for e in known:
            for g in known:
                z=e[t]-g[t]
                if z in D:D[z]+=1
    assert sum(D.values())<=3*len(known)*(len(known)-1)
    print('linked witness',n,m,[h[-1] for h in hist],'and arc budget PASS',flush=True)

if __name__=='__main__':
    range_check();rng=random.Random(2104100319)
    for lev,m in [(4,3),(5,3),(5,4)]:witness(lev,m,rng)

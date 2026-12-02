"""Exact split optimization and misaligned-anchor private-witness regression."""
from itertools import product
from random import Random

def prefix(r):
    f=[1]
    for z in r:
        f += [z*x for x in f]
    t=[0]
    for x in f:t.append(t[-1]+x)
    return t

def predicted(h, lam, t):
    D=1<<h; k=D-t//2
    if k==1:
        return [] if lam==1 else [(0,1)]
    ans=[(k-1,1)]
    if lam==1:
        ans.append((1,k-1))
        if t==4 and h==3:ans.extend([(4,2),(2,4)])
    if lam==2 and t==4 and h==2:ans.append((0,2))
    return sorted(set(ans))

def check(r,lam,t):
    h=len(r); D=1<<h; k=D-t//2; T=prefix(r)
    vals=[(lam*T[a]+T[k-a],a,k-a) for a in range(k) if lam>1 or a>0]
    expected=predicted(h,lam,t)
    if not vals:
        assert not expected and h==2 and t==6 and lam==1
        return
    best=max(v for v,_,_ in vals)
    assert best==lam*T[k-1]+1,(r,lam,t,best)
    opt=sorted((a,b) for v,a,b in vals if v==best)
    assert opt==expected,(r,lam,t,opt,expected)

def splits():
    n=0
    for h in range(2,7):
        for r in product(range(2,6),repeat=h):
            if any(r[i]<r[i+1] for i in range(h-1)):continue
            for lam in (1,2,3,7):check(r,lam,2);n+=1
    rng=Random(2045)
    for h in range(2,12):
        for _ in range(100):
            r=sorted([rng.randrange(2,1000) for _ in range(h)],reverse=True)
            check(r,rng.randrange(1,8),2);n+=1
    for h in range(2,13):
        for lam in range(1,9):
            for t in (2,4,6):check([2]*h,lam,t);n+=1
    return n

def gadget(h,lam):
    # Right lonely singleton on the arm (0,1), rather than at the (0,0) anchor.
    # L/R are encoded as final side 0/1; actual copies are immaterial here.
    def L(x,y):return (x,y)+(1,)*(h-2)+(0,)
    def R(x,y):return (x,y)+(0,)*(h-2)+(1,)
    centers=[L(0,1),L(1,1),R(0,0),R(2,0)]
    private=[R(1,0),R(0,2),L(2,1),L(0,2)]
    lonely=[w+(0,) for w in product(range(3),repeat=h) if (0 in w[2:] or w[:2]==(0,0))]+[R(0,1)]
    def adj(u,v):return all(x!=y for x,y in zip(u,v))
    assert len(set(centers+private))==8
    assert not(set(lonely)&set(centers+private))
    assert all(not adj(u,v) for u in lonely for v in lonely+centers+private)
    assert all(any(adj(u,v) for v in centers) for u in centers)
    assert all([adj(p,c) for c in centers]==[i==j for j in range(4)] for i,p in enumerate(private))
    T=prefix([2]*h)
    assert lam*(len(lonely)-1)+1==lam*T[(1<<h)-3]+1

if __name__=='__main__':
    print('exact split and equality cases:',splits())
    for h in range(2,7):
        for lam in range(1,5):gadget(h,lam)
    print('misaligned-anchor t=4 gadgets:',20)

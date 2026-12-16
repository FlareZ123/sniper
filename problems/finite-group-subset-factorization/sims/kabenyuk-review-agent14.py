#!/usr/bin/env python3
"""Independent direct multiplication check; no author solver or checker imports."""
from itertools import product
I=(1,0,0,1)
def mm(a,b,p):
    return tuple(sum(a[2*i+k]*b[2*k+j] for k in range(2))%p for i in range(2) for j in range(2))
def mv(a,v,p):return tuple(sum(a[2*i+k]*v[k] for k in range(2))%p for i in range(2))
def mi(a,p):return (a[3],-a[1]%p,-a[2]%p,a[0])
def sl(p):return {a for a in product(range(p),repeat=4) if (a[0]*a[3]-a[1]*a[2])%p==1}
def generate(gens,p):
    H={I};todo=[I]
    while todo:
        h=todo.pop()
        for g in gens:
            y=mm(h,g,p)
            if y not in H:H.add(y);todo.append(y)
    return H
def acting(p):
    if p==3:g=[(0,1,2,0),(1,1,1,2)]
    if p==5:g=[(0,1,4,0),(0,2,2,0)]
    if p==7:g=[(0,1,6,3),(1,5,1,6)]
    if p==11:g=[(0,1,10,0),(1,3,3,10)]
    S=generate(g,p);SL=sl(p);n=len(S);assert n&(n-1)==0 and len(SL)%n==0 and len(SL)//n%2
    H=S if p in (3,7) else {h for h in SL if {mm(mm(h,s,p),mi(h,p),p) for s in S}==S}
    assert len(H)=={3:8,5:24,7:16,11:24}[p]
    return S,sorted(H,key=lambda h:(h!=I,h))
def gm(x,y,p):
    v,h=x;w,k=y;u=mv(h,w,p)
    return (tuple((v[i]+u[i])%p for i in range(2)),mm(h,k,p))
def verify(factors,p,H):
    expected={((x,y),h) for x,y in product(range(p),repeat=2) for h in H}
    out={((0,0),I)}
    for F in factors:
        assert len(F)==len(set(F)) and all(g in expected for g in F)
        nxt={gm(x,y,p) for x in out for y in F};assert len(nxt)==len(out)*len(F)
        out=nxt
    assert out==expected
    return len(out)
for p in (3,5,7,11):
    S,H=acting(p);A=[((0,t),I) for t in range(p)]
    if p in (3,7):
        B=[((h[2],0),h) for h in H]
        if p==3:
            C=[]
            for j in range(3):
                k=next(k for k in H if mv(mi(k,p),(1,0),p)==(1,j));C.append((mv(k,(j,j),p),k))
        else:
            C=[((0,0),I),((5,3),(0,1,6,3)),((6,6),(1,4,3,6)),((3,5),(6,0,0,6)),((3,2),(2,6,5,5)),((5,0),(1,5,1,6)),((5,5),(6,2,6,1))]
    elif p==5:
        f=[0,1,4,2,0,1,3,2,1,2,1,4,4,3,4,3,2,2,0,1,0,4,3,0]
        B=[((t,0),h) for t,h in zip(f,H)]
        C=[((0,0),I),((2,0),(0,4,1,0)),((0,4),(0,3,3,0)),((4,2),(3,1,2,1)),((0,0),(2,3,4,4))]
    else:
        F=[(0,1),(1,),(10,),(),(),(1,),(10,),(1,),(0,1),(),(0,1),(),(0,1),(0,10),(),(0,10),(),(0,10),(10,),(1,),(10,),(),(0,10),()]
        B=[((t,0),h) for h,f in zip(H,F) for t in f]
        u=(3,4,5,7);assert mm(mm(u,u,p),u,p)==I and u!=I
        C=[((0,0),k) for k in (I,u,mm(u,u,p))]+[((8,5),q) for q in sorted(S)]
    assert [len(A),len(B),len(C)]==[p,len(H),p]
    print('p',p,'Sylow',len(S),'acting',len(H),'products',verify((A,B,C),p,H),'PASS')

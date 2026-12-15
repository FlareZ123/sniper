"""Exact integer-grid replay of canonical phase involution and gap-energy identity."""
import heapq
import itertools
import math
import random

def diagram(P,q,r,s,u,v,x,y):
    # Additive order: total cost, discrete cost, counts, continuous distance.
    zero=(0,0,0,0,0)
    d={(0,0):zero}
    heap=[(zero,0,0)]
    moves=[(0,1,(1,0,0,0,1)),(r,u,(x,x,1,0,0)),(s,v,(y,y,0,1,0))]
    while heap:
        value,Q,z=heapq.heappop(heap)
        if value!=d[Q,z]:
            continue
        for R,U,delta in moves:
            Q2,z2=(Q+R)%q,(z+U)%P
            val=tuple(a+b for a,b in zip(value,delta))
            if (Q2,z2) not in d or val<d[Q2,z2]:
                d[Q2,z2]=val
                heapq.heappush(heap,(val,Q2,z2))
    assert len(d)==P*q
    cells={}
    for Q,z in d:
        w,c,i,j,t=d[Q,z]
        assert w==c+t and c==i*x+j*y
        cells.setdefault((i,j),[]).append(t)
    L={p:len(ts) for p,ts in cells.items()}
    for p,ts in cells.items():
        assert sorted(ts)==list(range(len(ts)))
    cost=lambda p:x*p[0]+y*p[1]
    sigma={}
    for Q in range(q):
        pts=sorted(((i*u+j*v)%P,(i,j)) for i,j in L if (i*r+j*s)%q==Q)
        assert pts
        for k,(z,p) in enumerate(pts):
            z2,p2=pts[(k+1)%len(pts)]
            sigma[p]=p2
            assert L[p]==((z2-z)%P or P)
    V=P*q
    D=max(w[0] for w in d.values())+1
    M2=2*sum(w[0] for w in d.values())+V
    assert M2==sum(l*(2*cost(p)+l) for p,l in L.items())
    # exact layer slack decomposition, with integer arithmetic throughout
    levels=sorted(set(L.values()))
    old=ss=energy=slack=0
    for h in levels:
        delta=h-old
        ss+=delta*delta
        T={p for p in L if L[p]>=h}
        row={i:max(j for I,j in T if I==i) for i,j in T}
        col={j:max(i for i,J in T if J==j) for i,j in T}
        E=sum(2*(D-h)-cost((i,row[i]))-cost((col[j],j)) for i,j in T)
        assert E>=0
        assert 3*sum(cost(p) for p in T)==2*(D-h)*len(T)-E
        energy+=sum(l==h for l in L.values())*(2*ss-h*h)
        slack+=2*delta*E
        old=h
    assert 4*D*V-3*M2==energy+slack
    if len(levels)<=2 or levels[-1]**2<=2*levels[0]**2:
        assert 4*D*V>3*M2
    return L,sigma,sorted(w[0] for w in d.values()),D,M2

def check(P,q,r,s,u,v,x,y):
    L,S,W,D,M2=diagram(P,q,r,s,u,v,x,y)
    K,T,W2,D2,M22=diagram(P,q,r,s,(x-u)%P,(y-v)%P,x,y)
    assert L.keys()==K.keys()
    assert W==W2 and D==D2 and M2==M22
    c=lambda p:x*p[0]+y*p[1]
    for p in L:
        z=S[p]
        assert T[z]==p
        J=L[p]+c(p)-c(z)
        assert J>0 and K[z]==J
    assert 2*(2*D*P*q-M2)>=sum(l*l for l in L.values())+sum(l*l for l in K.values())

n=0
for P in range(2,7):
    for q in range(1,5):
        for r,s in itertools.product(range(q),repeat=2):
            if math.gcd(q,r,s)!=1:
                continue
            for u,v in itertools.product(range(P),repeat=2):
                for x,y in [(1,1),(1,3),(3,1)]:
                    check(P,q,r,s,u,v,x,y)
                    n+=1
rng=random.Random(8220261215)
for _ in range(1200):
    P=rng.randint(2,50);q=rng.randint(1,12)
    r,s=rng.randrange(q),rng.randrange(q)
    if math.gcd(q,r,s)!=1:
        continue
    check(P,q,r,s,rng.randrange(P),rng.randrange(P),rng.randint(1,20),rng.randint(1,20))
    n+=1
print(f"Verified duality, canonical support, successor reversal, integer value distribution, energy identity: {n} exact cases")

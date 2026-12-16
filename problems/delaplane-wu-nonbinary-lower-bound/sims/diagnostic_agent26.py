from itertools import combinations
from math import comb
from random import Random

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def H(m,i):return int(i==0) if m==0 else C(m+i-1,i)
def rank(vs,p,d):
    piv={}
    for v in vs:
        v=list(v)
        for j in range(d):
            if not v[j]:continue
            if j in piv:
                x=v[j];v=[(a-x*b)%p for a,b in zip(v,piv[j])]
            else:
                x=pow(v[j],-1,p);piv[j]=[(x*a)%p for a in v];break
    return len(piv)

def check(vs,p,d,orders):
    n=len(vs);N=1<<n
    w=[x.bit_count() for x in range(N)]
    rr=[rank([v for j,v in enumerate(vs) if x>>j&1],p,d) for x in range(N)]
    r=rr[-1];m=n-r
    cs=[x for x in range(1,N) if rr[x]<w[x] and all(rr[x^(1<<j)]==w[x]-1 for j in range(n) if x>>j&1)]
    chi=[0]*(r+1)
    for x in range(N):chi[rr[x]]+=(-1)**(w[x]+rr[x])
    h=[sum((-1)**(i-s)*C(r-s,i-s)*chi[s] for s in range(min(i,r)+1)) for i in range(n+2)]
    assert all(x>=0 for x in h) and all(x==0 for x in h[r+1:])
    L=[H(m,i)-sum(H(m,i-w[x]+1) for x in cs) for i in range(n+2)]
    D=[a-b for a,b in zip(h,L)];assert min(D)>=0
    for k in range(r+1):
        for ell in range(1,r+2):assert chi[r-k]>=sum(L[i]*C(r-i,k) for i in range(ell))
    q=None if m<2 else min(w[x] for x in range(N) if w[x]-rr[x]>=2)-2
    if q is None:assert not any(D)
    else:
        assert min(w[a|b] for a,b in combinations(cs,2))==q+2
        assert not any(D[:q]) and all(D[i]>=H(m,i-q) for i in range(q,n+2))
    for order in orders:
        bs=[x^(1<<next(j for j in order if x>>j&1)) for x in cs]
        f=[0]*(r+1)
        for x in range(N):
            if not any(x&b==b for b in bs):f[w[x]]+=1
        assert f==chi
        if q is not None:
            assert min(w[a|b] for a,b in combinations(bs,2))==q
            assert D[q]==sum(max(0,sum(x&b==b for b in bs)-1) for x in range(N) if w[x]==q)
    return len(orders)

rng=Random(261212);tests=orders=0
for p in (2,3,5):
    for _ in range(240):
        n=rng.randrange(1,10);d=rng.randrange(1,6);vs=[]
        for j in range(n):
            while not any(v:=tuple(rng.randrange(p) for _ in range(d))):pass
            vs.append(v)
        orders+=check(vs,p,d,[list(range(n)),rng.sample(range(n),n),rng.sample(range(n),n)]);tests+=1
pts=[(1,a,b) for a in range(3) for b in range(3)]+[(0,1,b) for b in range(3)]+[(0,0,1)]
for n in range(1,7):
    for vs in combinations(pts,n):
        orders+=check(vs,3,3,[list(range(n)),list(reversed(range(n)))]);tests+=1
print(f'PASS: {tests} matroids, {orders} ordered NBC checks; all exact integer arithmetic.')

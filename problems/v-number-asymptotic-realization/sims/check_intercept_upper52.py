"""Finite diagnostics for the stable parity proof; not used in the theorem."""
from functools import lru_cache
from itertools import product,combinations,combinations_with_replacement
import random

rng=random.Random(5202)

def div(a,b):return all(x<=y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def unit(n,i,k=1):return tuple(k if j==i else 0 for j in range(n))

def brute(gens,ncore):
    @lru_cache(None)
    def order(a):
        top=sum(a[:ncore])//2
        best=0
        for g in gens:
            if div(g,a):
                best=max(best,1+order(sub(a,g)))
                if best==top:break
        return best
    return order

checked=0; witnesses=0
for trial in range(10):
    ell=2+(trial%3==0 and trial%4!=0)
    L=3 if trial==0 else 0
    c=ell+L; n=c+2; P=range(c,n)
    buckets=[(i,) for i in range(ell)]+([tuple(range(ell,c))] if L else [])
    r=len(buckets); M=2*((r+4)//2)
    Q=[unit(n,i,2) for i in range(ell)]
    if L:
        Q.extend(add(unit(n,ell+i),unit(n,ell+(i+1)%L)) for i in range(L))
    G=[]
    for _ in range(4):
        g=[0]*n
        for i in rng.sample(range(ell),rng.randint(2,ell)):g[i]=1
        if L and rng.random()<.6:g[rng.randrange(ell,c)]=rng.randrange(1,3)
        for i in P:g[i]=rng.randrange(2)
        if sum(g)>2 and tuple(g) not in G:G.append(tuple(g))
    allgens=tuple(Q+G)
    literal=brute(allgens,c)
    proj=brute(tuple(g[:c] for g in allgens),c)
    Fs=[]
    for h in range(ell):
        for fs in combinations_with_replacement(G,h):
            v=tuple(sum(f[i] for f in fs) for i in range(n))
            if sum(v[:c])-2*h<=r:Fs.append((h,v))
    def beta(p,h,v):
        return h+sum((pp-sum(v[i] for i in buck))//2 for pp,buck in zip(p,buckets))
    om={}; labs={}; es={}
    for p in product(range(2),repeat=r):
        e=[M]*c
        for pp,buck in zip(p,buckets):e[buck[0]]+=pp
        e=tuple(e); es[p]=e
        om[p]=max(beta(p,h,v) for h,v in Fs)
        labs[p]=min((v[c:] for h,v in Fs if beta(p,h,v)==om[p]),key=lambda v:(sum(v),v))
        for i in range(c):
            for k in (-1,0,1):
                ee=add(e,unit(c,i,k))
                pp=tuple(sum(ee[j] for j in buck)%2 for buck in buckets)
                q=sum(sum(ee[j] for j in buck)//2 for buck in buckets)
                assert proj(ee)==q+max(beta(pp,h,v) for h,v in Fs)
                for y in [(0,0),labs[p],(1,1)]:
                    assert literal(ee+y)==q+max(beta(pp,h,v) for h,v in Fs if div(v[c:],y))
                    checked+=1
    p=max(om,key=lambda p:sum(p)-2*om[p]);e=es[p]
    y=[0,0]
    for j in range(r):
        pp=tuple(x^(i==j) for i,x in enumerate(p))
        y=list(add(y,labs[pp]))
    y[0]+=1
    f=e+tuple(y); t=proj(e)+1
    assert literal(f)==t-1
    for i in range(c): assert literal(add(f,unit(n,i)))==t
    for i in P: assert literal(add(f,unit(n,i)))==t-1
    for i in list(range(c))+[c]:
        assert literal(sub(f,unit(n,i)))==t-1
    witnesses+=1
    literal.cache_clear();proj.cache_clear()
print(f'PASS: {checked} literal stabilized order comparisons, {witnesses} prime-colon/spare-unit witnesses (seed 5202)')

"""Exact polynomial check of the native improper-edge classes vs Sokal (6.52)."""
from collections import Counter
from itertools import product
from math import factorial

def cyclic(p,v):
    seen=set()
    while v:
        if v in seen: return True
        seen.add(v); v=p[v]
    return False

def direct(n):
    out=[Counter() for _ in range(n+1)]
    for par in product(*[[0]+[j for j in range(1,n+1) if j!=v] for v in range(1,n+1)]):
        p=(0,)+par
        if any(cyclic(p,v) for v in range(1,n+1)): continue
        mu=list(range(n+1))
        for v in range(1,n+1):
            u=p[v]
            while u:
                mu[u]=min(mu[u],v); u=p[u]
        k=par.count(0)
        act=[0]*(n+1)
        for w in range(1,n+1):
            u=p[w]
            if u: act[min(u,mu[w])]+=1
        L=[0]*(n+1)
        level=k
        for v in range(1,n+1):
            assert level>=1
            L[v]=level
            level+=act[v]-1
        assert level==0
        powers=[0]*(n+1)
        for w in range(1,n+1):
            u=p[w]
            if not u: continue
            if u<mu[w]:
                powers[0]+=1
            else:
                d=0; a=mu[w]
                while a!=w:
                    a=p[a]; d+=1
                    assert a
                c=L[mu[w]]+d
                assert 1<=c<=n
                powers[c]+=1
        assert sum(powers)==n-k
        out[k][tuple(powers)]+=1
    return out

def transition(n):
    rows=[Counter() for _ in range(n+1)]
    rows[0][(0,)*(n+1)]=1
    for _ in range(n):
        nxt=[Counter() for _ in range(n+1)]
        for i,c in enumerate(rows):
            if not c: continue
            for h in range(i+1):
                for p in range(i-h+1):
                    L=i+1-p-h
                    factor=factorial(i)//(factorial(p)*factorial(L-1))
                    for mon,count in c.items():
                        e=list(mon); e[0]+=p
                        for j in range(L,L+h): e[j]+=1
                        nxt[L][tuple(e)]+=factor*count
        rows=nxt
    return rows

if __name__=="__main__":
    for n in range(7):
        a,b=direct(n),transition(n)
        assert a==b
        print(n,sum(sum(c.values()) for c in a),sum(len(c) for c in a))

from functools import lru_cache
from itertools import combinations

def std(p):
    z={a:i+1 for i,a in enumerate(sorted(p))}
    return tuple(z[a] for a in p)

@lru_cache(None)
def splits(p,s):
    n=len(p)
    return tuple((std(p[:i]),std(p[i:])) for i in range(1,n) if (max(p[:i])==i if s==0 else min(p[:i])==n-i+1))

@lru_cache(None)
def sep(n):
    if n==1:return ((1,),)
    v=set()
    for i in range(1,n):
        for a in sep(i):
            for b in sep(n-i):
                v.add(a+tuple(x+i for x in b));v.add(tuple(x+n-i for x in a)+b)
    return tuple(sorted(v))

@lru_cache(None)
def contains(p,q):
    return any(std(s)==q for s in combinations(p,len(q)))

@lru_cache(None)
def fragments(p):
    z=set()
    for s in range(2):
        for a,b in splits(p,s):z.update([a,b]);z.update(fragments(a));z.update(fragments(b))
    return frozenset(z)

class Grammar:
    def __init__(self,B):
        B=tuple(B);P=sorted(set.union({(1,)},*(set(fragments(b)) for b in B)),key=lambda p:(len(p),p));bit={p:1<<i for i,p in enumerate(P)}
        rules=[[(bit[a],bit[b],bit[p]) for p in P for a,b in splits(p,s)] for s in range(2)]
        forb=[[(bit[a],bit[b]) for p in B for a,b in splits(p,s)] for s in range(2)]
        @lru_cache(None)
        def combine(p,q,s):
            if any(p&a and q&b for a,b in forb[s]):return None
            r=p|q
            for a,b,k in rules[s]:
                if p&a and q&b:r|=k
            return r
        v=[1];seen={1};i=0
        while i<len(v):
            p=v[i];i+=1
            for q in v[:i]:
                for s in range(2):
                    for r in (combine(p,q,s),combine(q,p,s)):
                        if r is not None and r not in seen:seen.add(r);v.append(r)
        V=sorted(v,key=lambda p:(p.bit_count(),p));idx={p:i for i,p in enumerate(V)}
        K=len(V);bypar=[[[] for p in V] for s in range(2)];sign=[[False]*K for s in range(2)]
        for i,p in enumerate(V):
            for j,q in enumerate(V):
                for s in range(2):
                    r=combine(p,q,s)
                    if r is not None:bypar[s][idx[r]].append((i,j));sign[s][idx[r]]=True
        self.B=B;self.P=P;self.V=V;self.K=K;self.sign=sign;self.bypar=bypar
        self.nonlinear=[]
        for p in range(K):
            d=[(p,p) in bypar[s][p] for s in range(2)]
            assert not all(d),(B,P,p)
            if not any(d):continue
            s=1 if d[0] else 0
            wz=any((i==p and j!=p) or (j==p and i!=p and (i==0 or sign[1-s][i])) for i,j in bypar[s][p])
            if wz:self.nonlinear.append(p)

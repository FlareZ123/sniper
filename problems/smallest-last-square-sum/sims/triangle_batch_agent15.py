"""Exact checks for triangle-sensitive fractional-potential batches (stdlib)."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from random import Random

def check(adj):
    n=len(adj); N=(1<<n)-1
    def bits(S):
        while S:
            b=S&-S; yield b.bit_length()-1; S-=b
    @lru_cache(None)
    def edges(S):return sum((adj[v]&S).bit_count() for v in bits(S))//2
    @lru_cache(None)
    def loads(S):
        if not S:return ()
        m=edges(S); best=None; W=0; T=S
        while T:
            a=Q(m-edges(S^T),T.bit_count())
            if best is None or a<best:best=a; W=T
            elif a==best:W|=T
            T=(T-1)&S
        return tuple(sorted([(v,best) for v in bits(W)]+list(loads(S^W))))
    @lru_cache(None)
    def P(S):return sum(a*a for _,a in loads(S))
    unique=all((adj[v]&adj[w]).bit_count()<=1 for v in range(n) for w in bits(adj[v]))
    counts=[0,0,0]
    for S in range(1,1<<n):
        ds={v:(adj[v]&S).bit_count() for v in bits(S)}; d=min(ds.values()); old=dict(loads(S))
        for v in ds:
            if ds[v]!=d:continue
            W=[w for w in bits(adj[v]&S) if ds[w]==d]
            T=S^(1<<v)
            if not W:
                assert P(S)-P(T)>=Q(3,4)*d*d+(old[v]-Q(d,2))**2
                counts[0]+=1
            for w in W:
                U=T^(1<<w); low=[u for u in bits(adj[v]&adj[w]&U) if ds[u]==d]; c=len(low)
                x=old[v]-Q(d,2); y=old[w]-Q(d,2)
                gamma=sum(t*(t-Q(1,2)) for _,a in loads(U) if (t:=Q(d,2)-a)>Q(1,2))
                assert gamma<=Q(c,2)
                assert P(S)-P(U)>=Q(3,4)*(d*d+(d-1)**2)-Q(1,4)-gamma+(x+y)/2+x*x+y*y
                counts[1]+=1
                if unique and c:
                    assert c==1; z=low[0]; V=U^(1<<z)
                    assert (adj[z]&U).bit_count()==d-2
                    if d==2:assert P(S)-P(V)==3
                    else:
                        assert P(S)-P(V)>=Q(3,4)*(d*d+(d-1)**2+(d-2)**2)+Q(3,4)*(d-3)
                    counts[2]+=1
    return counts,unique

def main():
    rng=Random(151860); cases=[]
    for n in range(1,6):
        es=list(combinations(range(n),2))
        for M in range(1<<len(es)):
            a=[0]*n
            for k,(v,w) in enumerate(es):
                if M>>k&1:a[v]|=1<<w;a[w]|=1<<v
            cases.append(a)
    for _ in range(160):
        n=rng.randrange(6,10); a=[0]*n; p=rng.choice([.2,.4,.6,.8]); es=list(combinations(range(n),2));rng.shuffle(es)
        sparse=rng.randrange(2)
        for v,w in es:
            if rng.random()>=p:continue
            common=a[v]&a[w]
            if sparse and (common.bit_count()>1 or any((a[v]&a[u]).bit_count() or (a[w]&a[u]).bit_count() for u in range(n) if common>>u&1)):continue
            a[v]|=1<<w;a[w]|=1<<v
        cases.append(a)
    counts=[0,0,0]; unique=0
    for a in cases:
        c,u=check(tuple(a));unique+=u
        for i,k in enumerate(c):counts[i]+=k
    print('graphs',len(cases),'edge-triangle-unique',unique,'single/pair/triple',counts,'PASS')
if __name__=='__main__':main()

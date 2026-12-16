"""Exact diagnostics of the round-robin trade lattice and short routing."""
from collections import Counter
from itertools import combinations
from random import Random

def clean(x):return {e:v for e,v in x.items() if v}

def check(n):
    m=n-1;k=n//2;inf=m;inv2=pow(2,-1,m);inv4=pow(4,-1,m)
    def edge(a,b):
        assert a!=b
        return tuple(sorted((a,b)))
    def E(j,d):return edge((j-d)%m,(j+d)%m)
    def cls(d):return min(d%m,-d%m)
    def T(a,b,c,d):
        assert len({a,b,c,d})==4
        return {edge(a,c):1,edge(b,d):1,edge(a,d):-1,edge(b,c):-1}
    def I(s,d):return T(s,inf,(s-2*d)%m,(s+2*d)%m)
    def R(s,d,e):return T((s+d+e)%m,(s-d-e)%m,(s-d+e)%m,(s+d-e)%m)
    def U(s):return T(s,inf,1,2*s)
    def fin(x):return {e:v for e,v in clean(x).items() if inf not in e}
    def add(out,x,c=1):
        for e,v in x.items():out[e]+=c*v
    def bintrade(s,a,b,c,d,swapped=False):
        p=lambda x:1-x if swapped and x in (0,1) else x
        def offset(x,y):
            x,y=p(x),p(y)
            if inf in (x,y):assert s in (x,y);return 0
            assert (x+y-2*s)%m==0
            return cls(x-s)
        return offset(a,b),offset(c,d)
    for s in range(m):
        for d in range(1,m):
            assert fin(I(s,d))=={E(s-d,d):1,E(s+d,d):-1}
            assert bintrade(s,s,inf,(s-2*d)%m,(s+2*d)%m)==(0,cls(2*d))
            for e in range(1,m):
                if cls(e)==cls(d):continue
                assert fin(R(s,d,e))=={E(s+e,d):1,E(s-e,d):1,E(s+d,e):-1,E(s-d,e):-1}
                bintrade(s,(s+d+e)%m,(s-d-e)%m,(s-d+e)%m,(s+d-e)%m)
    for d in range(1,k):
        for u,v in combinations(range(m),2):
            for u,v in ((u,v),(v,u)):
                e=((v-u)*inv4)%m;s=(u+e)%m;acc=Counter()
                if cls(e)==d:
                    add(acc,I((u+e)%m,e));add(acc,I((u+3*e)%m,e))
                else:
                    add(acc,R(s,d,e));add(acc,R((s+2*e)%m,d,e),-1)
                    add(acc,I((s+e+d)%m,e));add(acc,I((s+e-d)%m,e))
                assert fin(acc)=={E(u,d):1,E(v,d):-1},(n,d,u,v)
    for s in range(2,k):
        assert fin(U(s))=={edge(s,1):1,edge(s,2*s):-1}
        assert bintrade(s,s,inf,1,2*s,True)==(0,cls(s))
    # Exact decompositions; arbitrary centers test integrality, not congestion.
    rng=Random(n)
    finite=list(combinations(range(m),2))
    for _ in range(20):
        Z=Counter()
        for _ in range(3*m):
            a,b=rng.sample(finite,2);Z[a]+=1;Z[b]-=1
        W=Counter(Z);result=Counter()
        def apply(t,c=1):add(result,t,c);add(W,fin(t),-c)
        parity=lambda d:sum(W[E(j,d)] for j in range(m))%2
        for s in range(k-1,1,-1):
            if parity(cls(s*inv2)):apply(U(s))
        assert all(parity(d)==0 for d in range(1,k))
        S={d:sum(W[E(j,d)] for j in range(m)) for d in range(1,k)}
        pos=[d for d,v in S.items() for _ in range(max(0,v//2))]
        neg=[d for d,v in S.items() for _ in range(max(0,-v//2))]
        assert len(pos)==len(neg)
        for d,e in zip(pos,neg):apply(R(rng.randrange(m),d,e))
        assert all(sum(W[E(j,d)] for j in range(m))==0 for d in range(1,k))
        for d in range(1,k):
            pos=[j for j in range(m) for _ in range(max(0,W[E(j,d)]))]
            neg=[j for j in range(m) for _ in range(max(0,-W[E(j,d)]))]
            rng.shuffle(neg)
            for u,v in zip(pos,neg):
                e=((v-u)*inv4)%m;s=(u+e)%m
                if cls(e)==d:
                    apply(I((u+e)%m,e));apply(I((u+3*e)%m,e))
                else:
                    apply(R(s,d,e));apply(R((s+2*e)%m,d,e),-1)
                    apply(I((s+e+d)%m,e));apply(I((s+e-d)%m,e))
        assert not clean(W) and fin(result)==clean(Z)
        assert all(sum(v for e,v in result.items() if j in e)==0 for j in range(n))
    print(n,'all identities and 20 decompositions PASS')

if __name__=='__main__':
    for n in range(8,33,2):check(n)

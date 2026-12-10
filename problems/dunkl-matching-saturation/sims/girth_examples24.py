# Direct exact GF(2) matching-polynomial rank diagnostic for strict examples.
from math import comb
from itertools import combinations

def rank(n,k,H):
    H={tuple(sorted(e)) for e in H}; cols={sum(1<<i for i in c):j for j,c in enumerate(combinations(range(n),k))}; basis={}; target=comb(n,k)-comb(n,k-1)
    def match(V,k):
        if k==0: yield ();return
        if len(V)<2*k:return
        a,*R=V
        if len(V)>2*k:yield from match(R,k)
        for b in R:
            if (a,b) not in H:
                for M in match([x for x in R if x!=b],k-1):yield ((a,b),)+M
    for M in match(list(range(n)),k):
        mons=[0]
        for a,b in M:mons=[m|(1<<i) for m in mons for i in (a,b)]
        v=sum(1<<cols[m] for m in mons)
        while v:
            i=v.bit_length()-1
            if i in basis:v^=basis[i]
            else:basis[i]=v;break
        if len(basis)==target:break
    assert len(basis)==target,(n,k,len(basis),target)
    return len(basis)
for d in (4,5):
    H=[(0,1)]+[(0,i) for i in range(2,d+1)]+[(1,i) for i in range(d+1,2*d)]
    n,k=2*d+1,d
    print('double-star + isolate:',n,k,rank(n,k,H),flush=True)
    n,k=2*d+3,d+1
    H+=list(combinations(range(2*d,2*d+3),2))
    print('double-star + triangle:',n,k,rank(n,k,H),flush=True)

"""Independent exact repeat-lucky global upper bound and literal witness.
Tuple holes and gap-pattern adaptive cap, no bitmask or C++ outputs as premises.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb

@lru_cache(None)
def gap_cap(g):
    m=len(g)+1
    if m==1:return 1
    child=[]
    for i in range(m):
        if i==0: h=g[1:]
        elif i==m-1:h=g[:-1]
        else:h=g[:i-1]+(True,)+g[i+1:]
        child.append(gap_cap(h))
    return max(child+[child[i]+child[i+1] for i,b in enumerate(g) if b])

@lru_cache(None)
def cap(H):return gap_cap(tuple(b>a+1 for a,b in zip(H,H[1:]))) if H else 1
@lru_cache(None)
def next_holes(H,p):
    if p in H:return (tuple(x for x in H if x!=p),)
    k=sum(x<p for x in H)
    return tuple(H[:i]+H[i+1:] for i in (k-1,k) if 0<=i<len(H))

def check(n):
    B=comb(n-1,(n-1)//2)
    nodes=0
    def prove(dist,available):
        nonlocal nodes
        nodes+=1
        if sum(w*cap(H) for H,w in dist.items())<=B:return
        assert next(iter(dist)),(n,dist,available)
        for p in available:
            nd=Counter()
            for H,w in dist.items():
                for G in next_holes(H,p):nd[G]+=w
            prove(nd,available if p in S else available-{p})
    for k in range(1,n//2+1):
        for S in combinations(range(n),k):
            prove(Counter({tuple(x for x in range(n) if x not in S):1}),set(range(n)))
    return nodes

def literal_witness():
    a=(5,)*8+(9,)*4
    n=len(a)
    def gen(H,i,c,L):
        if not H:
            yield c,L;return
        p=a[i]
        for G in next_holes(H,p):
            q=next(x for x in H if x not in G)
            yield from gen(G,i+1,c+(max(0,p-q),),L|({p} if p==q else set()))
    def success(c):
        H=set(range(n))
        for p,v in zip(a,c):
            lo=[x for x in H if p-v<=x<=p]
            hi=[x for x in H if x>p]
            if lo:H.remove(max(lo))
            elif hi:H.remove(min(hi))
            else:return False
        return True
    cs=list(gen(tuple(range(n)),0,(),set()))
    assert len(cs)==len({c for c,L in cs})==469
    good=0;decs=0
    for c,L in cs:
        assert all(0<=v<=i for i,v in enumerate(c)) and success(c)
        for i,v in enumerate(c):
            if v:
                assert not success(c[:i]+(v-1,)+c[i+1:]);decs+=1
        good+={5,9}<=L
    assert good==168
    return len(cs),decs,good
if __name__=='__main__':
    for n in range(3,13):print(n,check(n),flush=True)
    print('witness (canonical/minimal, positive decrements, repeat-lucky):',literal_witness())

from itertools import combinations
from collections import defaultdict

def good(g):
    if min(g)<2 or len(set(g))!=len(g): return False
    pairs=defaultdict(int)
    for a,b in combinations(g,2): pairs[a+b]+=1
    if any(x in pairs for x in g): return False
    return all(pairs[a+b]==1 and a+b+1 not in pairs and a+b+1 not in g for a,b in zip(g,g[1:]))

def encode(n,positions):
    # Evaluate at 2**(2*n+2), injective by the coefficient bound in proof.
    shift=2*n+2; pp,p=0,1
    for i in range(1,n+1):
        pp,p=p,(p<<shift)-(p if i in positions else 0)-pp
    return p

if __name__ == "__main__":
    for n in (30,36,42):
        d={}; count=0; collision=0; goodcount=0
        for p in combinations(range(1,n+1),4):
            rev=tuple(n+1-x for x in p[::-1])
            if p>rev: continue
            g=tuple(b-a for a,b in zip((0,)+p,p+(n+1,)))
            isgood=good(g); goodcount+=isgood; count+=1
            v=encode(n,p)
            if v in d:
                collision+=1
                assert not isgood and not d[v][1],(n,p,d[v])
            else: d[v]=(p,isgood)
        print(n,count,goodcount,collision,flush=True)

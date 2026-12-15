"""Exact finite checks for the three small rank-four profiles; stdlib only."""
from itertools import combinations, product
from collections import Counter, defaultdict
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'rank-four-further-agent10'))
from minhigh import parse_profiles, solve_profile
P=17

def affreps(k):
    seen=set()
    out=[]
    for A in combinations(range(P),k):
        if A in seen: continue
        out.append(A)
        seen.update(tuple(sorted((u*a+b)%P for a in A)) for u in range(1,P) for b in range(P))
    return out

R=affreps(4)
assert len(R)==11
for e,H in [(4,8),(4,9),(5,9)]:
    eligible=[]
    for A in R:
        for K in R:
            maxima=[max(Counter((k+u*a)%P for a in A for k in K).values()) for u in range(1,P)]
            if 4 in maxima or maxima.count(3)>H-e-4: continue
            eligible.append((A,K))
    assert eligible==[((0,1,2,3),(0,1,4,5)),((0,1,4,5),(0,1,2,3))]
    for A,K in eligible:
        forces=[]
        for u in range(1,P):
            F=set()
            for z in range(P):
                pts=[(a,(z-u*a)%P) for a in A]
                if sum(k in K for a,k in pts)==2:
                    F.update((a,k) for a,k in pts if k not in K)
            forces.append(F)
        minimum=min(len(set().union(*(forces[i] for i in G))) for G in combinations(range(P-1),H-1))
        print('negative',e,H,A,K,'forced minimum',minimum,'budget',e+16,flush=True)
        assert minimum>e+16

def projectivities():
    for a,b,c,d in product(range(P),repeat=4):
        if (a*d-b*c)%P==0: continue
        if next(v for v in (a,b,c,d) if v)!=1: continue
        g=[]
        for x in range(P+1):
            n,h=(a*x+b,c*x+d) if x<P else (a,c)
            g.append(n*pow(h,-1,P)%P if h%P else P)
        yield tuple(g)

perms=list(projectivities())
assert len(perms)==4896
for e,raw,normalized,leaves in [(4,42,37,130),(5,18,18,0)]:
    lines=Path(sys.argv[1]).read_text().splitlines()
    assert sum(line.startswith(f'WITNESS e={e} ') for line in lines)==raw
    rows=parse_profiles(sys.argv[1],e)
    assert len(rows)==normalized
    cats=defaultdict(set)
    counts=Counter()
    total=0
    for A,n in rows:
        nodes,free,surv=solve_profile(A,n,e)
        total+=len(surv)
        for bad,B in surv:
            assert len(B)==17+e and len(set(B))==len(B)
            assert all(len({(y-u*x)%P for x,y in B})==P for u in range(P) if u not in bad)
            M=tuple(sorted(bad+[P]))
            canon=min(tuple(sorted(g[x] for x in M)) for g in perms)
            cats[canon].update(g[P] for g in perms if tuple(sorted(g[x] for x in M))==canon)
            counts[canon]+=1
    print('local',e,'raw',raw,'normalized',normalized,'leaves',total,'types',len(cats),flush=True)
    assert total==leaves
    if e==4:
        assert len(cats)==6
        assert sorted(map(len,cats.values()))==[1,2,2,2,2,2]
        for M,W in sorted(cats.items()):
            print(M,sorted(W),counts[M],flush=True)
        assert max(map(len,cats.values()))*2 < 13-e
    else:
        assert not cats
print('PASS: all three small profiles excluded subject to inherited lemmas')

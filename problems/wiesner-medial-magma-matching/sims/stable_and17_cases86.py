"""Complete heavy-owner histogram census for stable AND, n=17,m=7,b=1."""
from itertools import product, permutations
from functools import lru_cache
from collections import Counter, defaultdict
import sys

C2 = lambda n: n*(n-1)//2
Q = lambda g: sum(map(C2,g))
ov = lambda g,h: sum(map(min,g,h))

@lru_cache(None)
def W(s,t,T):
    return sum(sorted(i+j for i in range(s) for j in range(t))[:T])

def aa_grid(a,p,b,k):
    def term(T,q):
        f,r=divmod(T,q)
        return (q-r)*W(a,a,f)+r*W(a,a,f+1)
    return (term(a*a-k*k,p)+term(k*k,b)+1)//2

def cases(k):
    p=6; a=10; R=8; u=a-k
    D=[]
    for i in range(p):
        D.append([off[:i]+(a-sum(off),)+off[i:] for off in product(range(2),repeat=p-1)])
    stats=Counter(); out=defaultdict(list)
    for h in product(range(3),repeat=p):
        if sum(h)!=u or tuple(sorted(h[1:],reverse=True))!=h[1:]: continue
        cap=R*C2(a)-aa_grid(a,p,1,k)-Q(h)-C2(k)
        H=(h[0]+6,)+h[1:]
        def valid(g):
            G=(g[0]+7,)+g[1:]
            return ov(g,h)<=2 and ov(G,H)<=8
        dom=[[g for g in v if valid(g)] for v in D]
        if any(not v for v in dom): continue
        lo=[0]*(p+1)
        for i in reversed(range(p)): lo[i]=lo[i+1]+min(map(Q,dom[i]))
        def rec(chosen,cost):
            stats['nodes']+=1; i=len(chosen)
            if cost+lo[i]>cap: return
            if i==p:
                stats['leaves']+=1; out[h].append(tuple(chosen)); return
            for g in dom[i]:
                if all(ov(g,f)<=1 for f in chosen): rec(chosen+[g],cost+Q(g))
        rec([],0)
    reps=[]
    for h,gg in out.items():
        pp=[(0,)+p for p in permutations(range(1,6)) if tuple(h[i] for i in p)==h[1:]]
        universe=set(gg); remaining=set(universe)
        while remaining:
            g=min(remaining); reps.append((h,g))
            orbit={tuple(tuple(g[p[i]][p[j]] for j in range(6)) for i in range(6)) for p in pp}
            assert orbit.issubset(universe)
            remaining.difference_update(orbit)
    expected={2:(7605,2400,165),3:(29750,10810,1775),4:(179394,89944,12159)}
    assert (stats['nodes'],stats['leaves'],len(reps))==expected[k]
    print('k',k,'stats',dict(stats),'orbit representatives',len(reps),file=sys.stderr)
    return reps

if __name__=='__main__':
    k=int(sys.argv[1]); reps=cases(k)
    print(len(reps))
    for h,gs in reps: print(*h,*[v for g in gs for v in g])

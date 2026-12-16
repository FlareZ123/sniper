"""Exact regression checks for A62's arbitrary-tree guarded merges/full grids."""
from itertools import permutations, product, combinations
from collections import defaultdict
import random


def avoids(p):
    for i in range(len(p)-3):
        for j in range(i+3,len(p)):
            a,d=p[i],p[j]
            if a>=d or any(a<v<d for v in p[i+1:j]):
                continue
            b=max((v for v in p[i+1:j] if v<a),default=None)
            c=min((v for v in p[i+1:j] if v>d),default=None)
            if b is not None and c is not None and p.index(b)<p.index(c):
                return False
    return True


def literal(p):
    for i,j,k,l in combinations(range(len(p)),4):
        a,b,c,d=(p[t] for t in (i,j,k,l))
        if b<a<d<c and sum(b<=x<=c for x in p[i:l+1])==4:
            return False
    return True


def tree(p,maximum=False):
    if not p:return ()
    i=p.index((max if maximum else min)(p))
    return (tree(p[:i],maximum),tree(p[i+1:],maximum))


def merges(p,q):
    if not p or not q:
        return (q+p,)
    i=p.index(max(p));j=q.index(min(q))
    return (q+p,)+tuple(l+(p[i],q[j])+r for l in merges(p[:i],q[:j]) for r in merges(p[i+1:],q[j+1:]))


def merge_count(t,u):
    if not t or not u:return 1
    return 1+merge_count(t[0],u[0])*merge_count(t[1],u[1])


def grid(ps,rs):
    m,s=len(rs),len(ps)
    return tuple(c*m+ps[c][i] for i,r in enumerate(rs) for c in sorted(range(s),key=r.__getitem__))


def alternating(p):
    if len(p)<2:return 0
    a=1 if p[0]<p[1] else -1
    return a if all((x<y)==(a==(-1)**i) for i,(x,y) in enumerate(zip(p,p[1:]))) else 0


def run():
    cases={n:[p for p in permutations(range(n)) if avoids(p)] for n in range(7)}
    assert all(avoids(p)==literal(p) for n in range(8) for p in permutations(range(n)))
    count=0; pairs=0
    for n in range(6):
        for m in range(6):
            for p in cases[n]:
                for q0 in cases[m]:
                    q=tuple(x+n+1 for x in q0)
                    outputs=merges(p,q)
                    assert len(set(outputs))==len(outputs)==merge_count(tree(p,True),tree(q))
                    for o in outputs:
                        assert all(avoids(a+o+b) for a,b in product([(),(n+.5,)], [(),(n,)]))
                        count+=1
                    pairs+=1
    rng=random.Random(62)
    classes={}
    for n in (4,5,6,7,8):
        d=defaultdict(list)
        for p in permutations(range(n)):
            a=alternating(p)
            if a and avoids(p):
                d[(tree(p),tree(p,True),a)].append(p)
        key=max((k for k in d if k[2]==1),key=lambda k:len(d[k])*len(d.get((k[1],k[0],-1),())))
        classes[n]=(d[key],d[(key[1],key[0],-1)])
        print('best alternating swapped-profile product',n,len(classes[n][0]),len(classes[n][1]))
    grids=0
    for m,s in product(classes,repeat=2):
        for _ in range(50):
            ps=[rng.choice(classes[m][c%2]) for c in range(s)]
            rs=[rng.choice(classes[s][1-i%2]) for i in range(m)]
            assert avoids(grid(ps,rs)),(m,s,ps,rs)
            grids+=1
    print('PASS:',pairs,'input pairs;',count,'distinct guarded merges;',grids,'rectangular grids')

if __name__=='__main__':run()

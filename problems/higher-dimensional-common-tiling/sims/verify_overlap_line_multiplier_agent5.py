"""All-direction univariate multiplier obstruction for the known (4,5) near-core.
Uses only the published source graph, integer arithmetic and finite sets.
"""
from collections import Counter, defaultdict
from math import gcd
from functools import reduce
from verify_overlap_reembedding_agent5 import source_graph

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cross(a,b):
    x,y,z=a;u,v,w=b
    return y*w-z*v,z*u-x*w,x*v-y*u

def primitive(v):
    g=reduce(gcd,v);assert g
    v=tuple(x//g for x in v)
    return v if next(x for x in v if x)>0 else tuple(-x for x in v)

def polys():
    S,M,_,_=source_graph(6)
    adj=defaultdict(list)
    for i,E in enumerate(M):
        for p,q in E:
            a=int(i>=3);adj[p].append((q,a));adj[q].append((p,-a))
    h={min(S):0};todo=[min(S)]
    for p in todo:
        for q,a in adj[p]:
            if q in h:assert h[q]==h[p]+a
            else:h[q]=h[p]+a;todo.append(q)
    assert len(h)==len(S)
    f={p:(p[0],p[1]-2*h[p],p[2]) for p in S}
    F=Counter(f.values());Ps=[F]
    D=[(1,0,0),(0,1,0),(0,0,1),(1,4,0),(0,5,1)]
    for d,E in zip(D,M):
        P=Counter()
        for p,q in E:
            a,b=f[p],f[q]
            assert add(a,d)==b
            P[a]+=1
        assert P+Counter({add(p,d):m for p,m in P.items()})==F
        Ps.append(P)
    assert len(F)==1230 and Counter(F.values())=={1:1212,2:18}
    assert F[min(F)]==1
    return Ps,D

def line_patterns(P,d):
    G=defaultdict(dict);dd=dot(d,d)
    for p,m in P.items():G[cross(p,d)][dot(p,d)]=m
    patterns=set()
    for g in G.values():
        a,b=min(g),max(g)
        assert all((t-a)%dd==0 for t in g)
        patterns.add(tuple(g.get(t,0) for t in range(a,b+1,dd)))
    return patterns

def main():
    Ps,D=polys();Q=D[-1]
    candidates=None;checks=0
    for P in Ps:
        for p in sorted(P):
            if candidates is None:
                candidates={primitive(sub(q,p)) for q in P if q!=p}
            else:
                candidates={d for d in candidates if any(q!=p and cross(sub(q,p),d)==(0,0,0) for q in P)}
            checks+=1
            if candidates=={Q}:break
        if candidates=={Q}:break
    assert candidates=={Q}
    patterns=set().union(*(line_patterns(P,Q) for P in Ps))
    required={(1,0,0,1),(1,0,1,0,1),(1,1,1,2,1,1,1)}
    assert required<=patterns
    print('all candidate directions reduced to Q after',checks,'point tests')
    print('Q patterns',sorted(''.join(map(str,p)) for p in patterns))
    print('exact univariate obstruction PASS')

if __name__=='__main__':main()

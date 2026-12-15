"""Exact simple-path differential tests for the all-degree twin deletion criterion.
Fixed witness plus deterministic C6-free greedy extensions; not an exhaustive graph census.
"""
from itertools import combinations
from random import Random

def adj(V,E):
    g={v:set() for v in V}
    for a,b in E:
        if a in V and b in V:g[a].add(b);g[b].add(a)
    return g

def path(g,a,b,k):
    def go(v,seen,left):
        if left==0:return v==b
        if v==b:return False
        return any(go(w,seen|{w},left-1) for w in g[v]-seen)
    return go(a,{a},k)

def missing(g):
    return {(u,v) for u,v in combinations(sorted(g),2) if v not in g[u] and not path(g,u,v,5)}

def free(g):
    return all(not path(g,u,v,5) for u,v in combinations(sorted(g),2) if v in g[u])

def check(g,S,mid,x,L):
    assert free(g) and not missing(g)
    h=adj(set(g)-{x,L}-set(sum(mid.values(),[])),[(a,b) for a in g for b in g[a] if a<b]); y=min(S)
    z={t:next(iter(h[t]&S)) for t in S}
    B={t:{v for v in h if v not in S and path(h,t,v,2) and not path(h,t,v,4) and all(not path(h,u,v,2) for u in S-{t})} for t in S}
    assert not B[y] and all(path(h,y,t,4) for t in S-{y})
    count=0;bad=0;needs_four=0
    for n in range(len(S)):
      for T in combinations(sorted(S-{y}),n):
        T=set(T); simple=T|{y}
        E=[(a,b) for a in g for b in g[a] if a<b]
        gg=adj(set(g)-{L}-{mid[t][0] for t in T},E)
        criterion=not any(B[t] for t in T) and all(path(h,t,s,4) for t in T for s in S-{t}) and all(path(h,t,z[t],3) for t in simple if z[t] in simple)
        predicted=set()
        for t in T:
          a=mid[t][1]
          predicted|={tuple(sorted((a,v))) for v in B[t]}
          predicted|={tuple(sorted((a,s))) for s in S-{t} if not path(h,t,s,4)}
        for t in simple:
          if z[t] in simple and not path(h,t,z[t],3):
            a=mid[t][-1];b=mid[z[t]][-1];predicted.add(tuple(sorted((a,b))))
        actual=missing(gg)
        assert criterion==(not actual), (T,criterion,actual)
        assert actual==predicted,(T,actual,predicted)
        count+=1;bad+=bool(actual)
        if any(not path(h,t,s,4) for t in T for s in S-{t}):needs_four+=1
    return count,bad,needs_four

def example():
    E=[(0,8),(0,1),(0,3),(0,9),(1,5),(1,6),(1,10),(1,11),(2,3),(2,5),(2,6),(3,4),(7,11),(8,10),(9,10),(10,11)]
    return check(adj(set(range(12)),E),{0,1},{0:[3],1:[5,6]},2,4)

def random_example(k,extra,rng):
    # fixed fan, all added edges lie in H
    S=set(range(k+1));x=k+1;L=k+2
    mid={};n=k+3
    for t in sorted(S):
        mid[t]=list(range(n,n+(1 if t==0 else 2)));n+=len(mid[t])
    E=[(t,t+1) for t in range(0,k+1,2)]+[(x,m) for t in S for m in mid[t]]+[(t,m) for t in S for m in mid[t]]+[(L,mid[0][0])]
    hvertices=S|set(range(n,n+extra));g=adj(set(range(n+extra)),E)
    pairs=[(u,v) for u,v in combinations(sorted(hvertices),2) if v not in g[u]]
    rng.shuffle(pairs)
    for u,v in pairs:
        if not path(g,u,v,5):g[u].add(v);g[v].add(u)
    if missing(g):return None
    assert free(g)
    return check(g,S,mid,x,L)

if __name__=='__main__':
    fixed=example()
    assert fixed==(2,1,0)
    print('fixed',fixed,flush=True)
    rng=Random(145)
    expected={1:[22,44,19,0],3:[27,216,118,54],5:[5,160,133,108]}
    for k in (1,3,5):
        counts=[0,0,0,0]
        for i in range(200):
            r=random_example(k,5+i%12,rng)
            if r is not None:
                counts[0]+=1
                for j,v in enumerate(r):counts[j+1]+=v
        assert counts==expected[k],(k,counts)
        print(k,counts,flush=True)
    print('PASS: exact missing-pair criterion, 54 random saturated fans, 420 deletion subsets plus fixed witness')

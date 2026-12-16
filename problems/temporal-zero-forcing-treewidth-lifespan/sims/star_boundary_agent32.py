"""Temporal-star dichotomy: exact algorithms and reproducible reduction tests.
Leaf i has nonempty set L[i] of positive integer activation times.
Vertex 0 is centre, vertices 1..n are leaves. Weights are nonnegative.
"""
from itertools import combinations, product
from random import Random

def simulate(L, seeds):
    n=len(L)
    S=set(seeds)
    times=sorted(set().union(*L))
    for t in times:
        active={i+1 for i,A in enumerate(L) if t in A}
        add=set()
        if 0 not in S:
            if active&S:
                add.add(0)
        elif len(active-S)==1:
            add=active-S
        S |= add
    return len(S)==n+1

def brute(L, weights):
    n=len(L)+1
    return min(sum(weights[i] for i in range(n) if mask>>i&1)
               for mask in range(1<<n)
               if simulate(L,{i for i in range(n) if mask>>i&1}))

def center_fixed(L, weights, after=0, mandatory=()):
    """Maximum weight of nonseed leaves, interval or (2,2)-bounded schedules.
    Truncate before and at after; mandatory indexes are zero-based leaf seeds.
    Returns set of zero-based nonseed leaves.
    """
    blocked=set(mandatory)
    A={i:set(t for t in times if t>after) for i,times in enumerate(L) if i not in blocked}
    A={i:ts for i,ts in A.items() if ts}
    if all(max(ts)-min(ts)+1==len(ts) for ts in A.values()):
        best={}
        for i,ts in A.items():
            t=min(ts)
            if t not in best or weights[i]>weights[best[t]]:
                best[t]=i
        return set(best.values())
    assert all(len(ts)<=2 for ts in A.values())
    inc={}
    for i,ts in A.items():
        for t in ts:inc.setdefault(t,[]).append(i)
    assert all(len(e)<=2 for e in inc.values())
    adj={t:set() for t in inc}
    for ts in A.values():
        if len(ts)==2:
            x,y=sorted(ts);adj[x].add(y);adj[y].add(x)
    def compat(t,a,s,b):
        if t>s:return compat(s,b,t,a)
        return not (a!=-1 and b!=-1 and t in A[b])
    def weight(i):return 0 if i==-1 else weights[i]
    seen=set();answer=set()
    for v in adj:
        if v in seen:continue
        comp={v};todo=[v]
        while todo:
            u=todo.pop()
            for z in adj[u]-comp:comp.add(z);todo.append(z)
        seen|=comp
        first=min(comp,key=lambda t:(len(adj[t]),t))
        order=[first]
        while True:
            cand=adj[order[-1]]-set(order)
            if not cand:break
            order.append(min(cand))
        assert set(order)==comp
        cyclic=len(order)>2 and first in adj[order[-1]]
        best=(-1,[])
        for start in [-1]+inc[first]:
            dp={start:(weight(start),[start])}
            for t,s in zip(order,order[1:]):
                nd={}
                for b in [-1]+inc[s]:
                    for a,(cost,path) in dp.items():
                        if compat(t,a,s,b):
                            candidate=(cost+weight(b),path+[b])
                            if b not in nd or candidate[0]>nd[b][0]:nd[b]=candidate
                dp=nd
            for a,val in dp.items():
                if cyclic and not compat(order[-1],a,first,start):continue
                if val[0]>best[0]:best=val
        assert best[0]>=0
        chosen={i for i in best[1] if i!=-1}
        assert sum(weights[i] for i in chosen)==best[0]
        answer|=chosen
    return answer

def algorithm(L,weights):
    n=len(L)
    total=sum(weights[1:])
    nonseed=center_fixed(L,weights[1:])
    candidates=[(weights[0]+total-sum(weights[i+1] for i in nonseed),
                 {0}|{i+1 for i in range(n) if i not in nonseed})]
    for i,A in enumerate(L):
        nonseed=center_fixed(L,weights[1:],after=min(A),mandatory=(i,))
        candidates.append((total-sum(weights[j+1] for j in nonseed),
                           {j+1 for j in range(n) if j not in nonseed}))
    value,seeds=min(candidates,key=lambda x:x[0])
    assert sum(weights[i] for i in seeds)==value and simulate(L,seeds)
    return value

def vc(n,E):
    return min(sum(mask>>i&1 for i in range(n)) for mask in range(1<<n)
               if all(mask>>u&1 or mask>>v&1 for u,v in E))

def red_23(n,E):
    # Each leaf activation multiplicity <=2; max active edges per snapshot <=3.
    # Require no isolated base vertices.
    assert set().union(*(set(e) for e in E))==set(range(n))
    L=[{1}]
    for j,(u,v) in enumerate(E):
        L += [{2+u,2+n+j},{2+v,2+n+j}]
    return L

def red_32(n,E):
    # Each leaf activation multiplicity <=3; max active edges per snapshot <=2.
    inc=[[i for i,e in enumerate(E) if v in e] for v in range(n)]
    # Distinct distinguished incident edges for each vertex, if they exist.
    match={}
    def augment(v,seen):
        for e in inc[v]:
            if e in seen:continue
            seen.add(e)
            if e not in match or augment(match[e],seen):
                match[e]=v;return True
        return False
    if not all(augment(v,set()) for v in range(n)):return None
    distinguished={v:e for e,v in match.items()}
    L=[{1}]+[set() for _ in range(n+len(E))]
    # Zero-based leaf labels: special 0; set leaves 1..n; elements n+1..n+m.
    clock=1
    def event(*leaves):
        nonlocal clock
        clock+=1
        for i in leaves:L[i].add(clock)
    relay={}
    for v in range(n):
        for e in inc[v]:
            if distinguished[v]==e:continue
            relay[v,e]=len(L);L.append(set())
            event(1+v,relay[v,e])
    for (v,e),r in relay.items():event(r,1+n+e)
    for v,e in distinguished.items():event(1+v,1+n+e)
    for r in relay.values():event(r)
    return L

def graph_cases(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        E=[e for j,e in enumerate(edges) if mask>>j&1]
        if E and set().union(*(set(e) for e in E))==set(range(n)) and all(sum(v in e for e in E)<=3 for v in range(n)):
            yield E

def main():
    rng=Random(32);counts=[0]*4
    # Exhaustively test all schedules on up to 3 leaves and 3 times (2,2).
    for n in range(1,4):
        choices=[set(c) for r in (1,2) for c in combinations(range(1,4),r)]
        for L in product(choices,repeat=n):
            if any(sum(t in s for s in L)>2 for t in range(1,4)):continue
            w=[rng.randrange(8) for _ in range(n+1)]
            assert algorithm(L,w)==brute(L,w),(L,w)
            counts[0]+=1
    for _ in range(1000):
        n=rng.randrange(1,9);T=rng.randrange(1,8)
        L=[]
        for i in range(n):
            a=rng.randrange(1,T+1);b=rng.randrange(a,T+1);L.append(set(range(a,b+1)))
        w=[rng.randrange(8) for _ in range(n+1)]
        assert algorithm(L,w)==brute(L,w),(L,w)
        counts[1]+=1
    # All no-isolate subcubic simple graphs through 4 vertices; plus 5-cycles,
    # and additional 5-vertex sparse graphs with <=5 edges.
    for n in range(2,6):
        for E in graph_cases(n):
            if n==5 and len(E)>5:continue
            L=red_23(n,E);w=[1]*(len(L)+1)
            assert max(map(len,L))<=2 and all(sum(t in A for A in L)<=3 for t in set().union(*L))
            assert brute(L,w)==len(E)-n+vc(n,E)+1,(n,E)
            counts[2]+=1
            # Bound expensive brute force to <=15 vertices. Degree 3, 5 vertices
            # often yields 18 leaves; those are not enumerated here.
            L=red_32(n,E)
            if L is not None and len(L)+1<=15:
                assert max(map(len,L))<=3 and all(sum(t in A for A in L)<=2 for t in set().union(*L))
                assert brute(L,[1]*(len(L)+1))==vc(n,E)+1,(n,E)
                counts[3]+=1
    print('2x2 exhaustive, interval random, 2x3 reductions, 3x2 reductions:',counts)
if __name__=='__main__':main()

#!/usr/bin/env python3
"""Independent exact Jaeger/greedoid census, Agent36, 2026-12-04.
Usage: python jaeger_census_agent36.py [nmax]  (default 7).
All sets use integer masks. An edge is stored as a pair (u,v), u<v.
"""
from itertools import combinations, product, permutations
from collections import Counter, defaultdict
import sys

def bits(m):
    while m:
        b=m&-m; yield b.bit_length()-1; m-=b

def connected(n, edges, mask):
    p=list(range(n))
    def root(u):
        while p[u]!=u:
            u=p[u]
        return u
    for e in bits(mask):
        u,v=edges[e]; p[root(u)]=root(v)
    return len({root(v) for v in range(n)})==1

def trees(n,E):
    return [sum(1<<e for e in s) for s in combinations(range(len(E)),n-1) if connected(n,E,sum(1<<e for e in s))]

def orientations(n,E,T):
    tree=[[] for _ in range(n)]
    for e in bits(T):
        u,v=E[e]; tree[u].append(v);tree[v].append(u)
    stack=[(0,-1)]; order=[]
    while stack:
        u,p=stack.pop();order.append((u,p));stack.extend((v,u) for v in tree[u] if v!=p)
    for signs in product((-1,1),repeat=n-1):
        height=[0]*n
        for (u,p),s in zip(order[1:],signs):height[u]=height[p]+s
        if all(abs(height[u]-height[v])==1 for u,v in E):
            yield sum(1<<e for e,(u,v) in enumerate(E) if height[v]>height[u])

def ribbons(n,E):
    inc=[[e for e,uv in enumerate(E) if v in uv] for v in range(n)]
    for rings in product(*(tuple((x[0],)+p for p in permutations(x[1:])) for x in inc)):
        yield rings

def tours(n,E,T,rings):
    # Dart index 2e for smaller endpoint, 2e+1 for larger.
    nxt=[0]*(2*len(E))
    for u,ring in enumerate(rings):
        for e,f in zip(ring,ring[1:]+ring[:1]):
            nxt[2*e+(E[e][1]==u)]=2*f+(E[f][1]==u)
    for e in bits(T):
        nxt[2*e],nxt[2*e+1]=nxt[2*e+1],nxt[2*e]
    result=[]
    d=0
    for i in range(len(nxt)):
        result.append(d);d=nxt[d]
    assert d==0 and len(set(result))==len(nxt)
    return result

def jaeger_masks(E,Ts,rings,n,ors):
    # Compute first-visit orientation for each tree and each starting dart.
    base_masks=[[] for _ in range(2*len(E))]
    full=(1<<len(E))-1
    for T in Ts:
        tour=tours(n,E,T,rings); omitted=full^T
        pos={d:i for i,d in enumerate(tour)}
        ori=sum(1<<e for e in bits(omitted) if pos[2*e]<pos[2*e+1])
        for d in tour:
            base_masks[d].append((omitted,ori))
            if omitted&(1<<(d//2)):ori^=1<<(d//2)
    for ori in ors:
        for d, lst in enumerate(base_masks):
            B=tuple(sorted(O for O,a in lst if (a^ori)&O==0))
            yield ori,d,B

def compat(n,E,T,U,ori):
    p=list(range(n))
    def find(u):
        while p[u]!=u:u=p[u]
        return u
    for e in bits(T&U):
        u,v=E[e];p[find(u)]=find(v)
    adj=defaultdict(set);deg={find(u):0 for u in range(n)}
    for mask,rev in ((T&~U,0),(U&~T,1)):
        for e in bits(mask):
            u,v=E[e]
            if bool(ori&(1<<e))==bool(rev):u,v=v,u
            u,v=find(u),find(v)
            if u==v:return False
            if v not in adj[u]:adj[u].add(v);deg[v]+=1
    stack=[u for u in deg if deg[u]==0]; count=0
    while stack:
        u=stack.pop();count+=1
        for v in adj[u]:
            deg[v]-=1
            if deg[v]==0:stack.append(v)
    return count==len(deg)

def greedoid_rank3(B):
    if not B: return False,None
    k=B[0].bit_count(); ground=0
    for b in B:ground|=b
    if k==0:return True,{0}
    if k==1:return True,{0,*B}
    singles=[1<<i for i in bits(ground)]
    if k==2:
        eligible=[s for s in singles if all(s&b or any((s|t) in B for t in (1<<i for i in bits(b))) for b in B)]
        return (True,{0,*eligible,*B}) if all(any(s&b for s in eligible) for b in B) else (False,None)
    assert k==3
    base=set(B)
    pairs={b^(1<<i) for b in B for i in bits(b)}
    eligible={p for p in pairs if all(any((p|(1<<i)) in base for i in bits(b&~p)) for b in B)}
    if any(not any(p&b==p for p in eligible) for b in B):return False,None
    singles=[s for s in singles if all(any((s|(1<<i)) in eligible for i in bits(b&~s)) for b in B)]
    if not singles:return False,None
    for sm in range(1,1<<len(singles)):
        S=[singles[i] for i in bits(sm)];ss=0
        for s in S:ss|=s
        P={p for p in eligible if p&ss}
        while True:
            Q={p for p in P if all(s&p or any((s|(1<<i)) in P for i in bits(p)) for s in S)}
            if Q==P:break
            P=Q
        if not P:continue
        if any(not any(p&b==p for p in P) for b in B):continue
        if any(not any((s|(1<<i)) in P for i in bits(b&~s)) for b in B for s in S):continue
        F={0,*S,*P,*B}
        assert verify_greedoid(F,base)
        return True,F
    return False,None

def verify_greedoid(F,B):
    if 0 not in F:return False
    if any(x and not any((x^(1<<i)) in F for i in bits(x)) for x in F):return False
    if any(x.bit_count()>y.bit_count() and not any((y|(1<<i)) in F for i in bits(x&~y)) for x in F for y in F):return False
    maximal={x for x in F if not any(x!=y and x&y==x for y in F)}
    return maximal==B

def canonical_bipartite(E,n,p):
    orig=tuple(sorted(E))
    for L in permutations(range(p)):
        for R in permutations(range(p,n)):
            perm=L+R
            mapped=tuple(sorted((perm[u],perm[v]) for u,v in E))
            if mapped<orig:return False
    return True

def graph_census(nmax=7,rankmax=3):
    for n in range(2,nmax+1):
        for p in range(1,n//2+1):
            allE=list(product(range(p),range(p,n)))
            for m in range(n-1,min(len(allE),n-1+rankmax)+1):
                for E in combinations(allE,m):
                    if not connected(n,E,(1<<m)-1) or not canonical_bipartite(E,n,p):continue
                    yield n,E

def run(nmax=7,rankmax=3):
    totals=Counter();examples={};gc=0
    for n,E in graph_census(nmax,rankmax):
        m=len(E);r=m-n+1;full=(1<<m)-1;Ts=trees(n,E);ors=list(orientations(n,E,Ts[0]));gc+=1
        per=Counter();cached={};paircache={}
        for rings in ribbons(n,E):
            for ori,d,B in jaeger_masks(E,Ts,rings,n,ors):
                if B not in cached:cached[B]=greedoid_rank3(B)
                G,F=cached[B]
                key=(ori,B)
                if key not in paircache:
                    paircache[key]=all(compat(n,E,full^b,full^c,ori) for b,c in combinations(B,2))
                T=paircache[key];totals[n,r,T,G]+=1;per[T,G]+=1
                if T!=G and (T,G) not in examples:
                    examples[T,G]=(n,E,rings,ori,d,B,F);print('MISMATCH',T,G,examples[T,G],flush=True)
        print('GRAPH',n,m,E,'orientations',len(ors),'base families',len(cached),'classes',sorted(per.items()),flush=True)
    print('TOTAL',gc,sorted(totals.items()),flush=True);print('EXAMPLES',examples,flush=True)
    return totals

def witness():
    E=tuple((u,v) for u in range(3) for v in range(3,6) if (u,v)!=(2,5)); n=6; full=255
    T=trees(n,E); O=list(orientations(n,E,T[0]))
    assert len(T)==36 and len(O)==16
    rings=((0,1,2),(3,4,5),(6,7),(6,3,0),(4,7,1),(2,5))
    B=next(B for o,d,B in jaeger_masks(E,T,rings,n,[full]) if d==3)
    assert B==(13,25,133,148,152)
    assert all(compat(n,E,full^b,full^c,full) for b,c in combinations(B,2))
    assert not greedoid_rank3(B)[0]
    fixed=((0,1,2),(3,4,5),(6,7),(0,3,6),(1,4,7),(2,5))
    data={0:(6,(19,50,67,97,112)),7:(0,(19,25,67,74,88,145)),27:(3,(25,41,88,97,112)),36:(6,(19,22,67,69,84)),56:(4,(11,26,67,81,88,138)),63:(3,(13,25,69,84,88)),73:(3,(11,14,26,41,49,50)),109:(3,(11,13,21,22,26,42)),146:(1,(19,21,25,41,42,50)),182:(1,(13,14,19,22,25,49)),192:(6,(19,50,131,161,176)),199:(0,(19,25,81,131,138,152)),219:(3,(25,41,152,161,176)),228:(6,(19,22,131,133,148)),248:(4,(11,26,74,131,145,152)),255:(3,(13,25,133,148,152))}
    assert set(O)==set(data)
    for o,d,B in jaeger_masks(E,T,fixed,n,O):
        if d!=data[o][0]:continue
        assert B==data[o][1]
        assert all(compat(n,E,full^b,full^c,o) for b,c in combinations(B,2))
        assert not greedoid_rank3(B)[0]
    print('PASS author pin reconstruction and 16 fixed-ribbon orientation witnesses')
if __name__=='__main__':
    witness()
    run(int(sys.argv[1]) if len(sys.argv)>1 else 7)

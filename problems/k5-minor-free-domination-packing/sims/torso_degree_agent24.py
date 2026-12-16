#!/usr/bin/env python3
"""Seeded regression for rooted torso-ball and separator-slack lemmas."""
from itertools import combinations
from random import Random

R = Random(2402048)

def graph(n, edges):
    g = [set() for _ in range(n)]
    for u, v in edges:
        g[u].add(v); g[v].add(u)
    return g

def balls(g):
    n = [s | {i} for i, s in enumerate(g)]
    b = [set().union(*(n[j] for j in s)) for s in n]
    return n, b

def maxpack(X, b):
    for k in range(len(X), -1, -1):
        for p in combinations(sorted(X), k):
            if all(y not in b[x] for x, y in combinations(p, 2)):
                return set(p)
    raise AssertionError

def packing(X,b): return len(maxpack(X,b))

def validpack(P,b):
    return all(y not in b[x] for x,y in combinations(P,2))

def cover(X,n):
    if not X: return 0
    for k in range(1,len(X)+1):
        for d in combinations(range(len(n)),k):
            if X <= set().union(*(n[i] for i in d)): return k
    raise AssertionError

def exact_cover(X, options):
    # options = (restricted closed-neighborhood demand, original center)
    memo={frozenset():set()}
    def solve(Y):
        Y=frozenset(Y)
        if Y in memo:return memo[Y]
        v=min(Y,key=lambda x:sum(x in a for a,_ in options))
        ans=min((solve(Y-a)|{z} for a,z in options if v in a),key=len)
        memo[Y]=ans
        return ans
    return solve(X)

def local_reduction(g,n,b,U,S,Y,T):
    V=Y&U
    local_options=[(n[z]&V,z) for z in U]
    for x,y in combinations(sorted(V),2):
        if y not in b[x] or any({x,y}<=a for a,_ in local_options):continue
        w=min((g[x]&g[y])-U)
        local_options.append(({x,y},w))
    for x,y in combinations(sorted(V),2):
        assert (y in b[x])==any({x,y}<=a for a,_ in local_options)
    F={x for x in T if not(g[x]&S)}
    P=maxpack(T,b); Q=maxpack(F,b)
    if len(P)>len(Q):
        C=exact_cover(F,local_options)|S
        assert Y&set().union(*(b[x] for x in P)) <= set().union(*(n[z] for z in C))
        return 1,0
    P=Q; assert P
    demands=Y&set().union(*(b[x] for x in P))
    assert demands<=U and T<=demands
    C=exact_cover(T,local_options)|exact_cover(demands&S,[(n[z],z) for z in range(len(n))])
    assert demands<=set().union(*(n[z] for z in C))
    if demands==Y:
        C2=exact_cover(Y,local_options)
        assert Y<=set().union(*(n[z] for z in C2))
    return 0,1

def rooted_case():
    bags = [set(range(R.randint(1,5)))]; parents = [-1]; depths = [0]
    nv = len(bags[0]); edges=set()
    for i in range(R.randint(1,5)):
        p=R.randrange(len(bags)); s=set(R.sample(sorted(bags[p]),R.randrange(min(3,len(bags[p]))+1)))
        fresh=set(range(nv,nv+R.randint(1,4))); nv+=len(fresh)
        bags.append(s|fresh); parents.append(p); depths.append(depths[p]+1)
    for B in bags:
        edges.update(e for e in combinations(sorted(B),2) if R.random()<.48)
    g=graph(nv,edges); n,b=balls(g)
    H=[{x:g[x]&B for x in B} for B in bags]
    for j in range(1,len(bags)):
        p=parents[j]; S=bags[p]&bags[j]
        for x in S: H[p][x]|=S-{x}
    highest=[min((i for i,B in enumerate(bags) if x in B),key=lambda i:depths[i]) for x in range(nv)]
    weights=[max(1,len(H[highest[x]][x])) for x in range(nv)]
    X={x for x in range(nv) if R.random()<.63}; Y=set(X); P=set(); D=set(); virtual=0; large=equal=0
    while Y:
        x=max(Y,key=lambda x:(depths[highest[x]],-x)); i=highest[x]; U=bags[i]
        S=U&bags[parents[i]] if i else set()
        T={y for y in Y if highest[y]==i}
        if len(P)==0:
            a,e=local_reduction(g,n,b,U,S,Y,T); large+=a; equal+=e
        A=g[x]&U; local=set(A)
        for y in sorted((Y&b[x])-{x}):
            if any(y in n[z] for z in local): continue
            assert y in U and y in H[i][x]-A
            w=min((g[x]&g[y])-U)
            local.add(w); virtual+=1
        if not local: local.add(x)
        assert len(local)<=weights[x]
        assert Y&b[x] <= set().union(*(n[z] for z in local))
        D|=local; P.add(x); Y-=b[x]
    assert validpack(P,b) and X<=set().union(*(n[z] for z in D))
    assert len(D)<=sum(weights[x] for x in P)
    return len(P),virtual,large,equal

def separator_case():
    s=R.randint(1,3); k=R.randint(2,3); S=set(range(s)); sides=[]; nv=s
    for i in range(k):
        a=set(range(nv,nv+R.randint(1,3))); nv+=len(a); sides.append(a)
    es=set()
    for A in sides:
        es.update(e for e in combinations(sorted(A|S),2) if R.random()<.35)
    g=graph(nv,es); n,b=balls(g); X={x for x in range(nv) if R.random()<.7}; T=X&S
    Xi=[X&A for A in sides]; Fi=[{x for x in A if not(g[x]&S)} for A in Xi]
    q=[packing(A,b) for A in Fi]; Q=sum(q); rho=packing(X,b)
    assert rho>=Q
    if rho!=Q: return 0,0,0
    assert all(packing(A,b)==qi for A,qi in zip(Xi,q))
    active=[i for i,A in enumerate(Xi) if A]; bad=0
    for t in T:
        if any(packing(Xi[i]|{t},b)==q[i] for i in active): continue
        bad+=1
        blockers=[i for i in active if packing({x for x in Fi[i] if t not in b[x]},b)<q[i]]
        assert len(blockers)>=2
        for i in blockers:
            opts=[P for P in combinations(sorted(Xi[i]),q[i]) if validpack(P,b) and all(t not in b[x] for x in P)]
            assert opts and all(any(g[x]&S for x in P) for P in opts)
            if len(S)==2:
                u=next(iter(S-{t}))
                assert all(any(u in g[x] for x in P) for P in opts)
    # Full-graph strict/assigned distances are exact when assigned <=1 boundary target.
    # Check the arithmetic slack bound whenever all strict sides meet the local bound.
    for c,a in [(3,1),(4,1),(5,2)]:
        if not active or not X or c-a<s: continue
        if not all(cover(Xi[i],n)<=c*q[i]-a for i in active):continue
        if cover(T,n)<=a*(len(active)-1):
            assert cover(X,n)<=c*Q-a
    return 1,bad,int(len(active)>=2)

def obstruction_example():
    # Two length-four paths s-a-f-x-t, with s,f1,x1,f2,x2 marked.
    g=graph(8,[(0,2),(2,3),(3,4),(4,1),(0,5),(5,6),(6,7),(7,1)])
    n,b=balls(g); X={0,3,4,6,7}; S={0,1}
    assert packing(X,b)==2 and packing({3},b)==packing({6},b)==1
    assert 4 in g[1] and 7 in g[1] and 4 not in b[0] and 7 not in b[0]
    assert cover(X,n)==3
    # Both boundary targets unassignable, but no ratio obstruction (C8).
    n,b=balls(g); X=set(range(8)); assert packing(X,b)==2
    for t in (0,1):
        for A in ({2,3,4},{5,6,7}):
            assert packing(A,b)==1 and packing(A|{t},b)==2
            assert t in b[3 if 3 in A else 6]
    # The Fano-plane incidence graph has target degree 3, rho=1, gamma=3.
    lines=[{i,(i+1)%7,(i+3)%7} for i in range(7)]
    g=graph(14,[(p,7+i) for i,L in enumerate(lines) for p in L]); n,b=balls(g)
    assert all(len(s)==3 for s in g) and packing(set(range(7)),b)==1 and cover(set(range(7)),n)==3

if __name__=='__main__':
    obstruction_example()
    nr=15000; ns=6000
    z=[rooted_case() for _ in range(nr)]
    t=[separator_case() for _ in range(ns)]
    print('PASS rooted cases',nr,'local reductions',sum(x[0] for x in z),'external witnesses',sum(x[1] for x in z),'p>q',sum(x[2] for x in z),'p=q',sum(x[3] for x in z))
    print('PASS separator cases',ns,'Q-tight',sum(x[0] for x in t),'unassignable boundary targets',sum(x[1] for x in t),'multi-active tight',sum(x[2] for x in t))
    print('PASS virtual-signature example and sharp cubic Fano incidence')

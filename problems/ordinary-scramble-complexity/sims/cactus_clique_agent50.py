#!/usr/bin/env python3
"""Exact small-instance diagnostic of cactus-clique principal and two-anchor algorithms.
Python standard library only. Run: python3 cactus_clique_agent50.py
The proof uses polynomial bipartite vertex cover; this small diagnostic uses
independent exhaustive edge-endpoint branching for all support graphs.
"""
import itertools as it
import random
import functools
import collections


def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b


def comps(mask, adj):
    while mask:
        p=mask&-mask
        seen=p
        front=p
        while front:
            u=(front&-front).bit_length()-1
            front^=1<<u
            z=adj[u]&mask&~seen
            seen|=z
            front|=z
        yield seen
        mask^=seen


def masks(n,k):
    for S in it.combinations(range(n),k):
        yield sum(1<<i for i in S)


def exact_vc(edges):
    E=tuple(sorted(set(tuple(sorted(e)) for e in edges)))
    @functools.lru_cache(None)
    def f(E):
        if not E:
            return 0
        u,v=E[0]
        return 1+min(f(tuple(e for e in E if u not in e)), f(tuple(e for e in E if v not in e)))
    return f(E)


def make_case(rng):
    # Grow a cactus by gluing blocks at exactly one vertex.
    blocks=[]
    m=1
    while m<rng.randint(5,8):
        s=2 if m>=7 else rng.choice([2,2,3,4,5])
        if m+s-1>8:
            s=2
        u=rng.randrange(m)
        B=[u]+list(range(m,m+s-1))
        m+=s-1
        blocks.append(B)
        if len(blocks)>=3:
            break
    links=[]
    for B in blocks:
        links+=list(zip(B,B[1:]+B[:1])) if len(B)>2 else [(B[0],B[1])]
    r=rng.randint(2,5)
    h=rng.randint(r,r+1)
    sizes=[rng.choice([1,1,1,2]) for _ in range(m)]
    bags=[]
    n=0
    for s in sizes:
        bags.append(list(range(n,n+s)))
        n+=s
    # Ensure each cycle link has a cheap partner; triangle cases also included.
    weights=[]
    for B in blocks:
        w=[rng.randint(1,r-1)] if len(B)==2 else [rng.randint(1,r-1) for _ in B]
        if len(B)>2:
            w[0]=1
            w=[min(x,r-2) for x in w] if r>=3 else [1]*len(B)
        weights+=w
    if r==2 and any(len(B)>2 for B in blocks):
        r=3
        h=max(h,r)
    qadj=[0]*m
    adj=[0]*n
    supports=[]
    def add(u,v,A):
        A[u]|=1<<v
        A[v]|=1<<u
    for bag in bags:
        for u,v in it.combinations(bag,2):
            add(u,v,adj)
    for (i,j),w in zip(links,weights):
        add(i,j,qadj)
        E=[(rng.choice(bags[i]),rng.choice(bags[j])) for _ in range(w)]
        supports.append(set(E))
        for u,v in E:
            add(u,v,adj)
    return blocks,links,weights,bags,supports,qadj,adj,h,r


def specified_case(blocks, weights, sizes, h,r):
    m=len(sizes)
    links=[]
    for B in blocks:
        links+=list(zip(B,B[1:]+B[:1])) if len(B)>2 else [(B[0],B[1])]
    bags=[]
    n=0
    for s in sizes:
        bags.append(list(range(n,n+s)))
        n+=s
    qa=[0]*m
    adj=[0]*n
    def add(u,v,A):
        A[u]|=1<<v
        A[v]|=1<<u
    for bag in bags:
        for u,v in it.combinations(bag,2):
            add(u,v,adj)
    ports=[0]*m
    supports=[]
    for (i,j),w in zip(links,weights):
        add(i,j,qa)
        u=bags[i][ports[i]%len(bags[i])]
        v=bags[j][ports[j]%len(bags[j])]
        ports[i]+=1
        ports[j]+=1
        supports.append({(u,v)})
        add(u,v,adj)
    return blocks,links,weights,bags,supports,qa,adj,h,r


def analyze_case(C):
    blocks,links,weights,bags,supports,qa,adj,h,r=C
    m,n=len(bags),len(adj)
    F=(1<<m)-1
    N=(1<<n)-1
    bm=[sum(1<<u for u in B) for B in bags]
    am=[sum(bm[i] for i in bits(x)) for x in range(F+1)]
    cheap=[]
    bonds=[]
    for s in range(1,F):
        if not s&1:
            continue
        L=tuple(i for i,(u,v) in enumerate(links) if ((s>>u)^(s>>v))&1)
        if sum(weights[i] for i in L)>=r:
            continue
        cheap.append(s)
        if len(list(comps(s,qa)))==len(list(comps(F^s,qa)))==1:
            bonds.append((s,L))
    # Independent unrestricted oracle: all cheap cuts, all actual deletions.
    HH=list(masks(n,min(h-1,n)))
    HCs=[(H,list(comps(N^H,adj))) for H in HH]
    alltargets=[am[s] for s in cheap]
    def orientation_oracle():
        D=set()
        for H,cs in HCs:
            opts=[]
            for c in cs:
                pos=neg=0
                for j,s in enumerate(alltargets):
                    if not c&s:
                        neg|=1<<j
                    elif not c&(N^s):
                        pos|=1<<j
                opts.append((pos,neg))
            D.add(tuple(sorted(set(opts))))
        D=list(D)
        @functools.lru_cache(None)
        def search(p,q):
            best=None
            for opts in D:
                if any((a&~p)==(b&~q)==0 for a,b in opts):
                    continue
                allowed=[(a,b) for a,b in opts if not (a&q or b&p)]
                if not allowed:
                    return False
                if best is None or len(allowed)<len(best):
                    best=allowed
                if len(best)==1:
                    break
            if best is None:
                return True
            return any(search(p|a,q|b) for a,b in best)
        return search(0,0)
    truth=orientation_oracle()

    # Direct per-principal orientation threshold versus independent branch-run DP.
    principal=[]
    for v in range(m):
        forbidden=[(F^s if s>>v&1 else s) for s,L in bonds]
        allowed=[am[F^s] for s in forbidden]
        direct=all(any(all(c&t for t in allowed) for c in cs) for H,cs in HCs)
        cost=len(bags[v])
        for B in blocks:
            if v not in B or len(B)==2:
                continue
            k=B.index(v)
            path=B[k+1:]+B[:k]
            ell=len(path)
            internal=[next(i for i,(a,b) in enumerate(links) if {a,b}=={u,w}) for u,w in zip(path,path[1:])]
            def ok(a,b):
                I=sum(1<<u for u in path[a:b+1])
                return any(not I&~s for s in forbidden)
            d={}
            for b in range(ell-1):
                for a in range(b+1):
                    w=exact_vc(set().union(*(supports[i] for i in internal[a:b+1])))
                    p=[0] if ok(0,a) else []
                    p += [z for (c,e),z in d.items() if e<=a-2 and ok(e+1,a)]
                    if p:
                        d[a,b]=min(p)+w
            values=[0] if ok(0,ell-1) else []
            values += [z for (a,b),z in d.items() if ok(b+1,ell-1)]
            assert values
            cost+=min(values)
        assert direct==(cost>=h),(C,v,direct,cost)
        principal.append(direct)

    targets=[F]+[t for s,L in bonds for t in (s,F^s)]
    # Separating bonds for deletions need not be cheap.
    bonds_all=[]
    for s in range(1,F):
        if not s&1:
            continue
        if len(list(comps(s,qa)))==len(list(comps(F^s,qa)))==1:
            L=tuple(i for i,(u,v) in enumerate(links) if ((s>>u)^(s>>v))&1)
            bonds_all.append((s,L))
    @functools.lru_cache(None)
    def choices(p,z):
        if z>>p&1:
            return [(bm[p],())]
        return [(0,L) for s,L in bonds_all if ((s>>p&1) and not s&z) or (not (s>>p&1) and not (F^s)&z)]
    @functools.lru_cache(None)
    def mu(p,z,q,y):
        v=[]
        for D1,L1 in choices(p,z):
            for D2,L2 in choices(q,y):
                D=D1|D2
                E=set().union(*(supports[i] for i in set(L1+L2))) if L1 or L2 else set()
                E=[(u,v) for u,v in E if not (D>>u&1 or D>>v&1)]
                v.append(D.bit_count()+exact_vc(E))
        assert v
        return min(v)

    # 2-CNF feasibility, independently sampled actual deletion checks for blockers.
    num=len(bonds)
    pair_yes=False
    tested=0
    for p in range(m):
        for q in range(p,m):
            clauses=[]
            for j,z in enumerate(targets):
                for k,y in enumerate(targets):
                    b=mu(p,z,q,y)<h
                    if (p+3*q+5*j+7*k)%37==0:
                        brute=any(not any(c&bm[p] and c&am[z] for c in cs) and not any(c&bm[q] and c&am[y] for c in cs) for H,cs in HCs)
                        assert b==brute,(p,z,q,y,b,brute,C)
                        tested+=1
                    if b:
                        # target index 0 is true, otherwise literal index j-1.
                        if j==k==0:
                            clauses.append((-1,-1))
                        elif j==0:
                            clauses.append(((k-1)^1,(k-1)^1))
                        elif k==0:
                            clauses.append(((j-1)^1,(j-1)^1))
                        else:
                            clauses.append(((j-1)^1,(k-1)^1))
            if (-1,-1) in clauses:
                continue
            reach=[1<<i for i in range(2*num)]
            for a,b in clauses:
                reach[a^1]|=1<<b
                reach[b^1]|=1<<a
            for k in range(2*num):
                for i in range(2*num):
                    if reach[i]>>k&1:
                        reach[i]|=reach[k]
            if not any((reach[i]>>(i^1)&1) and (reach[i^1]>>i&1) for i in range(0,2*num,2)):
                pair_yes=True
    assert truth==(any(principal) or pair_yes),(C,truth,principal,pair_yes)
    return truth,len(cheap),len(bonds),tested,any(principal),pair_yes


def main():
    rng=random.Random(50154)
    for _ in range(3):
        analyze_case(make_case(rng))
    stats=collections.Counter()
    for _ in range(100):
        C=make_case(rng)
        a=analyze_case(C)
        stats.update({"cases":1,"YES":int(a[0]),"cheap":a[1],"bonds":a[2],
                      "blocker_comparisons":a[3],"principalYES":int(a[4]),
                      "pairYES":int(a[5]),"triangle_cases":int(any(len(B)==3 for B in C[0])),
                      "multiblock":int(len(C[0])>1)})
    print(dict(stats))
    controls=[
        specified_case([[0,1,2,3,4]],[1]*5,[2]*5,3,3),
        specified_case([[0,1,2]],[1]*3,[2]*3,3,3),
        specified_case([[0,1,2,3],[0,4,5,6],[0,7,8,9]],[2,1,1,2]*3,[1]*10,4,4),
        specified_case([[0,1,2],[0,3,4],[0,5,6]],[2,1,2]*3,[1]*7,4,4),
        specified_case([[0,1,2,3,4],[2,5],[5,6]],[1]*7,[2]*5+[1,1],3,3),
    ]
    for C,expected in zip(controls,[(False,True),(False,True),(True,False),(True,False),(False,True)]):
        a=analyze_case(C)
        assert a[0] and a[4:]==expected
        print("control",C[0],a)
    print("PASS")


if __name__=="__main__":
    main()

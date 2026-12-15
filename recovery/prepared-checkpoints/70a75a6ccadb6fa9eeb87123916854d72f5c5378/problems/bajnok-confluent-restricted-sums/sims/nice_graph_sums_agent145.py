#!/usr/bin/env python3
"""Independent finite regression for dominance-ideal graph sums and spacing.
The universal arguments are in nice-graph-sums-agent145.md; finite tests
are not used as substitutes for these arguments.
"""
from itertools import combinations, permutations
from math import gcd
from random import Random

def compositions(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for rem in compositions(n-i,k-1):
                yield (i,)+rem

def path_feasible(c,h):
    m,s=divmod(sum(c),h)
    return max(c)<=m+1 and sum(x==m+1 for x in c)<=s

def cycle_feasible(c,h):
    return max(c)<=max(1,sum(c)//h)

def path_arrangement(c,h):
    c=list(c); n=sum(c); word=[]
    while len(word)<n:
        want=min(h,n-len(word))
        order=sorted([i for i,x in enumerate(c) if x],key=lambda i:(-c[i],i))
        assert len(order)>=want
        for i in order[:want]:
            word.append(i);c[i]-=1
    return word

def cycle_arrangement(c,h):
    r=max(1,sum(c)//h); bins=[[] for _ in range(r)]; pos=0
    for i in sorted(range(len(c)),key=lambda i:(c[i]!=r,i)):
        for _ in range(c[i]):
            bins[pos%r].append(i);pos+=1
    return [i for b in bins for i in b]

def separated(word,h,cyclic):
    seen={}
    for i,x in enumerate(word):
        if x in seen and i-seen[x][-1]<h: return False
        seen.setdefault(x,[]).append(i)
    return not cyclic or all(len(p)<2 or len(word)-p[-1]+p[0]>=h for p in seen.values())

def test_spacing():
    checks=[0,0]
    for k in range(1,7):
        for n in range(1,13):
            for c in compositions(n,k):
                for h in range(1,n+2):
                    for mode,feasible,arrange in [(0,path_feasible,path_arrangement),
                                                   (1,cycle_feasible,cycle_arrangement)]:
                        if feasible(c,h):
                            w=arrange(c,h)
                            assert tuple(w.count(i) for i in range(k))==c
                            assert separated(w,h,mode)
                            checks[mode]+=1
    assert checks==[58833,50046]
    print("PASS constructive spacing:",checks)

def adjacency(n,edges):
    adj=[0]*n
    for i,j in edges: adj[i]|=1<<j;adj[j]|=1<<i
    return adj

def claw_free(n,adj):
    for i in range(n):
        nei=[j for j in range(n) if adj[i]>>j&1]
        if any(not((adj[a]>>b&1)or(adj[a]>>c&1)or(adj[b]>>c&1))
               for a,b,c in combinations(nei,3)): return False
    return True

def types(n,adj):
    out=set()
    def rec(i,masks):
        if i==n:
            out.add(tuple(sorted((m.bit_count() for m in masks),reverse=True)));return
        for j,m in enumerate(masks):
            if not (adj[i]&m):
                masks[j]|=1<<i;rec(i+1,masks);masks[j]=m
        rec(i+1,masks+[1<<i])
    rec(0,[])
    return out

def parts(n,lim=None):
    if n==0: yield ()
    else:
        for i in range(min(n,n if lim is None else lim),0,-1):
            for p in parts(n-i,i): yield (i,)+p

def dominates(l,m):
    a=b=0
    for i in range(max(len(l),len(m))):
        a+=l[i] if i<len(l) else 0
        b+=m[i] if i<len(m) else 0
        if a<b:return False
    return True

def conjugate(l):
    return tuple(sum(x>=j for x in l) for j in range(1,l[0]+1))

def max_types(ts):
    return [l for l in ts if not any(t!=l and dominates(t,l) for t in ts)]

def profile_sums(l,A,P):
    vals=set()
    for c in permutations(A,len(l)):
        s=sum(x*y for x,y in zip(l,c))
        vals.add(s%P if P else s)
    return vals

def block_sums(l,A,P):
    cur={0}
    for j in conjugate(l):
        S={sum(c)%P if P else sum(c) for c in combinations(A,j)}
        cur={(a+b)%P if P else a+b for a in cur for b in S}
    return cur

def sharp_bound(ts,k):
    return max((sum(j*(k-j) for j in conjugate(l))+1 for l in ts if len(l)<=k),default=0)

def test_graph(n,E):
    adj=adjacency(n,E);ts=types(n,adj);pp=list(parts(n))
    nice=all(m in ts for l in ts for m in pp if dominates(l,m))
    if claw_free(n,adj): assert nice
    if not nice:
        # Distinct multiplicity vectors have distinct sums in base n+1.
        A=tuple((n+1)**i for i in range(n))
        l=next(l for l in ts if any(m not in ts and dominates(l,m) for m in pp))
        m=next(m for m in pp if m not in ts and dominates(l,m))
        witness=sum(x*y for x,y in zip(m,A))
        assert witness in block_sums(l,A,None)
        assert not any(witness in profile_sums(t,A,None) for t in ts)
        return 0
    for A,P in [((0,1,2),None),((0,2,7,9),None),((0,1,3,7),11),
                ((0,1,2,3,4),11),((0,1,3,4),9)]:
        k=len(A); feas={l for l in ts if len(l)<=k}
        left=set().union(*(profile_sums(l,A,P) for l in feas))
        right=set().union(*(block_sums(l,A,P) for l in max_types(feas)))
        assert left==right
        B=sharp_bound(ts,k)
        p=3 if P==9 else P
        assert len(left)>=(B if p is None else min(p,B))
        if A==tuple(range(k)):
            assert len(left)==min(P or B,B)
    return 5

def test_graphs():
    count=bad=tests=0
    for n in range(1,6):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            c=test_graph(n,[e for j,e in enumerate(edges) if mask>>j&1])
            count+=bool(c);bad+=not c;tests+=c
    assert (count,bad,tests)==(1080,19,5400)
    print("PASS all graphs through five vertices:",count,bad,tests)
    # Random line graphs and unit interval graphs: both claw-free.
    rng=Random(145)
    count=0
    for _ in range(150):
        E=[e for e in combinations(range(6),2) if rng.random()<.30][:8]
        if E:
            L=[(i,j) for i,j in combinations(range(len(E)),2) if set(E[i])&set(E[j])]
            assert test_graph(len(E),L)==5
            count+=1
        n=8; x=sorted(rng.randrange(20) for _ in range(n))
        E=[(i,j) for i,j in combinations(range(n),2) if x[j]-x[i]<=4]
        assert test_graph(n,E)==5;count+=1
    print("PASS random claw-free graphs:",count,5*count)
    # The hereditary inequality really fails on a claw.
    ts=types(4,adjacency(4,[(0,1),(0,2),(0,3)]))
    assert sharp_bound(ts,2)==3
    assert set().union(*(profile_sums(l,(0,1),None) for l in ts if len(l)<=2))=={1,3}

if __name__=="__main__":
    test_spacing();test_graphs()

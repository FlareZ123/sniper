#!/usr/bin/env python3
"""Exact tadpole DDD sets, and independent native-path/subset verification."""
from argparse import ArgumentParser

def rad(m,x):
    x%=m
    return min(x,m-x)

def cyclic_parts(m):
    yield frozenset()
    for a in range(m): yield frozenset([a])
    if m%2==0:
        for a in range(0,m,2):
            for b in range(1,m,2): yield frozenset([a,b])
    for g in range(3,m,2):
        if m%g==0 and m//g>=3:
            for a in range(g): yield frozenset(range(a,m,g))

def tail_parts(n):
    yield frozenset()
    for a in range(n+1):
        yield frozenset([a])
        for q in range(1,n-a+1,2):
            for b in range(a+q,n+1,q): yield frozenset(range(a,b+1,q))

def forbidden(m,A):
    F=set()
    for a in A-{0}:
        if 0 not in A: F.add(m-rad(m,a))
        for b in range(1,m):
            if b not in A:
                t=rad(m,b)-rad(m,b-a)
                if t>0: F.add(t)
    return F

def arithmetic_sets(m,n):
    assert m>=3 and n>=1
    tails=list(tail_parts(n))
    full_tail=set(range(1,n+1))
    for A in cyclic_parts(m):
        ds=[m-rad(m,a) for a in A if a]
        reflected=len(ds)!=len(set(ds))
        F=forbidden(m,A)
        for Q in tails:
            if (0 in A)!=(0 in Q): continue
            T=Q-{0}
            if not (A or T) or T&F: continue
            if reflected and T!=full_tail: continue
            if any(t>d and (t-d)%2==0 and (t-d)//2 not in T
                   for t in T for d in ds): continue
            yield sum(1<<a for a in A)|sum(1<<(m+t-1) for t in T)

def maximal(sets):
    out=[]
    for S in sorted(set(sets),key=int.bit_count,reverse=True):
        if not any(S&U==S for U in out): out.append(S)
    return out

def solve(m,n):
    M=maximal(arithmetic_sets(m,n))
    return min(map(int.bit_count,M)),max(map(int.bit_count,M)),M

def native_distances(m,n):
    N=m+n
    adj=[[] for _ in range(N)]
    for u,v in [(i,(i+1)%m) for i in range(m)]+[(0,m)]+[(i,i+1) for i in range(m,N-1)]:
        adj[u].append(v); adj[v].append(u)
    D=[[0]*N for _ in range(N)]
    def dfs(s,v,used,length):
        D[s][v]=max(D[s][v],length)
        for u in adj[v]:
            if not used>>u&1: dfs(s,u,used|1<<u,length+1)
    for s in range(N): dfs(s,s,1<<s,0)
    return D

def native_sets(m,n):
    N=m+n; D=native_distances(m,n); groups=[]
    for w in range(N):
        vals={}
        for u in range(N):
            if u!=w: vals[D[w][u]]=vals.get(D[w][u],0)|1<<u
        groups.append([x for x in vals.values() if x.bit_count()>1])
    for S in range(1,(1<<N)-1):
        if all(not any((S&c).bit_count()>1 for c in groups[w])
               for w in range(N) if not S>>w&1):
            yield S

def smallest_odd_prime(m):
    for d in range(3,m+1,2):
        if m%d==0: return d
    return None

def upper_formula(m,n):
    if (m,n)==(4,1): return 3
    p=smallest_odd_prime(m)
    return max(n+1,2 if m%2==0 else 1,m//p if p else 1)

def singleton_formula(m,n):
    if m%2==0: return False
    p=smallest_odd_prime(m)
    if p==m: return n<m//2
    k=m
    while k%p==0: k//=p
    return k==1 and n<=(m-m//p)//2

def verify(limit):
    graphs=subsets=accepted=0
    for m in range(3,limit):
        for n in range(1,limit-m+1):
            a=set(arithmetic_sets(m,n)); b=set(native_sets(m,n))
            assert a==b,(m,n,a-b,b-a)
            lo,hi,_=solve(m,n)
            assert hi==upper_formula(m,n),(m,n,hi)
            assert (lo==1)==singleton_formula(m,n),(m,n,lo)
            if m%2 and smallest_odd_prime(m)==m:
                assert lo==(1 if n<m//2 else 2),(m,n,lo)
            graphs+=1; subsets+=(1<<(m+n))-2; accepted+=len(a)
    print(f"PASS: {graphs} graphs, {subsets} proper nonempty subsets, {accepted} DDD sets; complete family equality, extrema and singleton formulas")

if __name__=="__main__":
    p=ArgumentParser()
    p.add_argument("m",type=int,nargs="?"); p.add_argument("n",type=int,nargs="?")
    p.add_argument("--verify",type=int,metavar="MAX_ORDER")
    args=p.parse_args()
    if args.verify: verify(args.verify)
    else:
        lo,hi,sets=solve(args.m,args.n)
        print("dd_D =",lo,"DD_D =",hi,"maximal_sets =",len(sets))

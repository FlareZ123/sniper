from itertools import combinations
from functools import lru_cache

def data(n, edges):
    a=[0]*n
    for u,v in edges: a[u]|=1<<v; a[v]|=1<<u
    return a

def solve(a, enumerate_all=False):
    @lru_cache(None)
    def opt(s):
        if not s:return 0
        v=max((i for i in range(len(a)) if (s>>i)&1),key=lambda i:(a[i]&s).bit_count())
        s^=1<<v
        return max(opt(s),1+opt(s&~a[v]))
    full=(1<<len(a))-1
    r=opt(full)
    if not enumerate_all:return r
    def rec(s,k):
        if k==0:yield 0;return
        if not s:return
        v=(s&-s).bit_length()-1;s^=1<<v
        if opt(s)==k:yield from rec(s,k)
        t=s&~a[v]
        if 1+opt(t)==k:
            for z in rec(t,k-1):yield z|(1<<v)
    return r,list(rec(full,r))

def check(n,E,expected,disjoint=None):
    a=data(n,E);r,sets=solve(a,True);assert r==expected
    assert all(a)
    for i,j in E:
        a[i]^=1<<j;a[j]^=1<<i
        assert solve(a)==r+1,(i,j)
        a[i]^=1<<j;a[j]^=1<<i
    pairs=[(u,v) for u,v in combinations(sets,2) if not(u&v)]
    if disjoint is not None:assert bool(pairs)==disjoint
    overlap=min((u&v).bit_count() for u,v in combinations(sets,2))
    print(n,len(E),r,len(sets),len(pairs),overlap,flush=True)
    return pairs

def columns(k):
    n=k;v={}
    for j in range(k):
        for i in range(k):
            if i!=j:v[i,j]=n;n+=1
    E=[(i,x) for (i,j),x in v.items()]
    for j in range(k):E+=list(combinations([x for (i,t),x in v.items() if t==j],2))
    return n,E

def split_line(H,F):
    V={};E=set();cliques={};z={}
    for i,j in H:
        if (i,j) in F:
            a=len(V);V[a]=1;V[a+1]=1;V[a+2]=1
            E.update([(a,a+1),(a+1,a+2)]);u,v=a,a+2
        else:
            u=v=len(V);V[u]=1;z[i,j]=u
        cliques.setdefault(i,[]).append(u);cliques.setdefault(j,[]).append(v)
    for c in cliques.values():E.update(tuple(sorted(x)) for x in combinations(c,2))
    return len(V),sorted(E),z

if __name__=='__main__':
    n,E=columns(5);check(n,E,8,False)
    H=list(combinations(range(5),2));F=set(combinations(range(4),2))-{(2,3)}
    n,E,_=split_line(H,F);check(n,E,7,False)
    H=[(i,j) for i,j in combinations(range(7),2) if i<3 or (i,j) in [(3,4),(5,6)]]
    F={(0,1),(0,2),(1,2)}
    n,E,_=split_line(H,F);check(n,E,6,False)
    n,E,z=split_line(H,F-{(1,2)});pairs=check(n,E,5,True)
    assert all(not ((u|v)>>z[1,2]&1) for u,v in pairs)
    print('PASS all 4 graphs and every edge deletion')

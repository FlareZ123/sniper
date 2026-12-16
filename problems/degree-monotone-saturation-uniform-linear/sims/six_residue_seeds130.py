"""Explicit all-residue six-path upper seeds and exact subset-state replay.
Python 3, standard library only. No optimality claim except separate analytic proof.
"""
from itertools import combinations

S = {
0:(12,15,[(0,1),(0,2),(0,6),(1,2),(1,8),(2,10),(3,4),(3,5),(3,7),(4,5),(4,9),(5,11),(6,7),(8,9),(10,11)]),
1:(13,23,[(0,1),(0,2),(0,8),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,7),(2,9),(3,7),(3,8),(4,5),(4,6),(4,11),(5,6),(5,9),(5,12),(6,10),(7,12),(9,10),(11,12)]),
2:(14,23,[(0,1),(0,11),(0,12),(1,5),(1,6),(1,7),(2,3),(2,4),(2,8),(2,12),(3,10),(3,12),(3,13),(4,6),(4,9),(5,7),(5,8),(5,9),(7,8),(7,10),(7,13),(10,11),(12,13)]),
3:(15,23,[(0,1),(0,2),(0,10),(1,2),(1,8),(2,12),(2,14),(3,4),(3,5),(3,9),(4,5),(4,8),(4,13),(5,11),(6,7),(6,10),(6,12),(6,13),(7,9),(7,14),(8,10),(11,12),(13,14)]),
4:(4,6,list(combinations(range(4),2))),
5:(5,10,list(combinations(range(5),2))),
6:(6,14,[(0,1),(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(3,5),(4,5)]),
7:(7,13,[(0,1),(0,2),(0,3),(0,5),(1,2),(1,4),(1,6),(2,3),(2,4),(2,5),(2,6),(3,4),(5,6)]),
8:(8,13,[(0,1),(0,2),(0,6),(0,7),(1,2),(1,4),(2,5),(3,4),(3,5),(3,6),(3,7),(4,5),(6,7)]),
9:(9,15,[(0,1),(0,2),(0,4),(0,7),(1,2),(1,6),(1,8),(2,7),(3,4),(3,5),(3,6),(3,8),(4,5),(5,6),(7,8)]),
10:(10,15,[(0,1),(0,2),(0,4),(0,6),(1,7),(1,9),(2,3),(2,6),(2,8),(3,5),(3,7),(4,5),(4,6),(6,8),(8,9)]),
11:(11,19,[(0,1),(0,2),(0,7),(0,9),(1,2),(1,9),(1,10),(2,10),(3,4),(3,5),(3,6),(3,7),(4,5),(4,6),(4,8),(5,6),(7,8),(8,9),(9,10)])
}

def make(n,es):
    a=[0]*n
    for u,v in es:
        assert 0<=u<v<n and not a[u]>>v&1
        a[u]|=1<<v;a[v]|=1<<u
    return tuple(a)

def add(a,u,v):
    a=list(a);a[u]|=1<<v;a[v]|=1<<u;return tuple(a)

def has_path(a,k=6):
    d=[x.bit_count() for x in a];n=len(a)
    allow=[sum(1<<j for j in range(n) if a[i]>>j&1 and d[j]>=d[i]) for i in range(n)]
    states={(1<<i,i) for i in range(n)}
    for _ in range(k-1):
        nxt=set()
        for s,v in states:
            z=allow[v]&~s
            while z:
                b=z&-z;z-=b;nxt.add((s|b,b.bit_length()-1))
        states=nxt
        if not states:return False
    return True

def check(seed):
    n,e,es=seed
    assert len(es)==e
    a=make(n,es);assert not has_path(a)
    count=0
    for u,v in combinations(range(n),2):
        if not a[u]>>v&1:
            count+=1
            assert has_path(add(a,u,v)),(n,e,u,v)
    return count

def union(s,t):
    n,e,es=s;m,f,fs=t
    return n+m,e+f,es+[(u+n,v+n) for u,v in fs]

if __name__=="__main__":
    total=0
    for r,s in S.items():
        n,e,_=s;assert n%12==r
        total+=check(s)+check(union(s,S[0]))
        print(r,n,e,4*e-5*n,"seed and base union PASS")
    s=union(S[8],S[10]);assert s[0]==18 and s[1]==28
    total+=check(s)+check(union(s,S[0]))
    print("improved residue six:",s[:2],4*s[1]-5*s[0],"PASS")
    print("nonedge checks:",total)

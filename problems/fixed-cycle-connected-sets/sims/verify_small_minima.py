"""Exact small-block and block-budget diagnostic; Python standard library only."""
from itertools import combinations
from functools import lru_cache

def counts(n,edges):
    adj=[0]*n
    for u,v in edges:
        adj[u]|=1<<v
        adj[v]|=1<<u
    def connected(s):
        if not s:return False
        seen=s&-s;todo=seen
        while todo:
            b=todo&-todo;todo^=b
            q=adj[b.bit_length()-1]&s&~seen
            todo|=q;seen|=q
        return seen==s
    def dfs(s,v,seen):
        z=int(seen.bit_count()>=3 and bool(adj[v]>>s&1))
        todo=adj[v]&~seen&~((1<<(s+1))-1)
        while todo:
            b=todo&-todo;todo^=b
            z+=dfs(s,b.bit_length()-1,seen|b)
        return z
    full=(1<<n)-1
    d=sum(dfs(i,i,1<<i) for i in range(n))//2
    roots=[0]*n
    N=0
    for s in range(1,1<<n):
        if connected(s):
            N+=1
            for i in range(n): roots[i]+=s>>i&1
    return d,N,tuple(sorted(roots)),all(connected(full^(1<<i)) for i in range(n)) and connected(full)

def small_blocks():
    expected={7:{(6,27,(13,13,13,16,16)),(6,26,(12,12,14,14,16)),(7,27,(13,14,14,15,15))},
              8:{(12,28,(13,14,14,16,16)),(13,29,(15,15,15,15,16))}}
    E=list(combinations(range(5),2))
    got={7:set(),8:set()}
    for mask in range(1<<len(E)):
        m=mask.bit_count()
        if m not in got:continue
        d,N,roots,block=counts(5,[e for i,e in enumerate(E) if mask>>i&1])
        if block:got[m].add((d,N,roots))
    assert got==expected,(got,expected)
    print("All 1024 five-vertex masks checked for ranks 3,4:",got)

b={1:1,3:3,6:7,7:4,10:10}
p={1:3,3:6,6:11,7:7,10:15}
@lru_cache(None)
def parts(d,lo=1):
    if not d:return ((),)
    return tuple((q,)+t for q in b if lo<=q<=d for t in parts(d-q,q))
def bound(q):
    return sum(b[x]+p[x] for x in q)-max([p[x] for x in q]+[0])
def partitions():
    expected=[
        (1,{((),(1,))}),
        (2,{((1,),(1,))}),
        (3,{((),(3,))}),
        (4,{((1,),(3,))}),
        (8,{((1,1),(3,)),((1,),(1,3))}),
        (6,{((3,),(3,))}),
        (4,{((),(7,))}),
        (5,{((1,),(7,))}),
        (9,{((1,1),(7,)),((1,),(1,7))}),
        (7,{((3,),(7,))})]
    for d,ex in enumerate(expected,1):
        cand=[]
        for q in parts(d):
            for mask in range(1<<len(q)):
                a=tuple(q[i] for i in range(len(q)) if mask>>i&1)
                c=tuple(q[i] for i in range(len(q)) if not mask>>i&1)
                if a<=c:cand.append((bound(a)+bound(c),a,c))
        val=min(x[0] for x in cand)
        pairs={(a,c) for z,a,c in cand if z==val}
        assert (val,pairs)==ex,(d,val,pairs)
        print(d,val,sorted(pairs))

def intercepts():
    cores={"I":(1,1,1),"T":(3,7,4),"D":(4,14,7),"B":(5,22,10),"K":(4,15,8)}
    cases=[("I","T"),("T","T"),("I","D"),("T","D"),("B","D"),("D","D"),("I","K"),("T","K"),("B","K"),("D","K")]
    expected=[(1,-2),(2,-3),(3,-8),(4,-7),(8,-11),(6,-7),(4,-11),(5,-9),(9,-9),(7,-7)]
    for d,(x,y) in enumerate(cases,1):
        m,N,a=cores[x];M,C,b=cores[y]
        s=a+b-m-M
        t=N+C+a*b-(m+M)*(m+M+1)//2-s*(m+M)
        assert (s,t)==expected[d-1]
        B=2*d+(3*d-1)*(2+2*s)
        print(d,x+y,s,t,(s+1)*B)
if __name__=="__main__":
    small_blocks()
    partitions()
    intercepts()

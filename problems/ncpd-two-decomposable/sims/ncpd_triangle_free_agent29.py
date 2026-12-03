#!/usr/bin/env python3
"""Exact abstract star-profile replay; no real-downset counterexample claimed."""
from itertools import combinations

def system(n,edges):
    edges=list(edges);m=len(edges);P={(1<<i,0) for i in range(n)}
    for i in range(n):
        inc=[(j,v if u==i else u) for j,(u,v) in enumerate(edges) if i in (u,v)]
        for b in range(1<<len(inc)):
            v=1<<i;e=0
            for k,(j,w) in enumerate(inc):
                if b>>k&1:v|=1<<w;e|=1<<j
            P.add((v,e))
    P=sorted(P);V=[sum(1<<k for k,(v,e) in enumerate(P) if v>>i&1) for i in range(n)]
    E={tuple(sorted(edge)):sum(1<<k for k,(v,e) in enumerate(P) if e>>j&1) for j,edge in enumerate(edges)}
    return P,V,E,(1<<len(P))-1

def add(a,b):
    assert not a&b
    return a|b

def sub(a,b):
    assert a&b==b
    return a^b

def hubs(n,edges):
    P,V,E,target=system(n,edges);p=V[0]
    for w in range(2,n):
        p=add(sub(p,E.get((0,w),0)),sub(V[w],E.get((1,w),0)))
    assert add(p,V[1])==target
    return len(P)

def closure(n,edges):
    P,V,E,target=system(n,edges);vals={0,*V,*E.values()};q=sorted(vals)
    for i,x in enumerate(q):
        for y in q[:i+1]:
            if not x&y:z=x|y
            elif x&y==y:z=x^y
            elif x&y==x:z=x^y
            else:continue
            if z not in vals:vals.add(z);q.append(z)
    return len(P),len(vals),target in vals

def k33():
    edges=[(i,j) for i in range(3) for j in range(3,6)];P,V,E,target=system(6,edges)
    # Match i with 3+i; orient the remaining 6-cycle by its cyclic order.
    cycle=[0,4,2,3,1,5];assigned={cycle[(i+1)%6]:E[tuple(sorted((cycle[i],cycle[(i+1)%6])))] for i in range(6)}
    result=0
    for u in range(3):
        v=u+3
        G=add(sub(V[u],E[u,v]),V[v])
        G=sub(G,add(assigned[u],assigned[v]));result=add(result,G)
    assert result==target
    return len(P)

def check():
    cases=profiles=0
    for n in range(2,7):
        e=[(i,j) for i in (0,1) for j in range(2,n)]
        for m in range(1<<len(e)):
            profiles+=hubs(n,[x for i,x in enumerate(e) if m>>i&1]);cases+=1
    print('K2,n subgraphs',cases,'aggregate profiles',profiles,'PASS')
    print('K3,3 matching-deletion replay profiles',k33(),'PASS')
    for a,b,expected in [(2,5,True),(3,3,True),(3,4,False)]:
        P,R,got=closure(a+b,[(i,a+j) for i in range(a) for j in range(b)])
        assert got==expected
        print('K',a,b,'profiles',P,'closure states',R,'full',got)
    print('PASS')
if __name__=='__main__':check()

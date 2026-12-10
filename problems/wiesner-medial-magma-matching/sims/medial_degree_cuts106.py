#!/usr/bin/env python3
"""Exact degree-sequence test for AA (loops), AB/BA, empty BB."""
from itertools import product

def first_violation(H, q):
    H, q = sorted(H, reverse=True), sorted(q, reverse=True)
    a, m = len(H), len(q)
    if any(x < 0 for x in H+q):
        raise ValueError('negative degree')
    PH, Pq = [0], [0]
    for x in H:
        PH.append(PH[-1]+x)
    for x in q:
        Pq.append(Pq[-1]+x)
    RH = [sum(min(t,x) for x in H) for t in range(a+m+1)]
    Rq = [sum(min(t,x) for x in q) for t in range(a+1)]
    for k in range(a+1):
        for l in range(m+1):
            lhs, rhs = PH[k]+Pq[l], RH[k+l]+Rq[k]
            if lhs > rhs:
                return k,l,lhs,rhs
    return None

def union_violation(H,g):
    m=len(g)
    for mask in range(1,1<<(m-1)):
        U=[z for z in range(m) if mask>>z&1]
        v=first_violation([sum(r[z] for z in U) for r in H],
                          [sum(r[z] for z in U) for r in g])
        if v:
            return U,v
    return None

def realizable(a,m):
    edges=[(i,j) for i in range(a) for j in range(i,a+m)]
    degrees=set()
    for bits in product((0,1), repeat=len(edges)):
        d=[0]*(a+m)
        for (i,j),b in zip(edges,bits):
            if b:
                d[i]+=1
                if i!=j:
                    d[j]+=1
        degrees.add(tuple(d))
    return degrees

def regression(a,m):
    feasible=realizable(a,m)
    count=0
    for H in product(range(a+m+1),repeat=a):
        for q in product(range(a+1),repeat=m):
            result=first_violation(H,q) is None
            assert result==(H+q in feasible),(H,q,result)
            count+=1
    print(f'a={a} m={m}: {count} vectors, {len(feasible)} realizable, all agree')

def demo():
    g=[[8,2,2,0,0,0,0],[0,8,0,2,0,2,0],[0,0,8,2,0,0,2],
       [2,0,0,8,2,0,0],[0,2,0,0,8,0,2],[0,0,2,0,2,8,0],[2,0,0,0,0,2,8]]
    H=[[1,0,1,15,0,1,1],[2,0,0,2,5,5,5],[3,5,6,0,4,1,0],
       [0,3,1,7,7,1,0],[0,6,3,1,0,6,3],[3,2,2,6,0,0,6],
       [1,1,0,3,0,13,1],[0,1,0,1,1,1,15],[0,1,15,0,1,1,1],
       [1,0,3,0,14,1,0],[1,12,0,0,2,0,4],[1,0,6,6,1,5,0]]
    ov=lambda x,y:sum(map(min,x,y))
    assert all(sum(h)==19 and h[0]<=3 for h in H)
    assert all(ov(h,[r[0]+7]+r[1:])<=9 for h in H for r in g)
    assert all(ov(h,k)<=9 for i,h in enumerate(H) for k in H[:i])
    assert sum(ov(h,k) for i,h in enumerate(H) for k in H[:i])==400
    for mask in range(1,127):
        u=[z for z in range(7) if mask>>z&1]
        h=[sum(r[z] for z in u) for r in H]
        q=sorted([sum(r[z] for z in u) for r in g],reverse=True)
        assert all(sum(q[:k])<=sum(min(k,x) for x in h) for k in range(1,8))
    print('Fano candidate: all mixed rectangles pass; union cut violation:',union_violation(H,g))
    assert union_violation(H,g)==([1],(1,0,12,11))

if __name__=='__main__':
    for a,m in [(0,2),(1,2),(2,2),(3,2),(3,3)]:
        regression(a,m)
    demo()

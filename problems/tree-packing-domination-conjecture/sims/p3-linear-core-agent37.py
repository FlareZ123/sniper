#!/usr/bin/env python3
"""Exact finite phase/grammar certificate for p=3, d=3,4.
No bounded-order tree search is used."""
from functools import lru_cache

TAB = {
    (0,0,1,2):0,(0,0,2,1):0,(0,1,1,1):-1,(0,1,2,0):-1,
    (0,2,1,0):-1,(1,0,0,2):1,(1,0,1,1):0,(1,1,0,1):0,
    (1,1,1,0):0,(1,2,0,0):0,(2,0,0,1):1,(2,1,0,0):1,
}

def phi(m):
    d=len(m)-1
    if d==3: return TAB[m]
    return m[0]-1+max(sum(m[d-h+1:])-h for h in range(d))

def tr(m):
    d=len(m)-1
    if d==3:
        R,h1,h2,h3=m
        a=(h3,R,h1,h2); b=(0,R,h1+h3,h2)
    else:
        C=[sum(m[d-h+1:]) for h in range(d)]
        if m[2]==d-1:
            t=sum(m[3:])
        else:
            t=max(0,max(C[h]-h+1 for h in range(1,d)))
            if m[0]==d-1 and m[d-1]==1: t=1
        a=[t,m[0],m[1],m[2]]+[0]*(d-3)
        b=[0,m[0],m[1]+t,m[2]]+[0]*(d-3)
        rem=t
        for r in range(d,2,-1):
            s=min(rem,m[r]);rem-=s
            if r<d: a[r+1]=b[r+1]=m[r]-s
        assert rem==0
        a,b=tuple(a),tuple(b)
        for z in (a,b):
            assert sum(z)==d and z[0]<d and z[2]<d and z[1]+z[d]<d
    sigma=phi(m)-m[0]+1-phi(a)
    assert sigma>=0 and phi(b) in (-1,0) and 1+phi(m)>=m[0]
    return a,b,sigma

def states(d):
    if d==3:
        seen=set(TAB)
    else:
        seen={tuple([0]+[sum(abs(i-j)+1==r for j in range(d))
                         for r in range(1,d+1)]) for i in range(d)}
    todo=list(seen); side=set()
    for m in todo:
        a,b,_=tr(m)
        if phi(b)==0: side.add(b)
        for z in (a,b):
            if z not in seen: seen.add(z);todo.append(z)
    maxrun=0
    for m in seen:
        visit=set()
        while tr(m)[2]==0:
            assert m not in visit, "zero cycle"
            visit.add(m);m=tr(m)[0]
        maxrun=max(maxrun,len(visit))
    return seen,side,maxrun

def ops(S):
    ts=[tr(m) for m in S]
    leaf=all(1+phi(m)==m[0] for m in S)
    if any(s for a,b,s in ts): return leaf,None,None
    A=frozenset(a for a,b,s in ts)
    AB=(frozenset(z for a,b,s in ts for z in (a,b))
        if all(phi(b)==0 for a,b,s in ts) else None)
    return leaf,A,AB

def check(d):
    seen,side,maxrun=states(d)
    assert (len(seen),maxrun)=={3:(12,3),4:(25,4)}[d]
    expected={
        3:{(0,0,1,2):({1,2},set()),(0,0,2,1):({2},{2})},
        4:{(0,0,1,3,0):({1,2,3},{2,3}),
           (0,0,2,1,1):({1,2,3},{2,3}),
           (0,0,2,2,0):({1,2,3},{2,3}),
           (0,0,3,1,0):({2,3},{2,3})}
    }[d]
    assert side==set(expected)
    queue=[frozenset([m]) for m in sorted(side)]
    seenS=set(queue)
    for S in queue:
        for x in ops(S)[1:]:
            if x is not None and x not in seenS:
                seenS.add(x);queue.append(x)
    prod=set()
    while True:
        new={S for S in queue if (lambda l,a,b:l or a in prod or b in prod)(*ops(S))}
        if new==prod:break
        prod=new
    active=set()
    @lru_cache(None)
    def lens(S):
        if S not in prod:return frozenset()
        leaf,a,b=ops(S)
        assert b not in prod, "productive branching in child language"
        assert S not in active, "unbounded path language"
        active.add(S)
        result=({1} if leaf else set())|{1+x for x in lens(a)}
        active.remove(S)
        return frozenset(result)
    print("d=%d states=%d max_zero_run=%d grammar_states=%d" %
          (d,len(seen),maxrun,len(queue)))
    for m in sorted(side):
        leaf,a,b=ops(frozenset([m]))
        assert not leaf
        got=(set(lens(a)),set(lens(b)))
        assert got==expected[m],(m,got)
        print(m,sorted(got[0]),sorted(got[1]))
    # Direct path-cost vectors used for the grammar refinements.
    c=(1,)+(0,)*d
    for n in range(1,d+1):
        assert c==(1,)+tuple(int(r>=d-n+2) for r in range(1,d+1))
        Z=c[0]
        c=(1+c[1],c[2],c[3])+tuple(min(c[r+1],Z) for r in range(3,d))+(Z,)

if __name__=="__main__":
    check(3);check(4)
    print("PASS")

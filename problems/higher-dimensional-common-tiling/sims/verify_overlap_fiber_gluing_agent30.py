#!/usr/bin/env python3
"""Exact core extraction and interval-multiplier checks, Agent 30."""
from collections import Counter, defaultdict
from math import gcd, lcm
from verify_overlap_repair_agent14 import figure, matching
from verify_overlap_lift_agent14 import lift, directions

def add(p,q,k=1):
    return tuple(a+k*b for a,b in zip(p,q))

def core_components():
    S=figure(6)
    labels,_=lift(6)
    edges=[matching(S,d) for d in directions(6)]
    adj=defaultdict(list)
    for E in edges[:4]:
        for p,q in E:
            adj[p].append(q)
            adj[q].append(p)
    left=set(S)
    cs=[]
    while left:
        p=min(left)
        left.remove(p)
        stack=[p]
        c={p}
        while stack:
            for q in adj[stack.pop()]:
                if q in left:
                    left.remove(q)
                    c.add(q)
                    stack.append(q)
        cs.append(c)
    assert list(map(len,cs))==[624,624]
    return cs,labels

def fibers(A,q):
    f=defaultdict(list)
    for x,y,z in A:
        f[x,y-(q+1)*z].append(z)
    for v in f.values():
        assert max(v)-min(v)+1==len(v)
    return Counter(map(len,f.values()))

def check_core():
    cs,labels=core_components()
    for q in range(4,9):
        D=directions(q)
        Q=D[-1]
        A,B=[{(p[0],q*labels[p][0]+labels[p][1],p[2]) for p in c} for c in cs]
        assert len(A)==len(B)==624
        assert B=={add(p,Q,3) for p in A}
        for c in (A,B):
            for d in D[:4]:
                assert len(matching(c,d))==312
        counts=fibers(A,q)
        assert counts==({2:111,3:110,4:18} if q==4 else {2:147,3:110})
        assert len(A&B)==(18 if q==4 else 0)
        if q>=5:
            for d in D:
                assert len(matching(A|B,d))==624
        print("q",q,"fiber counts",dict(sorted(counts.items())),"overlap",len(A&B))

def mul(p,q):
    c=Counter()
    for a,x in p.items():
        for b,y in q.items():
            c[a+b]+=x*y
    return {a:x for a,x in c.items() if x}

def multiplier(a,b):
    g=gcd(a,b)
    L=lcm(a,b)
    h=[r*((L+3)*g+1) for r in range(g)]
    apery=[r+j*b for r in h for j in range(a//g)]
    cap=max(apery)+a+2
    R={}
    for t in range(cap+1):
        v=sum(int(t>=r and (t-r)%a==0)-int(t-2>=r and (t-2-r)%a==0)
              for r in apery)
        if v:
            R[t]=v
    return R

def check_multipliers():
    n=0
    for a in range(2,13):
        for b in range(a+1,13):
            r=multiplier(a,b)
            for l in (a,b):
                p=mul({i:1 for i in range(l)},r)
                assert p and set(p.values())=={1}
                s=set(p)
                while s:
                    x=min(s)
                    assert x+1 in s
                    s-={x,x+1}
            n+=1
    print(n,"two-length signed multiplier constructions: PASS")

if __name__=="__main__":
    check_core()
    check_multipliers()

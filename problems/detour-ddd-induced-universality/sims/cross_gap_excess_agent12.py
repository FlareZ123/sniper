#!/usr/bin/env python3
"""Exact local validation of cross-gap cut/splice paths (no third-party dependencies).

The theorem is analytic; this checks every position/start for deterministic profiles,
including adjacent gaps, reversed orientation, all nonbounding selected chords.
"""
from itertools import product
import random


def cycle(g):
    s=[]; gaps=[]; C=[]
    for i,b in enumerate(g):
        s.append(len(C)); C.append(len(C))
        a=list(range(len(C),len(C)+b)); gaps.append(a); C.extend(a)
    return C,s,gaps


def check(g):
    C,s,gaps=cycle(g); n=len(C); m=len(g); S=set(s)
    fixed={tuple(sorted((v,(v+1)%n))) for v in C}
    fixed.update(tuple(sorted((u,v))) for u in S for v in S if u<v)
    counts=[0,0,0,0]
    for i in range(m):
        w=gaps[i][0]; P=C[w:]+C[:w]; pos={v:t for t,v in enumerate(P)}
        assert P[-1]==s[i]
        for k,b in enumerate(g):
            if i in (k,(k+1)%m): continue
            B=s[(k+1)%m]
            for q,y in enumerate(gaps[k],1):
                bcost=b-q
                for j,a in enumerate(g):
                    if j in (i,k): continue
                    for p,x in enumerate(gaps[j],1):
                        if pos[x]<pos[y]:
                            A=s[(j+1)%m]
                            path=P[:pos[x]+1]+P[pos[A]:pos[y]+1][::-1]+P[pos[B]:][::-1]
                            cost=a-p+bcost
                            counts[0]+=1
                        else:
                            A=s[j]
                            path=P[:pos[y]+1]+P[pos[x]:]+P[pos[B]:pos[A]+1][::-1]
                            cost=p-1+bcost
                            counts[1]+=1
                        validate(path,w,B,cost,n,fixed,(x,y))
                for j,x in enumerate(s):
                    if j in (k,(k+1)%m): continue
                    if j==i:
                        path=P[:pos[y]+1]+P[pos[B]:][::-1]
                        cost=bcost
                        counts[2]+=1
                    elif pos[x]<pos[y]:
                        A=s[(j+1)%m]
                        path=P[:pos[x]+1]+P[pos[A]:pos[y]+1][::-1]+P[pos[B]:][::-1]
                        cost=g[j]+bcost
                        counts[3]+=1
                    else:
                        A=s[(j-1)%m]
                        path=P[:pos[y]+1]+P[pos[x]:]+P[pos[B]:pos[A]+1][::-1]
                        cost=g[(j-1)%m]+bcost
                        counts[3]+=1
                    validate(path,w,B,cost,n,fixed,(x,y))
    return counts


def validate(path,w,B,cost,n,fixed,extra):
    assert path[0]==w and path[-1]==B
    assert len(set(path))==len(path)==n-cost,(path,cost,n)
    e=tuple(sorted(extra))
    assert all(tuple(sorted((u,v))) in fixed or tuple(sorted((u,v)))==e for u,v in zip(path,path[1:]))
    assert any(tuple(sorted((u,v)))==e for u,v in zip(path,path[1:]))


def arithmetic_checks():
    # Check the tail-energy bound for EVERY sorted gap multiset of lengths 2..12,
    # m=3..7 that passes the c_h<=h necessary condition.
    from itertools import combinations_with_replacement
    from math import ceil,isqrt
    cnt=0
    for m in range(3,8):
        for g in combinations_with_replacement(range(2,13),m):
            E=sum(h-sum(x<=h for x in g) for h in range(1,m-1))
            if any(sum(x<=h for x in g)>h for h in range(1,m-1)):continue
            T=sum(max(x-m+1,0) for x in g)
            assert sum(g)==m*(m+1)//2-1+E+T
            L=3+max(1,ceil((E/2)**0.5))
            # Worst-case admissible number of charged high gaps from both directions.
            A=0
            for h in range(1,max(g)):
                H=sum(x>h for x in g)
                if h>=m-1 or H<=3: A+=2*H
                else:
                    d=h-(m-H)
                    A+=2*min(H,H*d//(H-3))
            # Integer/rational bound 2E+2T+6E/(L-3)+12L.
            assert (L-3)*(A-2*E-2*T)<=6*E+12*L*(L-3)
            cnt+=1
    return cnt


def main():
    rng=random.Random(12123970)
    profiles=[]
    for m in range(3,6): profiles.extend(product(range(2,5),repeat=m))
    for m in range(6,10):
        profiles.extend(tuple(rng.randint(2,8) for _ in range(m)) for _ in range(20))
    counts=[0]*4
    for g in profiles:
        for p in (g,tuple(reversed(g))):
            a=check(p); counts=[x+y for x,y in zip(counts,a)]
    print('PASS profiles',len(profiles),'oriented cross paths',counts[:2], 'selected paths',counts[2:], 'arithmetic multisets',arithmetic_checks())

if __name__=='__main__':main()

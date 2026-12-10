#!/usr/bin/env python3
"""Exact all-rank angle census for odd p congruent convex spherical triangles.
Integer determinants; no floating point. Computes ALL feasible T counts.
"""
from functools import lru_cache
from math import gcd
import sys

def patterns(p):
    return tuple(((a,b,k-a-b),t) for t in (1,2)
                 for k in range(t+1,(t*p-1)//2+1)
                 for a in range(k+1) for b in range(k-a+1))

def feasible_t(p,allowed):
    # With all equations consistent with the angle sum, label balance implies
    # 2V-T=p+4. Degree >=3 implies T<=3p-12, also checked explicitly.
    allowed=tuple(sorted(allowed,key=lambda x:(sum(c>0 for c in x[0]),-sum(x[0]),x)))
    cover=[]
    for i in range(len(allowed)+1):
        cover.append(tuple(any(r[j] for r,_ in allowed[i:]) for j in range(3)))
    @lru_cache(None)
    def go(i,rem):
        if not any(rem):return frozenset((0,))
        if i==len(allowed) or any(x and not c for x,c in zip(rem,cover[i])):return frozenset()
        r,t=allowed[i]
        ans=set()
        for k in range(min(rem[j]//x for j,x in enumerate(r) if x)+1):
            rr=tuple(a-k*b for a,b in zip(rem,r))
            for T in go(i+1,rr):
                ans.add(T+(k if t==1 else 0))
        return frozenset(ans)
    return tuple(sorted(T for T in go(0,(p,)*3) if 0<T<=3*p-12 and T%2==1))

def reduced(p,row):
    (a,b,c),t=row
    return a-c,b-c,p*t-(p+4)*c

def normalized_line(row):
    d=gcd(gcd(*row[:2]),row[2]);assert d
    row=tuple(x//d for x in row)
    return row if next(x for x in row[:2] if x)>0 else tuple(-x for x in row)

def census(p):
    rows=patterns(p)
    reduced_rows=tuple(reduced(p,r) for r in rows)
    trows=tuple(v for (r,t),v in zip(rows,reduced_rows) if t==1 and any(v[:2]))
    lines={normalized_line(r) for r in trows}
    deficient=[]
    for line in sorted(lines):
        A,B,C=line
        allowed=tuple(r for r,(a,b,c) in zip(rows,reduced_rows)
                      if A*b==B*a and A*c==C*a and B*c==C*b)
        Ts=feasible_t(p,allowed)
        if Ts:deficient.append((line,Ts))
    candidates=set()
    for A,B,C in lines:
        for D,E,F in reduced_rows:
            det=A*E-B*D
            if not det:continue
            x=C*E-B*F;y=A*F-C*D;z=(p+4)*det-x-y
            if det<0:x,y,z,det=-x,-y,-z,-det
            if not 2*det<x<=y<=z<p*det:continue
            g=gcd(gcd(gcd(x,y),z),det)
            candidates.add((x//g,y//g,z//g,det//g))
    survivors=[]
    for x,y,z,d in sorted(candidates):
        allowed=tuple((r,t) for r,t in rows if sum(a*b for a,b in zip(r,(x,y,z)))==p*t*d)
        Ts=feasible_t(p,allowed)
        if Ts:survivors.append(((x,y,z,p*d),Ts,allowed))
    print('p',p,'patterns',len(rows),'rank2 lines',len(lines),'rank3 ordered in-range',len(candidates),'rank2 survivors',len(deficient),'rank3 survivors',len(survivors),flush=True)
    for line,ts in deficient:print('DEFICIENT',line,'T',ts,flush=True)
    for ang,ts,allowed in survivors:print('ANGLES',ang,'T',ts,'patterns',allowed,flush=True)
    return deficient,survivors

if __name__=='__main__':
    for p in map(int,sys.argv[1:] or ['13']):census(p)

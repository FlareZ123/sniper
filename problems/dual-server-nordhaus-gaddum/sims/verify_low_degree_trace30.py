#!/usr/bin/env python3
"""Exact per-trace checks supporting the analytic low-degree theorem.
No graph enumeration, numerical optimizer, or inherited module is used.
"""
from fractions import Fraction as Q
from itertools import combinations
import json

def mask(xs):
    return sum(1 << x for x in xs)

def star(k):
    return tuple(mask((0,j)) for j in range(1,k+1))

def uniform(sides,mass=Q(1)):
    sides=list(sides)
    return [(s,mass/len(sides)) for s in sides]

def allowed(d,pairs):
    return [s for s in range(1,1<<d) if s.bit_count()>=2
            and (s.bit_count()!=2 or s in pairs)
            and all(s&p for p in pairs)]

def scores(d,pairs,dist,weighted=False):
    assert sum(w for _,w in dist)==1 and all(w>0 for _,w in dist)
    full=(1<<d)-1
    ans={}
    for f in allowed(d,pairs):
        value=Q(0)
        for r,w in dist:
            b=full^r
            assert r and b
            if f&r==f:value+=w/(8 if weighted else 1)
            if f&b==f:value+=w/(7 if weighted else 1)
        ans[f]=value
    return ans

def main():
    records=[]
    for k in range(5):
        p=star(k)
        if k==0:dist=uniform(map(mask,combinations(range(5),2)))
        elif k==1:dist=uniform(mask(s) for s in combinations(range(5),2) if len(set(s)&{0,1})==1)
        elif k==2:
            dist=uniform((mask((0,j)) for j in (1,2)),Q(8,15))
            dist+=uniform((mask((0,j)) for j in (3,4)),Q(7,15))
        else:dist=uniform(p)
        values=scores(5,p,dist,True)
        assert max(values.values())<=Q(1,24)
        records.append([5,'star',k,str(max(values.values()))])
    p=tuple(map(mask,((0,1),(0,2),(1,2))))
    assert max(scores(5,p,uniform(p),True).values())==Q(1,24)
    records.append([5,'triangle',3,'1/24'])
    for k in range(6):
        p=star(k)
        if k==0:dist=uniform(mask(s) for s in combinations(range(6),3) if 0 in s)
        elif k==1:dist=uniform(mask((0,*s)) for s in combinations(range(2,6),2))
        elif k==2:
            dist=uniform((mask((0,*s)) for s in combinations((3,4,5),2)),Q(3,5))
            dist+=uniform((mask((0,a,b)) for a in (1,2) for b in (3,4,5)),Q(2,5))
        elif k==3:
            dist=[(mask((0,4,5)),Q(1,4))]
            dist+=uniform((mask((0,a,b)) for a in (1,2,3) for b in (4,5)),Q(3,4))
        else:dist=uniform(p)
        values=scores(6,p,dist)
        bound=[Q(1,10),Q(1,6),Q(1,5),Q(1,4),Q(1,4),Q(1,5)][k]
        assert max(values.values())==bound
        eq=sorted(f for f,z in values.items() if z==bound)
        if k==3:assert eq==sorted((*p,mask((0,4,5)),mask((1,2,3))))
        if k>=4:assert eq==sorted(p)
        records.append([6,'star',k,str(bound),eq])
    print(json.dumps({'status':'PASS','per_trace_distributions':records},indent=2))

if __name__=='__main__':main()

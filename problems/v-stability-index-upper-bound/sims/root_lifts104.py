#!/usr/bin/env python3
"""Independent exact diagnostics for RootLifts104; standard library only.
The proof of the unbounded statements is in the manuscript, not this census."""
from itertools import combinations
from math import gcd
import argparse

def mixed3(d):
    return [(a,b,d-a-b) for a in range(d+1)
            for b in range(d-a+1) if max(a,b,d-a-b)<d]

def shifts(d,u,v):
    a,b=u[:2]; c,e=v[:2]
    det=(a*e-b*c)%d
    if gcd(det,d)!=1:
        return None
    inv=pow(det,-1,d)
    return [(e*inv%d,-b*inv%d),(-c*inv%d,a*inv%d),(0,0)]

def envelope_onset(d,u,v):
    z=shifts(d,u,v)
    assert z is not None
    best=None
    for s in range(d):
        for t in range(d):
            h=[((s+x)%d,(t+y)%d) for x,y in z]
            a=tuple(max(h[i][0]*u[j]+h[i][1]*v[j]-(i==j)
                        for i in range(3)) for j in range(3))
            assert min(a)>=0 and (sum(a)+1)%d==0
            k=(sum(a)+1)//d
            assert k>=1
            for i in range(3):
                diffs=[a[j]+(i==j)-h[i][0]*u[j]-h[i][1]*v[j]
                       for j in range(3)]
                assert all(x>=0 and x%d==0 for x in diffs)
                assert sum(h[i])+sum(diffs)//d==k
            best=k if best is None else min(best,k)
    return best

def literal_onset(d,u,v,bound):
    """No residue/capacity formulas: enumerate all generator products."""
    gens=[(d,0,0),(0,d,0),(0,0,d),u,v]
    P={(0,0,0)}
    for k in range(1,bound+1):
        P={(x+a,y+b,z+c) for x,y,z in P for a,b,c in gens}
        if any(x>0 and (x-1,y+1,z) in P and (x-1,y,z+1) in P
               for x,y,z in P):
            return k
    return None

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-degree",type=int,default=11)
    parser.add_argument("--literal-max",type=int,default=6)
    args=parser.parse_args()
    observed={2:1,3:2,4:3,5:4,6:5,7:7,8:8,9:9,
              10:11,11:12,12:13,13:15,14:16,15:16,16:19,
              17:20,18:21,19:23}
    cases=literal=0
    for d in range(2,args.max_degree+1):
        best=0
        for u,v in combinations(mixed3(d),2):
            if shifts(d,u,v) is None:
                continue
            k=envelope_onset(d,u,v)
            assert k<=2*(2*d//3)<=2*(d-1)
            cases+=1
            if d<=args.literal_max:
                assert literal_onset(d,u,v,k)==k,(d,u,v,k)
                literal+=1
            best=max(best,k)
        if d in observed:
            assert best==observed[d],(d,best,observed[d])
        print("degree",d,"maximum",best,flush=True)
    for m in range(1,21):
        for d,k in [(3*m+1,4*m-1),(3*m+2,4*m)]:
            assert envelope_onset(d,(1,1,d-2),(1,d-2,1))==k
    print("PASS",cases,"unit-determinant pairs,",literal,
          "literal onset comparisons, 40 sharp-family examples")

if __name__=="__main__":
    main()

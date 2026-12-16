#!/usr/bin/env python3
"""Exact mixed triangle and triangle-free component screens."""
import math,collections,sys
from colour_core_agent9 import *

def screen_triangles(res):
    groups=collections.defaultdict(list)
    for m,k in res:groups[m].append(k)
    cache={};remaining=[];cases=0
    for m,ks in groups.items():
        B,_=row_colour(m)
        for z in range(m//3+1):
            a=m-3*z
            if a not in cache:
                M0=math.isqrt(1<<a)
                cache[a]=row_colour(a,False,M0)
            Br,Mr=cache[a]
            M=Mr*3**z;Bb=[min(b,M) for b in B]
            for k in ks:
                cases+=1
                if pass_row(m,k,Bb,M):continue
                kp=k-z
                if pass_row(a,kp,Br,Mr,2,16**z,15**z):continue
                remaining.append((m,k,z))
    return cases,remaining

def screen_trianglefree(res):
    groups=collections.defaultdict(list)
    for m,k in res:groups[m].append(k)
    rr=[];n=0
    for m,ks in groups.items():
        B,_=row_colour(m,False)
        for z2 in range(m//2+1):
            e=m-2*z2
            if e<5:continue # nonbipartite triangle-free core
            M=math.isqrt((1<<m)*99**(2*e)//100**(2*e))
            if m%2:M=min(M,5*(1<<((m-5)//2)))
            else:M=min(M,7*(1<<(m//2-3)))
            Br=[min(b,M) for b in B]
            for k in ks:
                n+=1;s=m-4*k; Qn=5**s*4**max(0,k-s); Qd=4**max(0,s-k)
                if M*Qd<Qn*max(1,z2-k+1):continue
                if pass_row(m,k,Br,M):continue
                rr.append((m,k,z2))
    return n,rr

def main():
    colour_constants()
    assert 5**6<7**5 and 25<32
    n,res=screen(480)
    assert n==58080 and len(res)==797
    n,r=screen_triangles(res)
    pairs=len(set((m,k) for m,k,z in r))
    print("mixed triangle cases",n,"residual triples",len(r),"pairs",pairs,"max m",max(m for m,k,z in r),"max z",max(z for m,k,z in r))
    assert n==29579 and len(r)==4421 and pairs==609 and max(m for m,k,z in r)==189 and max(z for m,k,z in r)==13
    if len(sys.argv)>1:
        with open(sys.argv[1],"w") as f:f.writelines(f"{m} {k} {z}\n" for m,k,z in r)
    n,r=screen_trianglefree(res)
    print("triangle-free nonbipartite cases",n,"residual",len(r),"max m",max(m for m,k,z in r))
    assert n==42186 and len(r)==1599 and max(m for m,k,z in r)==117
    if len(sys.argv)>2:
        with open(sys.argv[2],"w") as f:f.writelines(f"{m} {k} {z}\n" for m,k,z in r)
    print("PASS: mixed-alphabet and triangle-free component reductions")

if __name__=="__main__":main()

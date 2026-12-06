#!/usr/bin/env python3
"""Exact normalized H_4 embedding search; see layered-cube-obstruction-agent1.md."""
from itertools import combinations

def count(p):
    def det(u,v): return (u[0]*v[1]-u[1]*v[0])%p
    def dot(u,v): return (u[0]*v[0]+u[1]*v[1])%p
    def orbit(u): return min(u,tuple(-a%p for a in u))
    def solve(u,v,a,b):
        d=det(u,v)
        if not d: return None
        inv=pow(d,-1,p)
        return ((a*v[1]-u[1]*b)*inv%p,(u[0]*b-a*v[0])*inv%p)
    def pair(u,v): return solve(u,v,1,-1)
    def triple(u,v,w):
        ab,ac,bc=pair(u,v),pair(u,w),pair(v,w)
        if None in (ab,ac,bc): return None
        x=solve(ab,ac,1,-1)
        if x is None or dot(x,bc)!=1: return None
        return x
    u,v=(1,0),(0,1)
    good=[]
    for a in range(1,p):
        for b in range(1,p):
            w=(a,b); x=triple(u,v,w)
            if x is not None and len({orbit(z) for z in (u,v,w,x)})==4:
                good.append((w,x))
    n=0; witness=None
    for (w,x),(z,y) in combinations(good,2):
        if det(w,z)==0: continue
        h=triple(u,w,z)
        if h is None: continue
        points=(u,v,w,z,x,y,h)
        blocks=tuple(pair(i,j) for i,j in combinations((u,v,w,z),2))
        if None in blocks or len({orbit(i) for i in points})!=7 or len({orbit(i) for i in blocks})!=6:
            continue
        for i,j in combinations(range(4),2):
            b=pair(points[i],points[j])
            assert all(dot(points[k],b) in (1,p-1) for k in (i,j))
            for k,members in enumerate(((0,1,2),(0,1,3),(0,2,3)),4):
                if i in members and j in members: assert dot(points[k],b) in (1,p-1)
        n+=1
        if witness is None: witness=(points,blocks)
    return len(good),n,witness

if __name__=='__main__':
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101):
        k,n,witness=count(p)
        if p%4==3: assert n==0
        print(f'p={p:3d} normalized thirds={k:3d} unordered embeddings={n:3d}')
        if p==13 and witness: print('  example:',witness)

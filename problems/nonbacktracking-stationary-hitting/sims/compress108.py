#!/usr/bin/env python3
"""Exact compression and nonbacktracking walk bounds for singleton layers."""
from pentagon_layer108 import *

pairs=list(combinations(range(5),2))

def psd(A):
    n=len(A);B=[[F(x) for x in row] for row in A]
    for i in range(n):
        d=B[i][i]
        if d<0:return False
        if d==0:
            if any(B[i][j] for j in range(i+1,n)):return False
            continue
        for j in range(i+1,n):
            for k in range(i+1,n):B[j][k]-=B[j][i]*B[i][k]/d
    return True

def data(a,m):
    l=(2,)*5;P,U=numerator(l,a);den=5*peval(P,5*m);K=[[F(peval(U[i][j],5*m),den) for j in range(5)] for i in range(5)];Li=invert(K);S=add(sm(3,I),sm(-1,Li));PP,VP,E,d,lab=boundary_data(l,a,m,[],S)
    return S,PP,VP

def line_lb(d,terms=12):
    return sum(F(comb(2*t+d,t),3**(2*t+d+1)) for t in range(terms))

def comp_cases(a,m):
    S,PP,VP=data(a,m);Si=invert(S)
    if Si is None:return
    Q=add(sm(6,I),sm(-4,Si))
    if any(Q[i][i]<0 for i in range(5)):return
    opts=[]
    for i,j in pairs:
        lo=int((i-j)%5 in (2,3) and PP[i][j]<1)
        opts.append([k for k in range(lo,3) if k*line_lb(1)<=S[i][j] and (Q[i][j]-k)**2<=Q[i][i]*Q[j][j]])
    if any(not x for x in opts):return
    def rec(k,deg,c):
        if k==len(pairs):
            R=[row[:] for row in Q]
            for (i,j),v in zip(pairs,c):R[i][j]-=v;R[j][i]-=v
            if psd(R):yield tuple(c)
            return
        i,j=pairs[k]
        for v in opts[k]:
            if deg[i]+v>4 or deg[j]+v>4:continue
            deg[i]+=v;deg[j]+=v;c.append(v)
            yield from rec(k+1,deg,c)
            c.pop();deg[i]-=v;deg[j]-=v
    yield from rec(0,[0]*5,[])

def main():
    allcases=[]
    for a,rg in [((1,)*5,range(48,119)),((1,1,2,1,2),range(66,75))]:
        for m in rg:
            cc=list(comp_cases(a,m))
            if cc:print(a,m,len(cc),Counter(sum(c) for c in cc));allcases.extend((a,m,c) for c in cc)
    assert len(allcases)==4331
    assert {a for a,m,c in allcases}=={(1,)*5}
    assert {m for a,m,c in allcases}==set(range(50,89))
    return allcases
if __name__=='__main__':main()

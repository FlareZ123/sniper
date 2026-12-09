#!/usr/bin/env python3
"""Exact order-39 cap-two exclusion and order-40 witness; standard library."""
from fractions import Fraction as F
from itertools import combinations
from math import lcm

ONE=(1,0,0,0); P=(1,1,0,0); X=(0,1,0,0); H=(0,3,0,1)
PINV=tuple(F(x,5) for x in (4,-4,1,-1))
def mul(a,b):
    c=[0]*7
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    for j in range(6,3,-1): c[j-4]-=c[j];c[j-2]-=3*c[j]
    return tuple(c[:4])
def pp(j):
    w=ONE
    for _ in range(-j): w=mul(w,PINV)
    return w
def dot(a,b): return sum(x*y for x,y in zip(a,b))
# (alpha,tau,maximum clique-loss lambda,I_F)
SH=[(0,0,0,ONE),(1,1,1,(1,2,0,0)),(2,1,2,(1,3,1,0)),(2,2,1,(1,4,4,0))]
ENC="2:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,765;1:-719,1000,1000,1000;1:-65,722,1000,-1000;1:74,478,336,-1000;1:116,401,-2,-1000;1:131,384,-222,-1000;1:131,394,-307,-1000;1:13234,39304,-31353,-100000;1:13291,39190,-30945,-100000;4:13320,39303,-32157,-100000;13:133,393,-322,-1000;2:133,393,-325,-1000;2:134,395,-342,-1000;1:134,399,-360,-1000;2:87,1000,691,1000;2:1000,1000,-964,1000;1:0,1,0,0"
PIV={11:[(8,3),(0,2),(0,1),(4,3)],12:[(5,3),(9,3),(0,2),(0,3)],13:[(10,3),(1,3),(0,3),(6,3)],14:[(11,3),(2,3),(1,3),(7,3)],15:[(12,3),(3,3),(2,3),(8,3)]}
def inverse(A):
    a=[[F(A[i][j]) for j in range(4)]+[F(i==j) for j in range(4)] for i in range(4)]
    for j in range(4):
        k=next(k for k in range(j,4) if a[k][j]);a[j],a[k]=a[k],a[j]
        v=a[j][j];a[j]=[x/v for x in a[j]]
        for k in range(4):
            if k!=j:
                v=a[k][j];a[k]=[x-v*y for x,y in zip(a[k],a[j])]
    return [row[4:] for row in a]
def solve_case(r,D):
    t=39-r;cols={(a,s):mul(pp(a-r),w) for s,(al,ta,loss,w) in enumerate(SH) for a in range(r-al)}
    if r not in PIV:
        assert dot(D,H)>sum(max(dot(D,v) for (a,s),v in cols.items() if SH[s][1]<=j) for j in range(t))
        return (0,0)
    piv=PIV[r];B=inverse([[cols[c][i] for c in piv] for i in range(4)])
    coords={c:tuple(dot(row,v) for row in B) for c,v in cols.items()};h=tuple(dot(row,H) for row in B)
    slack={c:1-sum(q) for c,q in coords.items()};assert all(s>=0 for s in slack.values())
    assert {c for c,s in slack.items() if not s}==set(piv)
    budget=t-sum(h)
    if budget<0:return (0,0)
    den=lcm(budget.denominator,*(s.denominator for s in slack.values()));S=int(budget*den)
    keys=sorted((c for c,s in slack.items() if 0<s<=budget),key=lambda c:slack[c]);w=[int(slack[c]*den) for c in keys]
    # Suffix bitsets: bit j means a sum j of arbitrary nonnegative counts.
    reach=[0]*(len(keys)+1);reach[-1]=1;mask=(1<<(S+1))-1
    for i in range(len(keys)-1,-1,-1):
        z=reach[i+1];v=w[i]
        while v<=S:z=(z|(z<<v))&mask;v*=2
        reach[i]=z
    leaves=0;profiles=0;count={}
    def enum(i,rem):
        nonlocal leaves,profiles
        if i==len(keys):
            assert rem==0;leaves+=1
            z=[h[j]-sum(n*coords[c][j] for c,n in count.items()) for j in range(4)]
            if any(x<0 or x.denominator!=1 for x in z):return
            full={**count,**dict(zip(piv,map(int,z)))};full={c:n for c,n in full.items() if n}
            assert sum(full.values())==t
            assert tuple(sum(n*cols[c][j] for c,n in full.items()) for j in range(4))==H
            if any(sum(n for (a,s),n in full.items() if SH[s][1]<k)<min(k,t) for k in (1,2)):return
            profiles+=1
            # Necessary high-neighborhood threshold condition.
            failed=False
            for k in range(1,r):
                hi=[(a,s) for a,s in full if a+SH[s][0]>=k]
                if hi and all(SH[s][1]>0 and a+SH[s][0]-SH[s][2]>=k for a,s in hi):failed=True
            assert failed, (r,full)
            print('nonrealizable profile',r,sorted(full.items()),flush=True)
            return
        c=keys[i]
        for n in range(rem//w[i]+1):
            v=rem-n*w[i]
            if (reach[i+1]>>v)&1:
                if n:count[c]=n
                else:count.pop(c,None)
                enum(i+1,v)
        count.pop(c,None)
    if (reach[0]>>S)&1:enum(0,S)
    return leaves,profiles

def witness():
    K=list(range(13));edges=set(combinations(K,2));n=13
    def attach(neighbors):
        nonlocal n
        v=n;n+=1;edges.update((u,v) for u in neighbors);return v
    A=attach(range(8));B=attach(set(range(7))|{A,8})
    attach(range(4));attach(range(5))
    attach({A,8,*range(3)})
    for a,c in [(1,1),(6,2)]:
        for _ in range(c):attach({A,8,9,*range(a)})
    for a,c in [(0,15),(1,1),(6,3)]:
        for _ in range(c):attach({A,B,7,8,*range(a)})
    assert n==40
    order=list(range(15,n))+[B,A]+K;C=[1]+[0]*n
    for j,v in enumerate(order):
        w=[u for u in order[j+1:] if tuple(sorted((u,v))) in edges]
        miss=[(i,k) for i,k in combinations(range(len(w)),2) if tuple(sorted((w[i],w[k]))) not in edges]
        assert len(miss)<=2
        for s in range(1<<len(w)):
            if any(s>>i&1 and s>>k&1 for i,k in miss):continue
            C[1+s.bit_count()]+=1
    assert C[:14]==[1,40,226,643,1328,2115,2444,2116,1412,732,286,78,13,1] and not any(C[14:])
    for j in range(len(C)-1,3,-1):c=C[j];C[j]=0;C[j-2]-=3*c;C[j-4]-=c
    assert not any(C)
    print('PASS 40-vertex cap-two witness')
if __name__=='__main__':
    ds=[]
    for v in ENC.split(';'):
        n,d=v.split(':');ds.extend([tuple(map(int,d.split(',')))]*int(n))
    assert len(ds)==39
    for r,D in enumerate(ds,1):
        result=solve_case(r,D)
        if r in PIV:print('PIVOT',r,result,flush=True)
        assert result=={11:(0,0),12:(0,0),13:(146,1),14:(14,0),15:(17,0)}.get(r,(0,0))
    witness()
    print('PASS all cap-two order-39 clique sizes')

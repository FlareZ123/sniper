#!/usr/bin/env python3
"""Exact replay of the order-26 (8,3,11) trace-packing certificate.
No optimizer, external package, random choice or floating-point arithmetic.
See ../im-results/order26-final-three-anchor-agent75.md for the graph argument.
"""
from functools import cache
from itertools import product, permutations, combinations, combinations_with_replacement
from math import comb, prod
from pathlib import Path
import base64, hashlib, json, zlib
from order27_high_agent30 import cost

CAP = (20,9,7,4,2,1,1,1,0,0,0,0,0)
WGT = tuple(9-m.bit_count() for m in range(1,8))
for y,xmax in enumerate(CAP):
    for x in range(xmax+1):
        assert cost(23,7,4,(8,3),3,(2,1),0,3,2,1,x,y)<=4,(x,y)

def comps(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for v in comps(n-i,k-1):
                yield (i,)+v

PERMS=[]
for p in permutations(range(3)):
    PERMS.append(tuple(sum(1<<p[j] for j in range(3) if m&(1<<j))-1
                       for m in range(1,8)))

def canonical(cnt):
    return min(tuple(cnt[i] for i in p) for p in PERMS)

@cache
def subs(cnt):
    return tuple(product(*(range(v+1) for v in cnt)))

def minus(cnt,b):
    return tuple(x-y for x,y in zip(cnt,b))

def inter(b):
    ans=7
    for i,x in enumerate(b):
        if x:
            ans &= i+1
    return ans

def need(cnt):
    result=[]
    for i in range(3):
        miss=tuple(v if not m&(1<<i) else 0 for m,v in enumerate(cnt,1))
        y=sum(miss)
        cap=CAP[y]
        if y==2 or (y==3 and inter(miss)==0):
            cap=max(cap,8)
        result.append(max(0,cap+1-cnt[(1<<i)-1]))
    return tuple(result)

def solves(cnt,k):
    return solves_c(canonical(cnt),k)

@cache
def solves_c(cnt,k):
    n=sum(cnt)
    f=cnt[-1]
    if n<=k:
        return True
    if k==0:
        return False
    if n<=2*k and f<=k:
        return True
    if k>=3 and (n<=6 and f<=5 or n<=7 and f<=3):
        return True
    if n==k+1 and f>=4:
        return True
    for b in subs(cnt):
        m=sum(b)
        if m==0 or m>3:
            continue
        if m==1 or (m==2 and b[-1]<2) or (m==3 and inter(b)==0):
            if solves(minus(cnt,b),k-1):
                return True
    mx=0
    for b in subs(cnt):
        m=sum(b)
        if m>mx and not solves(minus(cnt,b),k-1):
            mx=m
    return sum(x*w for x,w in zip(cnt,WGT))>20*mx

def nsub(cnt,idx):
    return prod(comb(cnt[i],idx.count(i)) for i in set(idx))

def matrix(cnt):
    """Inequalities B t <= rhs, nonnegative t; equalities included both ways.
    t counts candidates of a given own target type and allowed closed trace.
    """
    bad=[b for b in subs(cnt) if not solves(minus(cnt,b),3)]
    active=[i for i,c in enumerate(cnt) if c]
    rows=[(-1,b) for b in bad]+[(i,b) for i in active for b in bad if b[i]]
    own=[i for i,b in rows]
    closed=[b for i,b in rows]
    op=[tuple(x-int(j==i) for j,x in enumerate(b)) for i,b in rows]
    eq=[[int(i==-1) for i in own]]
    erhs=[8]
    for i in active:
        eq.append([int(a==i) for a in own])
        erhs.append(cnt[i])
    for i,j in combinations(active,2):
        eq.append([int(a==i)*o[j]-int(a==j)*o[i] for a,o in zip(own,op)])
        erhs.append(0)
    A=[[-b[i] for b in closed] for i in active]
    rhs=[-cnt[i]*WGT[i] for i in active]
    for i,j in combinations_with_replacement(active,2):
        nn=nsub(cnt,[i,j])
        req=3-((i+1)&(j+1)).bit_count()
        if not nn or not req:
            continue
        z=[o[i]*o[j] if i!=j else comb(o[i],2) for o in op]
        A.append([-q*(10-int(a>=0)) for a,q in zip(own,z)])
        rhs.append(-10*nn*req)
    for i,j,k in combinations_with_replacement(active,3):
        if (i+1)&(j+1)&(k+1):
            continue
        nn=nsub(cnt,[i,j,k])
        if not nn:
            continue
        z=[prod(comb(o[a],(i,j,k).count(a)) for a in set((i,j,k))) for o in op]
        A.append([-q for q in z])
        rhs.append(-nn)
    return A+eq+[[-x for x in row] for row in eq],rhs+erhs+[-x for x in erhs],len(rows)

def check():
    raw=zlib.decompress(base64.b64decode(
        Path(__file__).with_name("order26_final_farkas_agent75.b64").read_text()))
    assert hashlib.sha256(raw).hexdigest()=="06ca649a4e6762a642423b5afe09af757fd3df25c03dc6b46259c327dbec72c7"
    data=json.loads(raw)
    certs={tuple(c):v for c,v in data}
    assert len(certs)==len(data)==112
    profiles={canonical(c) for c in comps(12,7)}
    assert len(profiles)==3393
    filtered=sorted(c for c in profiles if sum(need(c))<=8)
    assert len(filtered)==2130 and max(c[-1] for c in filtered)==6
    residual=[c for c in filtered if not solves(c,4)]
    assert len(residual)==114
    survivors={(0,1,0,5,0,0,6),(0,2,0,4,0,0,6)}
    assert set(residual)==set(certs)|survivors and not set(certs)&survivors
    ncols=0
    for cnt,witness in certs.items():
        B,rhs,n=matrix(cnt)
        assert n>0
        assert witness and len({i for i,v in witness})==len(witness)
        assert all(type(i) is int and type(v) is int and 0<=i<len(B) and v>0
                   for i,v in witness)
        assert sum(v*rhs[i] for i,v in witness)<0,cnt
        for j in range(n):
            assert sum(v*B[i][j] for i,v in witness)>=0,(cnt,j)
        ncols+=n
    assert need((0,1,0,5,0,0,6))==(2,1,5)
    assert need((0,2,0,4,0,0,6))==(2,1,5)
    # Exact incidence identities in the two cover lemmas.
    assert 8*7==56 and 19*3==57
    assert 7*comb(7,2)+comb(8,2)-comb(19,2)==4
    assert 19*3-comb(8,2)==29>6
    assert 6*comb(7,2)+2*comb(6,2)-comb(18,2)==3
    assert 18*3-comb(8,2)==26
    assert 2*26>3*3
    assert 9*8-4-19*3==11
    assert 5*8-4==18*2
    print("PASS: 3393 canonical profiles; 2130 pass recolor screen; 2016 close by packing; "
          f"112 exact nonnegative Farkas witnesses ({ncols} row-type columns); two analytic endpoints.")

if __name__=="__main__":
    check()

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

CAP = tuple(max(x for x in range(20) if cost(22,7,4,(8,3),3,(2,1),0,3,2,1,x,y)<=4) for y in range(13))
WGT = tuple(9-m.bit_count() for m in range(1,8))
for y,xmax in enumerate(CAP):
    for x in range(xmax+1):
        assert cost(22,7,4,(8,3),3,(2,1),0,3,2,1,x,y)<=4,(x,y)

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
    return sum(x*w for x,w in zip(cnt,WGT))>19*mx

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
    erhs=[7]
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
    residual=[c for c in filtered if not solves(c,4)]
    print("N25 diagnostics: CAP=",CAP,"profiles=",len(profiles),"filtered=",len(filtered),
          "residual=",len(residual),"certificates=",len(certs),flush=True)
    print("residual profiles:",sorted(residual),flush=True)
    print("uncovered by inherited certificate keys:",sorted(set(residual)-set(certs)),flush=True)
    print("certificate keys no longer residual:",sorted(set(certs)-set(residual)),flush=True)
    ncols=0;passed=0;failed=[]
    residual_set=set(residual)
    for cnt,witness in certs.items():
        if cnt not in residual_set: continue
        try:
            B,rhs,n=matrix(cnt)
            assert n>0
            assert witness and len({i for i,v in witness})==len(witness)
            assert all(type(i) is int and type(v) is int and 0<=i<len(B) and v>0
                       for i,v in witness)
            assert sum(v*rhs[i] for i,v in witness)<0,cnt
            for j in range(n):
                assert sum(v*B[i][j] for i,v in witness)>=0,(cnt,j)
            ncols+=n;passed+=1
        except Exception as e:
            failed.append((cnt,str(e)))
    print("inherited Farkas replay:",passed,"passed;",len(failed),"failed;",failed[:10],flush=True)
    print("analytic endpoint needs:",[(c,need(c)) for c in residual if c not in certs],flush=True)

if __name__=="__main__":
    check()


# Order-25 transport of the two analytic endpoint incidence arguments.
from math import comb
assert 7*comb(7,2)+comb(8,2)-comb(18,2) == 22
assert 18*3-comb(8,2) == 26 and 26 > 6
assert 6*comb(7,2)+2*comb(6,2)-comb(17,2) == 20
assert 17*3-comb(8,2) == 23 and 2*23 > 3*3
assert 9*8-4-18*3 == 14
assert 5*8-4 == 36 and 36 > 17*2

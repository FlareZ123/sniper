#!/usr/bin/env python3
"""Actual-order-25 b=7 certificate, Agent 130, issue #5842.

This checks the new finite arithmetic, not an exhaustive graph census.
The graph proof and scope are in ../im-results/order25-seven-virtual-agent130.md.
Standard library only. Reuses pinned A30 repair and A75 integer certificates.
"""
from functools import cache
from fractions import Fraction as Q
from pathlib import Path
import base64, hashlib, json, zlib
from order27_high_agent30 import cost, C
import verify26_final_agent75 as A75
from scan_order27_agent30 import scan

M=22
ROWS={(4,2),(5,2),(6,2),(7,2),(8,2),(7,3),(8,3),(9,3),(10,3),
      (8,4),(9,4),(10,4),(11,4),(10,5),(11,5)}
CAP=(19,10,9,4,3,2,2,1,0,0,0,0,0)
MONO=(9,9,9,12,20,6,8,11,13,4,5,6,7,3,3)
ORDERED=((4,2),(5,2),(6,2),(7,2),(8,2),(7,3),(8,3),(9,3),(10,3),
         (8,4),(9,4),(10,4),(11,4),(10,5),(11,5))

def repair(d,l,r,s,x,y,p=0,q=3):
    return cost(M,7,4,(d,l),3,(2,1),p,q,r,s,x,y)

def verify_caps():
    for (d,l),c in zip(ORDERED,MONO):
        assert all(repair(d,l,l,0,0,y)<=7-l for y in range(c+1)), (d,l,c)
    for y,c in enumerate(CAP):
        assert all(repair(8,3,2,1,x,y)<=4 for x in range(c+1)), (y,c)
    for r,s,x,y in [(3,1,2,4),(2,1,5,5),(3,0,0,11),(3,1,0,7),
                     (3,1,0,9),(3,0,0,15),(2,0,3,12)]:
        assert all(repair(9,4,r,s,i,j)<=7-r-s
                   for i in range(x+1) for j in range(y+1))
    print("PASS actual-order monochromatic caps, recolor caps and (9,4) rectangles",flush=True)

def need(cnt):
    out=[]
    for i in range(3):
        miss=tuple(v if not m&(1<<i) else 0 for m,v in enumerate(cnt,1))
        y=sum(miss); c=CAP[y]
        if y==2 or (y==3 and A75.inter(miss)==0): c=max(c,9)
        out.append(max(0,c+1-cnt[(1<<i)-1]))
    return tuple(out)

def solves(cnt,k):
    return solves_c(A75.canonical(cnt),k)

@cache
def solves_c(cnt,k):
    n=sum(cnt); f=cnt[-1]
    if n<=k:return True
    if k==0:return False
    if n<=2*k and f<=k:return True
    if k>=3 and (n<=6 and f<=5 or n<=7 and f<=3):return True
    if n==k+1 and f>=4:return True
    for b in A75.subs(cnt):
        m=sum(b)
        if 0<m<=3 and (m==1 or (m==2 and b[-1]<2) or (m==3 and A75.inter(b)==0)):
            if solves(A75.minus(cnt,b),k-1):return True
    mx=max((sum(b) for b in A75.subs(cnt) if not solves(A75.minus(cnt,b),k-1)), default=0)
    return sum(x*w for x,w in zip(cnt,A75.WGT))>19*mx

def verify_twelve_targets():
    cs={A75.canonical(c) for c in A75.comps(12,7)}
    assert len(cs)==3393
    filtered=[c for c in cs if sum(need(c))<=7]
    assert len(filtered)==1678 and max(c[-1] for c in filtered)<=6
    residual=sorted(c for c in filtered if not solves(c,4))
    assert len(residual)==38
    raw=zlib.decompress(base64.b64decode(Path(A75.__file__).with_name(
        "order26_final_farkas_agent75.b64").read_text()))
    assert hashlib.sha256(raw).hexdigest()=="06ca649a4e6762a642423b5afe09af757fd3df25c03dc6b46259c327dbec72c7"
    certs={tuple(c):v for c,v in json.loads(raw)}
    assert len(certs)==112 and set(residual)<=set(certs)
    ncols=0
    for c in residual:
        # A zero-coverage non-target arithmetic row is admissible in the
        # old relaxation. Add it to the 7 actual non-target rows to satisfy
        # the old equality 8; it changes no incidence constraints.
        assert not A75.solves(c,3)
        B,rhs,n=A75.matrix(c)
        witness=certs[c]
        assert n>0 and witness and len({i for i,v in witness})==len(witness)
        assert all(type(i) is int and type(v) is int and 0<=i<len(B) and v>0
                   for i,v in witness)
        assert sum(v*rhs[i] for i,v in witness)<0,c
        assert all(sum(v*B[i][j] for i,v in witness)>=0 for j in range(n)),c
        ncols+=n
    print("PASS 3393 profiles, 1678 after recoloring, 38 inherited exact contradictions;",
          ncols,"columns; no endpoint",flush=True)

def verify_samples():
    # For a uniform red r-set and blue s-set of a minimum-degree neighborhood,
    # use exact expected red/blue deficiency bounds. Nonnegative linear weights
    # are >=1 at every repair failure and have expectation <1.
    samples=[(8,4,18,3,3,Q(1,3),Q(2,3)),
             (9,4,10,1,0,Q(1,17),Q(1,34)),
             (10,4,11,1,0,Q(1,14),Q(0)),
             (11,4,14,1,0,Q(0),Q(0)),
             (10,5,18,1,0,Q(1,10),Q(0)),
             (11,5,14,1,0,Q(0),Q(0))]
    for d,l,e,r,s,al,be in samples:
        K=7-r-s
        def prob(k):
            a=Q(C(d-l,k),C(d,k))
            b=Q(d-r-s,d)*Q(C(d-1-l,k),C(d-1,k)) if r+s<d else Q(0)
            return a,b
        ar,br=prob(r); az,bz=prob(s)
        X=(M-1-d)*ar+d*br
        Y=e if not s else min(e,M-1-d)*az+max(0,e-(M-1-d))*bz
        assert al>=0 and be>=0 and al*X+be*Y<1
        for x in range(M-r-s+1):
            for y in range(min(e,M-r-s)+1):
                if repair(d,l,r,s,x,y)>K:
                    assert al*x+be*y>=1,(d,l,e,r,s,x,y)
        print("PASS sample",d,l,e,r,s,str(al*X+be*Y),flush=True)

def verify_scan():
    result=scan(25,7,10)
    if "closed" not in result:
        for branch in result["branches"]:
            if branch["t"]==3 and "closed" not in branch:
                assert branch["M"]==22 and branch["g"]==4
                assert branch["d0"]>=2 and branch["s"]>=1
                assert set(map(tuple,branch["rows"]))<=ROWS, branch
            elif branch["t"]<=2:
                assert "closed" in branch, branch
        assert result["global_pair_lower"]>=1
    print("PASS actual-order reduction",json.dumps(result),flush=True)

if __name__=="__main__":
    verify_caps()
    verify_samples()
    verify_twelve_targets()
    verify_scan()

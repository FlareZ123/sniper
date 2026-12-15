"""Exact separator-relaxation feasibility for the residual R6 configuration.

No atom-existence claim: these are witnesses for necessary degree/endpoint
conditions only. Run with --lean OUTPUT to generate the finite Lean checker.
"""
from fractions import Fraction as F
from itertools import product
from math import lcm
from collections import Counter
from pathlib import Path
import argparse
import numpy as np

E=(4,5,6,8)
U=(7,9,10,11,12,13,14,15)
def hit(w,g): return (w&g).bit_count()%2
W=[tuple((-1)**hit(w,g) for g in U) for w in range(16)]
masks=[sum(hit(w,g)<<i for i,g in enumerate(U)) for w in range(16)]
def monoms(d):
    return [z for z in product(range(d+1),repeat=3) if sum(z)<=d] if d>=0 else []
def sign(w,a,b,c,d):
    return (-1)**sum(hit(w,g)*k for g,k in zip(E,(a,b,c,d)))
def grid():
    for b,c,d in product(range(4),repeat=3):
        delta=c-b-2*d
        for a in range(2):
            if delta in (-2,-4) and a!=((1+delta//2)%2): continue
            yield a,b,c,d
G=list(grid())
assert len(G)==112
def matrix(degrees,r):
    cols=[(w,z) for w,d in enumerate(degrees) for z in monoms(d)]
    A=[[sign(w,a,b,c,d)*b**z[0]*c**z[1]*d**z[2] for w,z in cols] for a,b,c,d in G]
    y=[1 if row==(0,0,0,0) else (-1)**((r+1)%2) if row==(1,3,3,3) else 0 for row in G]
    return cols,A,y
def solve(rows,rhs):
    basis={}
    for rr,bb in zip(rows,rhs):
        r={j:F(v) for j,v in enumerate(rr) if v}; v=F(bb)
        while r:
            j=min(r); a=r[j]
            if j not in basis:
                basis[j]=(r,v); break
            b,u=basis[j]; f=a/b[j]
            for k,x in b.items():
                r[k]=r.get(k,0)-f*x
                if not r[k]: del r[k]
            v-=f*u
        else:
            assert not v, "inconsistent system"
    x={}
    for j,(r,v) in sorted(basis.items(),reverse=True):
        z=(v-sum(a*x.get(k,0) for k,a in r.items() if k!=j))/r[j]
        if z: x[j]=z
    D=lcm(*(v.denominator for v in x.values()))
    cs=[int(x.get(i,0)*D) for i in range(len(rows[0]))]
    # Independent integer multiplication verifies the actual witness.
    assert all(sum(a*b for a,b in zip(row,cs))==D*y for row,y in zip(rows,rhs))
    return D,cs
def balanced():
    seen=set(); certs=[]
    # match the locally checked lexicographic bit-vector orbit order
    for bits in product((0,1),repeat=8):
        q=sum(b<<i for i,b in enumerate(bits))
        if q in seen: continue
        orb={q^m for m in masks}; assert len(orb)==16
        seen.update(orb)
        q=min(orb,key=lambda x:(x.bit_count(),tuple((x>>i)&1 for i in range(8))))
        _,A,y=matrix([5-(q^m).bit_count() for m in masks],q.bit_count())
        D,cs=solve(A,y); assert D in (192,384,576)
        certs.append((q,D,cs))
    assert len(certs)==16 and len(seen)==256
    print("balanced:",len(certs),"orbits; denominators",dict(Counter(d for _,d,_ in certs)),flush=True)
    return certs
def unbalanced():
    # If max Walsh <= 6, inverse Walsh and zero mean imply |s_g| <= 6.
    # All s_g are odd, so these are the only possible signed entries.
    vals=(-5,-3,-1,1,3,5)
    ww=np.array(W,dtype=np.int16)
    a=np.array(list(product(vals,repeat=8)),dtype=np.int16)
    good=np.flatnonzero((a@ww.T).max(axis=1)<=6)
    assert len(good)==2208
    seen=set(); cnt=Counter()
    for i in good:
        s=tuple(map(int,a[i]))
        if s in seen: continue
        orb={tuple(x*y for x,y in zip(s,row)) for row in W}
        assert len(orb)==16
        seen.update(orb)
        s=min(orb)
        S=[sum(x*y for x,y in zip(s,row)) for row in W]
        assert max(S)<=6 and sum(S)==0 and all(x%2==0 for x in S)
        _,A,y=matrix([1+x//2 for x in S],(8-sum(s))//2)
        D,cs=solve(A,y)
        n=D
        for ell in (2,3,5,7):
            while n%ell==0: n//=ell
        assert n==1, ("bad denominator",s,D)
        cnt[D]+=1
    assert len(seen)==2208 and sum(cnt.values())==138
    print("max degree <=4:",len(seen),"signed profiles; 138 orbits;",dict(sorted(cnt.items())),flush=True)
def lean_file(certs,out):
    base=Path(__file__).with_name("R6Separator44.lean.in").read_text()
    decl=[]
    for i,(q,D,cs) in enumerate(certs):
        decl.append(f"def cert{i} : Cert := {{ q := {q}, den := {D}, cs := {cs} }}")
    decl.extend(f"theorem check{i} : certOK cert{i} = true := by decide" for i in range(16))
    decl.append("def certificates : List Cert := ["+",".join(f"cert{i}" for i in range(16))+"]")
    decl.extend(f"#print axioms check{i}" for i in range(16))
    assert base.count("-- CERTIFICATE DATA")==1
    Path(out).write_text(base.replace("-- CERTIFICATE DATA","\n".join(decl)))
if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--lean"); ap.add_argument("--balanced-only",action="store_true")
    args=ap.parse_args()
    certs=balanced()
    if args.lean: lean_file(certs,args.lean)
    if not args.balanced_only: unbalanced()

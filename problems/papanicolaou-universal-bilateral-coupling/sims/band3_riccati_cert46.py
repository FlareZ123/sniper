#!/usr/bin/env python3
"""Exact finite polynomial certificates for the bandwidth-three Riccati theorem.

No CAS or numerical arithmetic is required. Running this file proves the three
polynomial identities coefficient by coefficient over Q (and hence over C).
The optional --emit-lean argument emits the explicit integer identity data;
full Lean normalization of this large data is not asserted.
"""
import argparse
from fractions import Fraction
from functools import lru_cache
from math import gcd, lcm

FREQ = (-3, -2, -1, 1, 2, 3)
D = 12
JMAX = 19
ZERO = (0,) * 6

def addterm(p, m, c):
    if c:
        z = p.get(m, 0) + c
        if z:
            p[m] = z
        else:
            p.pop(m, None)

@lru_cache(None)
def compositions(total, n):
    if n == 1:
        return ((total,),)
    return tuple((i,) + r for i in range(total+1)
                 for r in compositions(total-i,n-1))

@lru_cache(None)
def weight(m):
    return sum(a*b for a,b in zip(m,FREQ))

@lru_cache(None)
def symmetric_monomials(degree):
    return tuple(m for d in range(degree+1) for m in compositions(d,6)
                 if weight(m) == 0 and m <= m[::-1])

def enc(m):
    assert all(0 <= a < 16 for a in m)
    return sum(a << (4*i) for i,a in enumerate(m))

def dec(k):
    return tuple((k >> (4*i)) & 15 for i in range(6))

@lru_cache(None)
def encoded_weight(k):
    return weight(dec(k))

def riccati_means():
    # The monomial code is base 16. The maximal degree of w_j is floor((j+1)/2)
    # <= 10 for j<=19, so addition of codes in convolution never carries.
    w = [{}, {1 << (4*i): -1 for i in range(6)}]
    assert JMAX < 31
    for j in range(1,JMAX):
        nxt = {}
        for m,c in w[j].items():
            addterm(nxt,m,-encoded_weight(m)*c)
        for a in range(1,j//2+1):
            b = j-a
            factor = 1 if a == b else 2
            for m,c in w[a].items():
                for n,d in w[b].items():
                    addterm(nxt,m+n,-factor*c*d)
        assert all(sum(dec(m)) <= (j+2)//2 for m in nxt)
        w.append(nxt)
    means = {j:{dec(m):c for m,c in w[j].items() if encoded_weight(m)==0}
             for j in range(3,JMAX+1,2)}
    for j,p in means.items():
        assert all(p.get(m[::-1],0)==c for m,c in p.items()), j
    return means

def macaulay_rows(means):
    mons = symmetric_monomials(D)
    monid = {m:i for i,m in enumerate(mons)}
    rows = []
    for j,p in means.items():
        deg=max(map(sum,p))
        for t in symmetric_monomials(D-deg):
            row={}
            for s in sorted({t,t[::-1]}):
                for m,c in p.items():
                    z=tuple(a+b for a,b in zip(m,s))
                    if z<=z[::-1]:
                        addterm(row,monid[z],c)
            rows.append((j,t,row))
    return mons,monid,rows

def integer_basis(rows):
    # Sparse fraction-free elimination. Every pivot records its exact linear
    # dependence on earlier rows: new=(a*old-v*pivot)/g.
    piv={}
    for i,(_,_,r) in enumerate(rows):
        v=dict(r)
        steps=[]
        while v:
            lead=max(v)
            val=v[lead]
            if lead not in piv:
                g=gcd(*v.values())
                if val<0:g=-g
                v={k:c//g for k,c in v.items()}
                piv[lead]=(v,i,steps,g)
                break
            pv=piv[lead][0]
            a=pv[lead]
            common=gcd(a,val)
            a//=common
            val//=common
            if a!=1:v={k:c*a for k,c in v.items()}
            for k,c in pv.items():
                addterm(v,k,-val*c)
            g=1
            if v:
                g=gcd(*v.values())
                if v[max(v)]<0:g=-g
                v={k:c//g for k,c in v.items()}
            steps.append((lead,a,val,g))
    return piv

def certificate(target,rows,piv):
    v={k:Fraction(c) for k,c in target.items()}
    coeff={}
    while v:
        lead=max(v)
        val=v[lead]
        if lead not in piv:
            raise AssertionError("target not in exact row span")
        pv=piv[lead][0]
        c=val/pv[lead]
        addterm(coeff,lead,c)
        for k,r in pv.items():
            addterm(v,k,-c*r)
    orig={}
    for lead,(pv,i,steps,finalg) in sorted(piv.items(),
                                          key=lambda x:x[1][1],reverse=True):
        c=coeff.pop(lead,0)
        if not c:continue
        c/=finalg
        for oldlead,a,val,g in reversed(steps):
            addterm(coeff,oldlead,-c*val/g)
            c=c*a/g
        addterm(orig,i,c)
    assert not coeff
    check={}
    for i,c in orig.items():
        for k,a in rows[i][2].items():
            addterm(check,k,c*a)
    assert check==target
    den=lcm(*(x.denominator for x in orig.values()))
    return den,{i:int(x*den) for i,x in orig.items()}

def build():
    means=riccati_means()
    mons,monid,rows=macaulay_rows(means)
    piv=integer_basis(rows)
    print("basis columns",len(mons),"rows",len(rows),"rank",len(piv))
    out=[]
    for q,r in ((1,4),(2,4),(3,3)):
        t=[0]*6
        t[3-q]=t[2+q]=r
        t=tuple(t)
        den,coeff=certificate({monid[t]:1},rows,piv)
        mults=[]
        full={}
        for i,c in sorted(coeff.items()):
            j,m,_=rows[i]
            for s in sorted({m,m[::-1]}):
                mults.append((j,s,c))
                for n,d in means[j].items():
                    z=tuple(a+b for a,b in zip(s,n))
                    addterm(full,z,c*d)
        # Second, independent replay of the FULL integer polynomial identity.
        # This checks also the reflected coefficients and all cancellations.
        assert den>0 and full=={t:den}
        print("pair",q,"power",r,"rows",len(coeff),"expanded multipliers",
              len(mults),"denominator digits",len(str(den)),"EXACT PASS")
        out.append((q,t,den,mults))
    return means,out

def emit_lean(path,means,certs):
    # The optional Lean file checks the integer polynomial identities, not the
    # analytic argument. Coefficients of H_j come from the explicit recurrence
    # above; base-16 encoding is injective throughout the degree<=12 identities.
    with open(path,"w",encoding="utf-8") as f:
        f.write("""import Std
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
namespace LaurentBand3
abbrev Term := Nat × Int
abbrev Poly := List Term
def normBits : Nat → Nat → Poly → Poly
  | 0, base, p =>
    let c := p.foldl (fun s t => s+t.2) (0:Int)
    if c=0 then [] else [(base,c)]
  | n+1, base, p =>
    if p.isEmpty then [] else
    let mid := base + 2^n
    normBits n base (p.filter (fun t => t.1 < mid)) ++
    normBits n mid (p.filter (fun t => mid ≤ t.1))
def timesTerm (t : Term) (p : Poly) : Poly :=
  p.map fun u => (t.1+u.1,t.2*u.2)
""")
        for j,p in means.items():
            terms=",".join(f"({enc(m)},{c})" for m,c in sorted(p.items()))
            f.write(f"def H{j} : Poly := [{terms}]\n")
        f.write("def h : Nat → Poly\n")
        for j in means:
            f.write(f"  | {j} => H{j}\n")
        f.write("  | _ => []\n")
        for q,t,den,mults in certs:
            terms=",".join(f"({j},({enc(m)},{c}))" for j,m,c in mults)
            f.write(f"def cert{q} : List (Nat × Term) := [{terms}]\n")
            f.write(f"theorem certificate{q} : normBits 24 0 "
                    f"(cert{q}.flatMap fun t => timesTerm t.2 (h t.1)) "
                    f"= [({enc(t)},{den})] := by decide\n")
            f.write(f"#print axioms certificate{q}\n")
        f.write("end LaurentBand3\n")

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--emit-lean")
    args=ap.parse_args()
    means,certs=build()
    if args.emit_lean:
        emit_lean(args.emit_lean,means,certs)

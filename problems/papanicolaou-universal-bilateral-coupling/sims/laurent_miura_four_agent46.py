#!/usr/bin/env python3
"""Complete shortest-even-return-four Miura stratum, no frequency cutoff.

Enumerate signed minors of return rows (4,4,4)/(4,4,6), excluding all
length-two returns. Recompute H_j(V) via a downward-closed exact coefficient
recurrence for V=delta W-W^2; cross-check independent mean-density formulas
through H9. Degree-adapted rational torus coordinates keep the first mean
homogeneous in the two shape coordinates and the next mean linear in scale.
Each certificate is a directly checked integer identity in these coordinates.
"""
import argparse
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations,product
from math import gcd,lcm,factorial
from pathlib import Path
import json
import laurent_short_returns13 as core
import laurent_miura_agent46 as miura
from laurent_toric_agent46 import coords,transform
Z=(0,0,0,0)


def census():
    r=[m for m in core.rows(4) if max(m)<4]
    nxt=[m for m in core.rows(6) if max(m)<6]
    a=set()
    for u,v in combinations(r,2):
        for w in r+nxt:
            s=core.canon(core.cross3(u,v,w))
            if s is not None:a.add(s)
    S=sorted(s for s in a if not any(core.dot(s,m)==0 for m in core.rows(2))
             and any(core.dot(s,m)==0 for m in r))
    assert len(S)==226
    return S


def fast_means(S,N=9):
    @lru_cache(None)
    def C(j,m):
        d=sum(m)
        if d==0 or d>j+1 or j==0:return 0
        if j==1:
            if d==1:return -core.dot(S,m)
            if d==2:return 1 if 2 in m else 2
            return 0
        v=-core.dot(S,m)*C(j-1,m)
        for a in range(1,j-1):
            b=j-1-a
            for u in product(*(range(t+1) for t in m)):
                k=sum(u)
                if k==0 or k==d or k>a+1 or d-k>b+1:continue
                x=C(a,u)
                if x:v-=x*C(b,tuple(t-z for t,z in zip(m,u)))
        return v
    H=[{} for _ in range(N+1)]
    for d in range(2,N+2,2):
        for m in core.rows(d):
            if core.dot(S,m):continue
            for j in range(max(1,d-1),N+1,2):
                v=C(j,m)
                if v:H[j][m]=v
    return H


def density9(S):
    # 240 times coefficient divided by multinomial; no degree-two returns.
    H={}
    for d in (4,6,8,10):
        for m in core.rows(d):
            if core.dot(S,m):continue
            c=factorial(d)
            for k in m:c//=factorial(k)
            q2,q3,q4,q6=[sum(a*s**k for a,s in zip(m,S)) for k in (2,3,4,6)]
            v=c*{4:5*(72*q3*q3-29*q2*q2*q2+138*q2*q4-232*q6),
                 6:4*(119*q2*q2+14*q4),8:-1800*q2,10:3360}[d]
            assert v%240==0,(S,m)
            if v:H[m]=v//240
    return H


def inputs(S):
    H=fast_means(S)
    assert H[:8]==miura.small_means(S) and H[9]==density9(S),S
    F=[{(1,1,1,1):1,Z:-1}]
    for h in H:
        if not h:continue
        assert len({t[:3] for t in h})==len(h)
        m=tuple(min(t[i] for t in h) for i in range(3));d=gcd(*h.values())
        F.append({tuple(t[i]-m[i] for i in range(3))+(0,):v//d for t,v in h.items()})
    return F


def compress(S,P):
    # Degree functional on the specialized exponents; recover the fourth
    # exponent from the frequency-zero relation. The differences have even
    # integral degree. Choose zero-degree basis vectors first, prioritizing
    # shortest-return differences, then a rational vector of degree two.
    def deg(v):return sum(Q(S[-1]-s,S[-1])*a for s,a in zip(S[:3],v[:3]))
    diffs=[]
    for p in P:
        ds={min(tuple(x-y for x,y in zip(a,b)),tuple(y-x for x,y in zip(a,b)))
            for a,b in combinations(p,2)}
        diffs.append(sorted(ds,key=lambda v:(sum(map(abs,v)),max(map(abs,v)),v)))
    all_d=[x for ds in diffs for x in ds]
    assert all(deg(v).denominator==1 and deg(v)%2==0 for v in all_d)
    e=next((tuple(Q(2,deg(v))*a for a in v) for v in all_d if deg(v)),None)
    basis=[]
    for v in all_d:
        u=tuple(Q(a)-deg(v)/2*b for a,b in zip(v,e)) if e is not None else tuple(map(Q,v))
        if coords(basis,u) is None:basis.append(u)
        if len(basis)==2:break
    if e is not None:basis.append(e)
    den=[1]*len(basis);anchors=[];rep=[]
    for p in P:
        anchor=min(p);anchors.append(anchor);d={}
        for m in p:
            c=coords(basis,tuple(a-b for a,b in zip(m,anchor)))
            assert c is not None
            den=[lcm(x,y.denominator) for x,y in zip(den,c)];d[m]=c
        rep.append(d)
    shifts=[];mapping=[]
    for p,d in zip(P,rep):
        e1={m:tuple(int(c*k) for c,k in zip(v,den)) for m,v in d.items()}
        shift=tuple(min(v[j] for v in e1.values()) for j in range(len(basis)));shifts.append(shift)
        mapping.append({m:tuple(x-y for x,y in zip(v,shift))+(0,)*(4-len(basis)) for m,v in e1.items()})
    B=[tuple(x/d for x in b) for b,d in zip(basis,den)]
    D=lcm(*(x.denominator for b in B for x in b)) if B else 1
    B=[tuple(int(D*x) for x in b) for b in B]
    T=dict(den=D,basis=B,anchors=anchors,shifts=shifts,
           mapping=[[[*m,*v] for m,v in sorted(mp.items())] for mp in mapping])
    return transform([{(1,1,1,1):1,Z:-1}]+P,T),T


def generate(s):
    F=inputs(s);R,T=compress(s,F[1:]);core.key=lambda t:(t[0],t[2],t[1],t[3])
    C=core.find_certificate(R)
    if C is None:raise RuntimeError(f'No H9 certificate: {s}')
    D=lcm(*(Q(v).denominator for g in C for v in g.values()))
    C=[{k:int(v*D) for k,v in g.items()} for g in C]
    assert core.check(R,C,D),s
    return dict(S=list(s),D=D,C=[[[*k,v] for k,v in sorted(g.items())] for g in C],transform=T)


def readcert(x):
    s=tuple(x['S']);F=inputs(s);R=transform(F,x['transform'])
    C=[{tuple(row[:4]):row[4] for row in g} for g in x['C']]
    assert all(len(g)==len(c) for g,c in zip(x['C'],C))
    assert core.check(R,C,x['D']),s
    return F,R,C


def verify(data):
    assert [tuple(x['S']) for x in data]==census()
    for x in data:readcert(x)
    return len(data)


def emit_lean(data,directory,batch):
    base=Path(__file__).with_name('LaurentMiura46.lean').read_text()+'\n'+Path(__file__).with_name('LaurentMiuraFour46.lean').read_text()
    base+='\nopen LaurentMiura46 LaurentMiuraFour46\n#print axioms density9_identity\n#print axioms degree4_weight\n#print axioms degree6_weight\n'
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'Census.lean').write_text(base+f'theorem support_census : census4 = {[x["S"] for x in data]} := by native_decide\n#print axioms support_census\n')
    for j in range(0,len(data),batch):
        out=[base]
        for i in range(j,min(j+batch,len(data))):
            x=data[i];F,R,C=readcert(x);T=x['transform'];rows=[]
            for a,s,mp in zip(T['anchors'],T['shifts'],T['mapping']):
                mapping={tuple(t[:4]):tuple(t[4:]) for t in mp}
                rows.append(f'({miura.pack(a)},{list(s)},['+','.join(f'({miura.pack(m)},{miura.pack(mapping[m])})' for m in sorted(mapping,key=miura.pack))+'])')
            assert all(all(a+b<64 for a,b in zip(u,v)) for f,c in zip(R,C) for u in f for v in c)
            out.append(f'def f{i} : List Poly := ['+','.join(miura.poly(p) for p in F)+']\n')
            out.append(f'def r{i} : List Poly := ['+','.join(miura.poly(p) for p in R)+']\n')
            out.append(f'def c{i} : List Poly := ['+','.join(miura.poly(p) for p in C)+']\n')
            out.append(f'def tr{i} : List Row := ['+','.join(rows)+']\n')
            out.append(f'theorem coeff_{i} : fourInputs {x["S"]} = f{i} := by decide\n')
            out.append(f'theorem map_{i} : transformAll {T["den"]} {[list(b) for b in T["basis"]]} f{i} r{i} tr{i} = true := by decide\n')
            out.append(f'theorem id_{i} : explicitIdentity r{i} c{i} {x["D"]} = true := by decide\n')
            out.append(f'#print axioms coeff_{i}\n#print axioms map_{i}\n#print axioms id_{i}\n')
        (directory/f'Batch{j:04d}.lean').write_text(''.join(out))


def main():
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path);p.add_argument('--verify',type=Path)
    p.add_argument('--lean-dir',type=Path);p.add_argument('--batch',type=int,default=25);a=p.parse_args()
    assert a.batch>0
    data=json.loads(a.verify.read_text()) if a.verify else [generate(s) for s in census()]
    print('All',verify(data),'exact H9 integer identities and degree-adapted coordinate maps verified.')
    if a.output:a.output.write_text(json.dumps(data,separators=(',',':'))+'\n')
    if a.lean_dir:emit_lean(data,a.lean_dir,a.batch)


if __name__=='__main__':main()

#!/usr/bin/env python3
"""Exact all-frequency four-term return strata via rational torus coordinates.

Uses the Agent 13 exact recurrence and tracked polynomial certificates. No
frequency cutoff. Each certificate has an independently checked monomial
coordinate map, then a literal integer Nullstellensatz identity. Optional Lean
batch output checks the coordinate map/no-carry/identity by ordinary decide,
and independently recomputes the finite census and coefficient polynomials
using native_decide (compiler trust). See the companion manuscript.
"""
import argparse
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction as Q
from itertools import combinations
from math import gcd,isqrt,lcm
import json
from pathlib import Path
import laurent_short_returns13 as core
Z=(0,0,0,0)


def census(L):
    r=[m for m in core.rows(L) if max(m)<L]
    nxt=[m for m in core.rows(L+1) if max(m)<L+1]
    raw=set(); quad=set()
    for u,v in combinations(r,2):
        for w in r+nxt:
            s=core.canon(core.cross3(u,v,w))
            if s is not None:raw.add(s)
        h=tuple(b-a for a,b in zip(u,v))
        if 0 in h:continue  # Vandermonde: a nonzero equal-Q direction uses all four coordinates
        for i,j in combinations(range(4),2):
            d=u[i]*v[j]-u[j]*v[i]
            if d:break
        else:raise AssertionError((u,v))
        k,l=[t for t in range(4) if t not in (i,j)]
        def kernel(a):
            x=[0]*4;x[a]=d
            x[i]=u[j]*v[a]-v[j]*u[a];x[j]=v[i]*u[a]-u[i]*v[a]
            assert core.dot(x,u)==core.dot(x,v)==0
            return tuple(x)
        x,y=kernel(k),kernel(l)
        a=core.dot(h,tuple(t*t for t in x))
        b=2*core.dot(h,tuple(t*z for t,z in zip(x,y)))
        c=core.dot(h,tuple(z*z for z in y))
        assert (a,b,c)!=(0,0,0),(u,v,x,y)
        roots=[]
        if a==0:
            roots.append((1,0))
            if b:roots.append((-c,b))
        else:
            disc=b*b-4*a*c
            if disc>=0 and isqrt(disc)**2==disc:
                q=isqrt(disc);roots=[(-b+q,2*a),(-b-q,2*a)]
        for p,q in roots:
            s=core.canon(tuple(p*t+q*z for t,z in zip(x,y)))
            if s is not None:quad.add(s)
    shorter=[m for n in range(1,L) for m in core.rows(n)]
    def valid(s):
        return not any(core.dot(s,m)==0 for m in shorter) and any(core.dot(s,m)==0 for m in r)
    a={s for s in raw if valid(s)};b={s for s in quad if valid(s)}
    return sorted(a|b),sorted(a),sorted(b)


def coords(basis,t):
    r=len(basis)
    if not r:return () if not any(t) else None
    m=[[Q(v[i]) for v in basis]+[Q(t[i])] for i in range(len(t))]
    for j in range(r):
        p=next((k for k in range(j,len(m)) if m[k][j]),None)
        if p is None:return None
        m[j],m[p]=m[p],m[j]
        d=m[j][j];m[j]=[x/d for x in m[j]]
        for i in range(len(m)):
            if i==j:continue
            d=m[i][j]
            if d:m[i]=[x-d*y for x,y in zip(m[i],m[j])]
    if any(any(row) for row in m[r:]):return None
    return tuple(row[-1] for row in m[:r])


def compress(P):
    # Only within-polynomial exponent differences matter: remove a separate
    # invertible monomial from each mean before changing coordinates.
    differences={min(tuple(x-y for x,y in zip(a,b)),tuple(y-x for x,y in zip(a,b)))
                 for p in P for a,b in combinations(p,2)}
    basis=[]
    for t in sorted(differences,key=lambda t:(sum(map(abs,t)),max(map(abs,t)),t)):
        if coords(basis,t) is None:basis.append(t)
        if len(basis)==3:break
    rep=[];den=[1]*len(basis);anchors=[]
    for p in P:
        anchor=min(p);anchors.append(anchor);d={}
        for m in p:
            c=coords(basis,tuple(x-y for x,y in zip(m,anchor)))
            assert c is not None
            den=[lcm(x,y.denominator) for x,y in zip(den,c)]
            d[m]=c
        rep.append(d)
    shifts=[];mapping=[]
    for p,d in zip(P,rep):
        e={m:tuple(int(c*k) for c,k in zip(t,den)) for m,t in d.items()}
        shift=tuple(min(t[j] for t in e.values()) for j in range(len(basis)))
        shifts.append(shift)
        mapping.append({m:tuple(x-y for x,y in zip(t,shift))+(0,)*(4-len(basis)) for m,t in e.items()})
    D=lcm(*den) if den else 1
    B=[tuple(x*(D//d) for x in b) for b,d in zip(basis,den)]
    T=dict(den=D,basis=B,anchors=anchors,shifts=shifts,
           mapping=[[[*m,*t] for m,t in sorted(mp.items())] for mp in mapping])
    return transform([{(1,1,1,1):1,Z:-1}]+P,T),T


def transform(F,T):
    # Independent verifier: all coefficients and supports must map, and every
    # coordinate equality is exact. No trust in rational basis search.
    D=T['den'];B=T['basis'];anchors=T['anchors'];shifts=T['shifts'];maps=T['mapping']
    assert isinstance(D,int) and D>0 and len(B)<=3
    assert all(len(b)==4 and all(isinstance(t,int) for t in b) for b in B)
    assert len(F)==len(anchors)+1==len(shifts)+1==len(maps)+1
    R=[F[0]]
    for p,anchor,shift,mp in zip(F[1:],anchors,shifts,maps):
        assert len(anchor)==4 and all(isinstance(t,int) for t in anchor) and tuple(anchor) in p
        assert len(shift)==len(B) and all(isinstance(t,int) for t in shift)
        assert all(len(row)==8 and all(isinstance(t,int) for t in row) for row in mp)
        mapping={tuple(row[:4]):tuple(row[4:]) for row in mp}
        assert len(mapping)==len(mp) and set(mapping)==set(p)
        assert len(set(mapping.values()))==len(p)
        for m,t in mapping.items():
            assert all(x>=0 for x in t) and not any(t[len(B):])
            assert all(D*(m[j]-anchor[j])==sum((t[i]+shift[i])*b[j] for i,b in enumerate(B)) for j in range(4))
        R.append({mapping[m]:v for m,v in p.items()})
    return R


def normalized_inputs(H,N):
    F=[{(1,1,1,1):1,Z:-1}]
    for h in H[:N+1]:
        if not h:continue
        assert len({t[:3] for t in h})==len(h)
        m=tuple(min(t[i] for t in h) for i in range(3));d=gcd(*h.values())
        F.append({tuple(t[i]-m[i] for i in range(3))+(0,):v//d for t,v in h.items()})
    return F


def generate(args):
    s,L,maxN=args
    core.key=lambda t:(t[0],t[2],t[1],t[3])
    H=core.means(s,maxN)
    for n in range(2*L+1,maxN+1,2):
        F=normalized_inputs(H,n);R,T=compress(F[1:]);C=core.find_certificate(R)
        if C is None:continue
        D=lcm(*(Q(v).denominator for p in C for v in p.values()))
        C=[{k:int(v*D) for k,v in p.items()} for p in C]
        assert core.check(R,C,D),s
        return dict(S=list(s),N=n,den=D,multipliers=[[[*k,v] for k,v in sorted(p.items())] for p in C],transform=T)
    raise RuntimeError(f'No certificate through H_{maxN}: {s}')


def readcert(z):
    s=tuple(z['S']);N=z['N']
    H=core.means(s,N)
    assert all(not h for j,h in enumerate(H) if j%2==0)
    F=normalized_inputs(H,N);R=transform(F,z['transform'])
    C=[{tuple(row[:4]):row[4] for row in p} for p in z['multipliers']]
    assert len(C)==len(R) and all(len(p)==len(c) for p,c in zip(z['multipliers'],C))
    assert core.check(R,C,z['den']),s
    return F,R,C


def verify(data,S,L,N):
    assert [tuple(z['S']) for z in data]==S
    for z in data:
        assert z['N'] in range(2*L+1,N+1,2)
        readcert(z)
    return Counter(z['N'] for z in data)


def packed(t):
    assert len(t)==4 and all(isinstance(a,int) and 0<=a<64 for a in t)
    return sum(a*64**i for i,a in enumerate(t))


def poly(p):
    return '['+','.join(f'({packed(k)},{v})' for k,v in sorted(p.items(),key=lambda x:packed(x[0])))+']'


def lean_batch(data,base,indices):
    s=[base,'\nopen LaurentFour46\n']
    for i in indices:
        z=data[i];S=z['S'];N=z['N'];F,R,C=readcert(z);T=z['transform'];rows=[]
        for anchor,shift,mp in zip(T['anchors'],T['shifts'],T['mapping']):
            mapping={tuple(t[:4]):tuple(t[4:]) for t in mp}
            rows.append(f'({packed(anchor)},{list(shift)},['+','.join(f'({packed(m)},{packed(mapping[m])})' for m in sorted(mapping,key=packed))+'])')
        assert all(all(a+b<64 for a,b in zip(u,v)) for f,c in zip(R,C) for u in f for v in c)
        s.append(f'def f{i} : List Poly := ['+','.join(poly(p) for p in F)+']\n')
        s.append(f'def r{i} : List Poly := ['+','.join(poly(p) for p in R)+']\n')
        s.append(f'def c{i} : List Poly := ['+','.join(poly(p) for p in C)+']\n')
        s.append(f'def tr{i} : List Row := ['+','.join(rows)+']\n')
        s.append(f'theorem coeff_{i} : inputs {S} {N} = f{i} := by native_decide\n#print axioms coeff_{i}\n')
        s.append(f'theorem map_{i} : transformAll {T["den"]} {[list(b) for b in T["basis"]]} f{i} r{i} tr{i} = true := by decide\n')
        s.append(f'theorem id_{i} : noCarry r{i} c{i} = true ∧ explicitIdentity r{i} c{i} {z["den"]} = true := by decide\n#print axioms map_{i}\n#print axioms id_{i}\n')
    return ''.join(s)


def emit_lean(data,rank,quad,L,directory,batch):
    base=Path(__file__).with_name('LaurentShortFour46.lean').read_text()+'\n'+Path(__file__).with_name('LaurentToric46.lean').read_text()
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'Census.lean').write_text(base+'\nopen LaurentFour46\n'+
        f'theorem support_census : rankCensus {L} = {[list(s) for s in rank]} := by native_decide\n#print axioms support_census\n'+
        f'theorem quadratic_census : quadraticCensus {L} = {[list(s) for s in quad]} := by native_decide\n#print axioms quadratic_census\n')
    for i in range(0,len(data),batch):
        (directory/f'Batch{i:05d}.lean').write_text(lean_batch(data,base,range(i,min(i+batch,len(data)))))


def main():
    p=argparse.ArgumentParser();p.add_argument('--length',type=int,default=5)
    p.add_argument('--max-index',type=int,default=17);p.add_argument('--jobs',type=int,default=1)
    p.add_argument('--output',type=Path);p.add_argument('--verify',type=Path)
    p.add_argument('--lean-dir',type=Path);p.add_argument('--batch',type=int,default=100)
    a=p.parse_args();L=a.length;N=a.max_index;assert L>=3 and N>=2*L+1 and N%2 and a.jobs>=1 and a.batch>=1
    S,rank,quad=census(L);print('Census:',len(S),'rank',len(rank),'quadratic',len(quad),'new',len(set(quad)-set(rank)),flush=True)
    if a.verify:data=json.loads(a.verify.read_text())
    else:
        args=[(s,L,N) for s in S]
        if a.jobs==1:data=[generate(x) for x in args]
        else:
            with ProcessPoolExecutor(max_workers=a.jobs) as ex:data=list(ex.map(generate,args,chunksize=8))
    count=verify(data,S,L,N)
    if L==5 and N==17:assert len(S)==1074 and len(rank)==1074 and len(quad)==6 and count=={11:12,13:1016,15:45,17:1}
    print('All',len(data),'integer identities and coordinate maps verified:',dict(sorted(count.items())),flush=True)
    if a.output:a.output.write_text(json.dumps(data,separators=(',',':'))+'\n')
    if a.lean_dir:emit_lean(data,rank,quad,L,a.lean_dir,a.batch)
if __name__=='__main__':main()

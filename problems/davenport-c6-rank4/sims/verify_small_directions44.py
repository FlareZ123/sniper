#!/usr/bin/env python3
"""Field-uniform exclusion of <=4 singleton projective directions.
Exact integer / Eisenstein / Laurent arithmetic, no finite-field enumeration.
The mathematical bridge and scope are in small-directions-agent44.md.
"""
from itertools import product, permutations, combinations, combinations_with_replacement
from collections import Counter
from functools import reduce
from math import gcd

GOOD=[tuple(4*r+i for i in t) for r in range(3) for t in combinations(range(4),3)]
GOOD += [(i,4+j,8+(i^j)) for i in range(4) for j in range(4)]
SUMS=[(tuple((t,4+(j^t),8+(k^t)) for t in range(4)),2)
      for j in range(4) for k in range(4)]
for y in range(3):
    x,z=(y+1)%3,(y+2)%3
    for d in range(1,4):
        def ell(t): return int(t!=0 and t!=d)
        for s in range(2):
            for k in range(4):
                i=next(i for i in range(4) if ell(i)==s)
                j=next(j for j in range(4) if ell(j)==(1^s^ell(k)))
                SUMS.append((((4*x+i,4*x+(i^d),4*y+k),
                              (4*z+j,4*z+(j^d),4*y+(k^d))),1))
PERMS=[]
for rp in permutations(range(3)):
    for lp0 in permutations((1,2,3)):
        lp=(0,)+lp0
        for a,b in product(range(4),repeat=2):
            tr=(a,b,a^b)
            PERMS.append(tuple(4*rp[r]+(lp[i]^tr[r])
                               for r in range(3) for i in range(4)))
assert len(set(PERMS))==576

def check_symmetries():
    def canonrow(ts):return tuple(sorted(tuple(sorted(t)) for t in ts))
    G={tuple(sorted(t)) for t in GOOD}; S={(canonrow(ts),b) for ts,b in SUMS}
    assert len(G)==28 and len(S)==88
    for p in PERMS:
        assert {tuple(sorted(p[i] for i in t)) for t in GOOD}==G
        assert {(canonrow(tuple(tuple(p[i] for i in t) for t in ts)),b)
                for ts,b in SUMS}==S

def canonical(p):
    d={};return tuple(d.setdefault(c,len(d)) for c in p)

def patterns(q,p=(),k=0):
    if len(p)==12:
        if k==q:yield p
        return
    r=len(p)//4
    for c in range(min(q-1,k)+1):
        if p[4*r:].count(c)<2:yield from patterns(q,p+(c,),max(k,c+1))

def representatives(q,expected):
    seen=set();reps=[]
    for p in patterns(q):
        if p in seen:continue
        orb={canonical(tuple(p[i] for i in perm)) for perm in PERMS}
        seen.update(orb);reps.append(p)
    assert len(seen)==expected
    return reps

def setup(pat,q):
    seen=set();vs=[];mv={}
    for r in range(3):
        for c in range(q):
            if c not in pat[4*r:4*r+4]:continue
            if c in seen:
                mv[(r,c)]=len(vs);vs.append((r,c))
            else:seen.add(c)
    n=len(vs);exps=[]
    for i,c in enumerate(pat):
        v=[0]*n
        if (i//4,c) in mv:v[mv[(i//4,c)]]=1
        exps.append(tuple(v))
    def term(t):
        return tuple(sorted(pat[i] for i in t)),tuple(sum(exps[i][j] for i in t) for j in range(n))
    fixed={};rels=[]
    for t in GOOD:
        c,e=term(t)
        if c in fixed:
            v=tuple(a-b for a,b in zip(e,fixed[c]))
            if any(v):rels.append(v)
        else:fixed[c]=e
    unknown=tuple(c for c in combinations_with_replacement(range(q),3) if c not in fixed)
    return n,term,fixed,rels,unknown

def torus(rels,n):
    # Eliminate multiplicative variables using only relations with exponent +/-1.
    # M maps each original scalar variable to a Laurent monomial of survivors.
    A=[list(r) for r in rels]; M=[[int(i==j) for j in range(n)] for i in range(n)]
    free=list(range(n))
    while True:
        piv=next(((i,j) for i,r in enumerate(A) for j in free if abs(r[j])==1),None)
        if piv is None:break
        i,j=piv;r=A.pop(i);u=r[j]
        for a in A+M:
            v=a[j]*u
            for k in range(n):a[k]-=v*r[k]
        free.remove(j)
    residual=sorted(set(tuple(r[j] for j in free) for r in A if any(r)))
    return len(free),[tuple(r[j] for j in free) for r in M],residual

def transform(e,M,d):return tuple(sum(a*b[j] for a,b in zip(e,M)) for j in range(d))

# Exact arithmetic in Z[w]/(w*w+w+1), w a primitive cube root.
Z=(0,0);ONE=(1,0);OMEGA=[ONE,(0,1),(-1,-1)]
def eadd(a,b):return (a[0]+b[0],a[1]+b[1])
def esub(a,b):return (a[0]-b[0],a[1]-b[1])
def emul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]-a[1]*b[1])
def norm(a):return a[0]**2-a[0]*a[1]+a[1]**2

def unit_part(g):
    if not g:return 1
    q=1
    for p in (2,3):
        while g%p==0:g//=p;q*=p
    return q

def eprimitive(row):
    q=unit_part(reduce(gcd,(abs(x) for a in row for x in a),0))
    return [(a//q,b//q) for a,b in row]

def elimination(A,n,zero,mul,sub,primitive,complexity):
    # Fraction-free row operations: valid after evaluation in ANY field.
    # primitive divides only by units (2,3 or Laurent monomials).
    A=[r[:] for r in A];i=0
    for j in range(n):
        cand=[k for k in range(i,len(A)) if A[k][j]!=zero]
        if not cand:continue
        k=min(cand,key=lambda k:complexity(A[k][j]));A[i],A[k]=A[k],A[i]
        u=A[i][j]
        for k in range(i+1,len(A)):
            v=A[k][j]
            if v!=zero:A[k]=primitive([sub(mul(u,a),mul(v,b)) for a,b in zip(A[k],A[i])])
        i+=1
    return [r[-1] for r in A if all(a==zero for a in r[:-1]) and r[-1]!=zero]

def build_rows(term,fixed,unknown,mon,constant,zero,add,sub):
    A=[]
    for ts,b in SUMS:
        row=[zero]*len(unknown)+[constant(b)]
        for t in ts:
            c,e=term(t)
            if c in fixed:row[-1]=sub(row[-1],mon(tuple(a-b for a,b in zip(e,fixed[c]))))
            else:
                j=unknown.index(c);row[j]=add(row[j],mon(e))
        A.append(row)
    return A

def torsion_check(term,fixed,unknown,M,d):
    assert d==1
    counts=Counter()
    for k in range(3):
        mon=lambda e: OMEGA[(k*transform(e,M,d)[0])%3]
        A=build_rows(term,fixed,unknown,mon,lambda x:(x,0),Z,eadd,esub)
        ws=elimination(A,len(unknown),Z,emul,esub,eprimitive,norm)
        g=reduce(gcd,map(norm,ws),0)
        assert g and g==unit_part(g),(M,k,g,ws)
        counts[g]+=1
    return counts

# Sparse Laurent polynomials, with integer coefficients.
# Dicts are immutable by convention: every operation returns a new dict.
def ladd(a,b):
    c=a.copy()
    for x,v in b.items():
        c[x]=c.get(x,0)+v
        if not c[x]:del c[x]
    return c

def lsub(a,b):return ladd(a,{x:-v for x,v in b.items()})
def lmul(a,b):
    c={}
    for x,v in a.items():
        for y,w in b.items():
            z=tuple(i+j for i,j in zip(x,y));c[z]=c.get(z,0)+v*w
    return {x:v for x,v in c.items() if v}

def lprimitive(row,d):
    support=[e for a in row for e in a]
    if not support:return row
    mins=tuple(min(e[j] for e in support) for j in range(d))
    q=unit_part(reduce(gcd,(abs(v) for a in row for v in a.values()),0))
    return [{tuple(x-y for x,y in zip(e,mins)):v//q for e,v in a.items()} for a in row]

def lcomplex(a):return (len(a),sum(sum(abs(x) for x in e)+abs(v) for e,v in a.items()))
def lshift(a,d):return {tuple(e[j]-min(x[j] for x in a) for j in range(d)):v for e,v in a.items()}

def free_check(term,fixed,unknown,M,d):
    mon=lambda e:{transform(e,M,d):1}
    A=build_rows(term,fixed,unknown,mon,lambda x:{(0,)*d:x},{},ladd,lsub)
    ws=elimination(A,len(unknown),{},lmul,lsub,lambda r:lprimitive(r,d),lcomplex)
    # Contradiction if a polynomial witness is a nonzero unit monomial;
    # also compare monomial-normalized witnesses, allowing either sign.
    def unit_monomial(w):
        return len(w)==1 and (v:=abs(next(iter(w.values()))))==unit_part(v)
    if any(unit_monomial(w) for w in ws):return 'monomial'
    W=[lshift(w,d) for w in ws]
    for a,b in combinations(W,2):
        if unit_monomial(lsub(a,b)) or unit_monomial(ladd(a,b)):return 'difference'
    raise AssertionError((M,d,ws))

def main():
    check_symmetries()
    for q,total,reps_expected in ((3,26136,85),(4,327546,725)):
        reps=representatives(q,total);assert len(reps)==reps_expected
        tor=Counter();fr=Counter();nd=Counter()
        for pat in reps:
            n,term,fixed,rels,unknown=setup(pat,q)
            d,M,res=torus(rels,n)
            if res:
                assert d==1 and all(r[0]%3==0 for r in res) and any(abs(r[0])==3 for r in res),(pat,res)
                tor.update(torsion_check(term,fixed,unknown,M,d))
            else:
                assert d in (1,2)
                fr[free_check(term,fixed,unknown,M,d)]+=1;nd[d]+=1
        print('directions',q,'patterns',total,'orbits',len(reps),'norm-gcd',dict(tor),
              'free-dim',dict(nd),'free-witness',dict(fr),flush=True)
        assert sum(tor.values())//3+sum(fr.values())==reps_expected
        if q==3:assert tor=={1:222,4:30} and sum(fr.values())==1
        if q==4:assert tor=={1:2073,4:18} and nd=={1:27,2:1}
    print('PASS: all three/four-direction systems excluded in characteristic !=2,3')
if __name__=='__main__':main()

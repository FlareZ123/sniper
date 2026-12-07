#!/usr/bin/env python3
"""Finite arrangement certificate and exact torsion multiplicity polynomial for five terminals."""
from itertools import combinations, permutations, product
from collections import Counter
from math import comb, gcd
T=list(combinations(range(5),3));Q=list(combinations(range(5),4));F=T+Q
PERMS=[[F.index(tuple(sorted(p[i] for i in f))) for f in F] for p in permutations(range(5))]
EXCEPTION={76,86,116,117,235,236}

def maskset(mask):return {F[i] for i in range(15) if mask>>i&1}
def orbit(mask):
    inds=[i for i in range(15) if mask>>i&1]
    return {sum(1<<p[i] for i in inds) for p in PERMS}

def root_pass(Ts,Qs):
    for r in range(5):
        found={tuple(i for i in f if i!=r) for f in Ts if r in f}
        for _ in range(6):
            for f in Ts:
                if r in f:continue
                pairs=set(combinations(f,2))
                if len(pairs&found)>=2:found|=pairs
        if any(r not in f and not set(combinations(f,2))<=found for f in Ts):continue
        implied={f for f in T if (r in f and tuple(i for i in f if i!=r) in found) or (r not in f and set(combinations(f,2))<=found)}
        qs={f for f in Qs if not any(set(t)<=set(f) for t in implied)}
        known={f for f in Q if r in f and (f in qs or any(set(t)<=set(f) for t in implied))}
        if any(r not in f for f in qs) and len(known)<4:continue
        return r
    return None

def census():
    antichains=set()
    for tm in range(1<<10):
        ts={T[i] for i in range(10) if tm>>i&1}
        allowed=[j+10 for j,q in enumerate(Q) if not any(set(t)<=set(q) for t in ts)]
        for qm in range(1<<len(allowed)):
            antichains.add(tm+sum(1<<j for i,j in enumerate(allowed) if qm>>i&1))
    assert len(antichains)==1450
    seen=set();reps=[];exception=set()
    for mask in sorted(antichains):
        if mask in seen:continue
        ob=orbit(mask);assert ob<=antichains and not ob&seen;seen|=ob
        fs=maskset(mask);ts={f for f in fs if len(f)==3};qs=fs-ts
        r=root_pass(ts,qs)
        if r is None:exception.add(mask)
        reps.append((mask,r,len(ob)))
    assert seen==antichains and len(reps)==53 and exception==EXCEPTION
    assert len(PENTAGONS)==12 and all(len(P)==5 for P in PENTAGONS)
    assert {sum(1<<T.index(f) for f in P) for P in PENTAGONS}==orbit(236)
    assert all(sum(set(f)<=set(q) for f in P)==2 for P in PENTAGONS for q in Q)
    print('PASS 1450 labelled antichains, 53 orbits, 47 root closures, six explicit exceptions, 12 pentagons')
    print('representative/root/orbit-size:',reps)
    return reps

PENTAGONS={frozenset(tuple(sorted(p[i] for i in (j,(j+1)%5,(j+2)%5))) for j in range(5)) for p in permutations(range(5))}
def add(*ps):
    r=Counter()
    for p in ps:r.update(p)
    return +r

def mul(p,q):
    r=Counter()
    for a,b in p.items():
        for c,d in q.items():r[a+c]+=b*d
    return +r

def power(p,k):
    q={0:1}
    for _ in range(k):q=mul(q,p)
    return Counter(q)

def W(r):return Counter({j:1 for j in range(r)})
def coeff(m,neighbors):
    """Returns multiplicity coefficients C_H(t) from the theorem. Vertices 0,...,4."""
    ns=[tuple(sorted(set(f))) for f in neighbors];assert all(set(f)<=set(range(5)) for f in ns)
    rd=Counter(map(len,ns));rf=Counter(f for f in ns if len(f)==3);L=W(m-3);A=W(m-2)
    pre=power(W(m),rd[0]);pre=mul(pre,power(W(m-1),rd[1]));pre=mul(pre,power(A,rd[2]));pre=mul(pre,power(L,rd[4]+rd[5]))
    acc=Counter()
    for P in PENTAGONS:
        q={0:1}
        for f in T:
            r=rf[f];term=(power(A,r)-power(L,r)) if f in P else power(L,r)
            q=mul(q,term)
        acc.update(q)
    return mul(pre,acc)

def factors(m,neighbors):
    """Each output grade maps cyclic orders to multiplicity; not invariant-factor normalization."""
    res={}
    for j,k in coeff(m,neighbors).items():
        res.setdefault(j+m+1,Counter())[comb(m,2)]+=k
        res.setdefault(j+m+2,Counter())[m//gcd(m,2)]+=k
    return res

def arithmetic():
    P=sorted(next(iter(PENTAGONS)))
    for m in range(3,31):
        assert coeff(m,P)=={5*(m-3):1}
        for d in (4,5):
            assert coeff(m,P+[tuple(range(d))])==mul(coeff(m,P),W(m-3))
        assert coeff(m,P+[P[0]])==mul({4*(m-3):1},power(W(m-2),2)-power(W(m-3),2))
        outside=next(f for f in T if f not in P)
        expected=Counter()
        for S in PENTAGONS:
            if S<=set(P+[outside]):expected.update(mul({5*(m-3):1},W(m-3)))
        assert coeff(m,P+[outside])==expected
        assert not coeff(m,P[:-1])
    print('PASS formula reductions for m=3..30, added degree-four/five stars, twins, extra triple and missing triangle')

def smith_arrangements(m):
    from c10_defect63 import fast_smith
    from star_module63 import exps
    checked=0
    for mask,root,size in census():
        fs=sorted(maskset(mask));rels=[]
        for f in fs:
            terms=[]
            for p in permutations(range(len(f))):
                sign=(-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
                terms.append((tuple(i for i,e in zip(f,p) for _ in range(e)),sign))
            rels.append((len(f)*(len(f)-1)//2,terms))
        rank=0;tors={}
        for d in range(5*(m-1)+1):
            basis=exps(5,d,m-1);idx={v:i for i,v in enumerate(basis)};rows=[]
            for deg,terms in rels:
                for u in exps(5,d-deg,m-1):
                    row={}
                    for ids,c in terms:
                        v=list(u)
                        for j in ids:v[j]+=1
                        if max(v)>=m:continue
                        k=idx[tuple(v)];row[k]=row.get(k,0)+c
                    if row:rows.append({k:c for k,c in row.items() if c})
            r,t=fast_smith(len(basis),rows);rank+=r;checked+=1
            if t:tors[d]=t
            if not r and not t:break
        gen=sum(all(len({x[i] for i in f})<len(f) for f in fs) for x in product(range(m),repeat=5))
        if mask==236:
            assert rank==gen+m-2 and tors=={m+1:(comb(m,2),),m+2:(m//gcd(m,2),)},(m,mask,rank,gen,tors)
        else:assert rank==gen and not tors,(m,mask,rank,gen,tors)
    print('PASS',m,checked,'literal terminal Smith grades in all 53 arrangement types')

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--smith',type=int,nargs='*',default=[]);a=p.parse_args()
    census();arithmetic()
    for m in a.smith:smith_arrangements(m)

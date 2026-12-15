#!/usr/bin/env python3
"""Independent A100 Cartan obstruction check; Python 3 + SymPy 1.14.
Builds equations by four-form columns, uses shortest-row reverse-lex
monomial pivots, and verifies the Jacobiator and Bianchi polynomials.
No floating point or generic-rank specialization.
"""
from collections import defaultdict
from functools import reduce
from itertools import combinations, permutations, product
from math import gcd
from dataclasses import dataclass
from sympy import QQ
from sympy.polys.rings import ring

R,*v=ring("a,b,c,d",QQ)
a,b,c,d=v
V=range(9)
pairs=list(combinations(V,2))
quads=list(combinations(V,4))
def parity(seq):
    if len(set(seq))<len(seq): return 0
    return (-1)**sum(x>y for i,x in enumerate(seq) for y in seq[i+1:])
def aff(p,q):
    return 3*((p//3+q//3)%3)+(p%3+q%3)%3
classes=[]
for di in (1,3,4,5):
    classes.append(sorted({tuple(sorted((p,aff(p,di),aff(aff(p,di),di)))) for p in V}))
assert classes==[[(0,1,2),(3,4,5),(6,7,8)],[(0,3,6),(1,4,7),(2,5,8)],[(0,4,8),(1,5,6),(2,3,7)],[(0,5,7),(1,3,8),(2,4,6)]]
allowed=[q for q in quads if all(set(q)&set(l) and not set(l)<=set(q) for C in classes[:2] for l in C)]
assert len(allowed)==45
masks={q:sum(2**i for i in q) for q in quads}
def tensor(params):
    return {tuple(t):coef*parity(t) for u,coef in zip(classes,params) for t in u if coef}
def at(F,inds):
    return parity(inds)*F.get(tuple(sorted(inds)),R.zero)
def rows(params, allowed=None):
    B=tensor(params)
    eq=defaultdict(dict)
    for Q in quads if allowed is None else allowed:
        contractions=defaultdict(lambda:R.zero)
        for j,k in permutations(Q,2):
            pq=tuple(t for t in Q if t not in (j,k))
            for i in V:
                val=at(B,(i,*pq))*parity((j,k,*pq))
                if val: contractions[i,j,k]+=val
        for i,j,k in product(V,repeat=3):
            if i>j: continue
            z=contractions[i,j,k]+contractions[j,i,k]
            if z: eq[i,j,k][Q]=z
    return eq
def normalized_int(row,active):
    if not row:return {},R.one
    e=tuple(min(m[i] for p in row.values() for m in p) if i in active else 0 for i in range(4))
    vals=[int(x) for q in sorted(row) for x in row[q].values()]
    assert all(x.denominator==1 for p in row.values() for x in p.values())
    divisor=R.from_dict({e:reduce(gcd,map(abs,vals))})
    return {q:p.exquo(divisor) for q,p in row.items()},divisor

@dataclass
class Node:
    row: dict
    triple: tuple|None=None
    parent: int|None=None
    pivot: int|None=None
    p: object=None
    c: object=None
    m: object=None

def trace_elim(eq,active):
    nodes=[Node(dict(row),triple) for triple,row in sorted(eq.items()) if row]
    cur=list(range(len(nodes))); pivots=[]
    while True:
        candidates=[]
        for idx in cur:
            row=nodes[idx].row
            for q,p in row.items():
                if len(p)==1 and all(not e or i in active for i,e in enumerate(next(iter(p)))):
                    candidates.append((len(row),tuple(-i for i in q),idx,q))
        if not candidates:break
        _,_,idx,q=min(candidates)
        cur.remove(idx)
        row=nodes[idx].row; p=row[q]
        pivots.append((idx,q))
        new=[]
        for r in cur:
            other=nodes[r].row
            if q in other:
                c=other[q]
                z={k:p*other.get(k,R.zero)-c*row.get(k,R.zero) for k in set(other)|set(row)}
                z,m=normalized_int({k:x for k,x in z.items() if x},active)
                if z:
                    new.append(len(nodes))
                    nodes.append(Node(z,None,r,idx,p,c,m))
            else:new.append(r)
        cur=new
    return nodes,pivots,cur

def selected_trace(n,sgn=None):
    if n==2:
        params=[R.one,sgn*R.one,R.zero,R.zero]; qq=allowed; active=set()
    else:
        params=v[:n]+[R.zero]*(4-n); qq=quads; active=set(range(n))
    nodes,piv,tail=trace_elim(rows(params,qq),active)
    free=set(qq)-{q for _,q in piv}
    sel=[]
    assert len(piv)=={4:125,3:122,2:44}[n]
    if n!=3: assert not tail
    if n==3:
        diffs=[v[i]**2-v[j]**2 for i,j in combinations(range(3),2)]
        for q in sorted(free):
            picks=[]
            for d0 in diffs:
                ids=[i for i in tail if set(nodes[i].row)=={q} and nodes[i].row[q] in (d0,-d0)]
                if ids:picks.append(min(ids))
            if len(picks)==3:sel.extend(picks)
        assert len(sel)==9
        assert len({next(iter(nodes[i].row)) for i in sel})==3
    needed=set([i for i,q in piv]+sel)
    def visit(i):
        if nodes[i].parent is None:return
        for j in (nodes[i].parent,nodes[i].pivot):
            if j not in needed:
                needed.add(j);visit(j)
    for i in list(needed):visit(i)
    print(n,sgn,"pivots",len(piv),"residual",len(tail),"free",sorted(free),"trace nodes",len(needed))
    return params,qq,nodes,piv,tail,sel,needed

def wedge_sigma(B):
    S={}
    for i,j,k,l in quads:
        S[i,j,k,l]=sum((at(B,(m,i,j))*at(B,(m,k,l))-at(B,(m,i,k))*at(B,(m,j,l))+at(B,(m,i,l))*at(B,(m,j,k)) for m in V),R.zero)
    return {q:p for q,p in S.items() if p}
def audit(n,sgn=None):
    params,qq,nodes,piv,tail,sel,needed=selected_trace(n,sgn)
    B=tensor(params); S=wedge_sigma(B)
    assert all(not sum((p*S.get(q,R.zero) for q,p in rr.items()),R.zero) for rr in rows(params).values())
    if n==2: assert set(S)<=set(qq)
    assert S[(0,1,5,8)]==params[0]*params[1]
    def bval(i,j,k,l):
        return sum((at(B,(i,j,m))*at(B,(k,l,m)) for m in V),R.zero)
    def cval(i,j,k,l):
        return sum((at(S,(i,j,*P))*at(S,(k,l,*P)) for P in pairs),R.zero)
    f=lambda fun:2*fun(0,1,5,8)-fun(0,5,8,1)-fun(0,8,1,5)
    assert f(bval)==2*params[0]*params[1] and not f(cval)
    print("Jacobiator support",len(S),"Bianchi",f(bval),f(cval))

def equal_triple():
    for signs in product([-1,1],repeat=3):
        B=tensor([R(s) for s in signs]+[R.zero])
        G=classes[3]
        coeff=[(i,j,k,int(at(B,(i,j,k)).get((0,0,0,0),0))) for i,j,k in product(*G)]
        m=max(abs(sum(v*s[i]*s[j]*s[k] for i,j,k,v in coeff)) for s in product([-1,1],repeat=9))
        print("equal triple",signs,m); assert 2*m*m>81

if __name__=="__main__":
    for n,sgn in [(4,None),(3,None),(2,1),(2,-1)]:audit(n,sgn)
    equal_triple()
    print("A100 independent exact Cartan audit PASS")

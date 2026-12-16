#!/usr/bin/env python3
"""Exact decision procedure for buffered interchange of integer rational series.

Promise: the represented integer-valued rational series has polynomial growth.
This tests buffered invariance, a necessary condition for unary-output rectangular
polyregularity, NOT rectangular membership itself.  Requires SymPy.
"""
from collections import deque
from dataclasses import dataclass
import json
from math import comb
import sympy as sp


def flat(a):
    return sp.Matrix(list(a))


class Basis:
    """Independent vectors/matrices, with exact rational row reduction."""
    def __init__(self):
        self.items = []
        self.words = []
        self.pivots = {}  # pivot -> normalized reduced column

    def add(self, a, word=()):
        v = list(a)
        for p in sorted(self.pivots):
            c = v[p]
            if c:
                u = self.pivots[p]
                v = [x-c*y for x,y in zip(v,u)]
        p = next((i for i,x in enumerate(v) if x), None)
        if p is None:
            return False
        c = v[p]
        v = [x/c for x in v]
        self.pivots[p] = v
        self.items.append(a)
        self.words.append(word)
        return True


def minimize(lam, mats, rho):
    """Reachable-row restriction followed by observable-column quotient."""
    lam, rho = sp.Matrix(lam), sp.Matrix(rho)
    mats = {a:sp.Matrix(A) for a,A in mats.items()}
    if lam.rows != 1 or rho.cols != 1 or lam.cols != rho.rows:
        raise ValueError("bad initial/final dimensions")
    if any(A.shape != (lam.cols,lam.cols) for A in mats.values()):
        raise ValueError("bad transition dimensions")
    reach=Basis(); reach.add(lam)
    i=0
    while i<len(reach.items):
        r=reach.items[i];i+=1
        for A in mats.values(): reach.add(r*A)
    if not reach.items:
        return sp.zeros(1,0),{a:sp.zeros(0,0) for a in mats},sp.zeros(0,1)
    L=sp.Matrix.vstack(*reach.items)
    def row_coords(r):
        return L.T.gauss_jordan_solve(r.T)[0].T
    B={a:sp.Matrix.vstack(*(row_coords(r*A) for r in reach.items)) for a,A in mats.items()}
    l=row_coords(lam);r=L*rho
    obs=Basis();obs.add(r)
    i=0
    while i<len(obs.items):
        c=obs.items[i];i+=1
        for A in B.values(): obs.add(A*c)
    if not obs.items:
        return sp.zeros(1,0),{a:sp.zeros(0,0) for a in mats},sp.zeros(0,1)
    C=sp.Matrix.hstack(*obs.items)
    D={a:sp.Matrix.hstack(*(C.gauss_jordan_solve(A*c)[0] for c in obs.items)) for a,A in B.items()}
    return l*C,D,C.gauss_jordan_solve(r)[0]


def spectral_projector(A):
    """For spectrum contained in {0,1}, project onto generalized 1-eigenspace."""
    d=A.rows;I=sp.eye(d)
    S=sp.zeros(d)
    P=I
    for k in range(d):
        S+=comb(d+k-1,k)*P
        P=P*(I-A)
    E=A**d*S
    if E*E!=E or E*A!=A*E or A**d*E!=A**d:
        raise ArithmeticError("expected idempotent quotient / spectrum {0,1}")
    return E


@dataclass
class Result:
    invariant: bool
    minimal_dimension: int
    algebra_dimension: int
    quotient_size: int
    idempotents: int
    witness: dict|None = None


def buffered_test(lam, mats, rho):
    """Return exact invariant decision; fails only if assumptions/inputs fail.

    Assumes an integer (not just rational-entry) starting representation with
    polynomial-growth series. A minimal rational representation is computed.
    No finite enumeration of words is used as a correctness argument.
    """
    mats={a:sp.Matrix(A) for a,A in mats.items()}
    lam,rho=sp.Matrix(lam),sp.Matrix(rho)
    if any(x.is_Integer is not True for A in [lam,rho,*mats.values()] for x in A):
        raise ValueError("this implementation requires integer starting representation")
    lam,mats,rho=minimize(lam,mats,rho)
    d=lam.cols
    if d==0:return Result(True,0,0,1,1)
    I=sp.eye(d)
    alg=Basis();alg.add(I)
    i=0
    while i<len(alg.items):
        B=alg.items[i];w=alg.words[i];i+=1
        for a,A in mats.items():alg.add(B*A,w+(a,))
    # tr(XB) radical quotient; use cyclic trace and elementwise dot product.
    def sig(A):
        k=tuple(sp.trace(A*B) for B in alg.items)
        if any(t.is_Integer is not True or abs(t)>d for t in k):
            raise ValueError("trace outside promised bounded-integer range")
        return k
    start=sig(I);reps={start:(I,())};edge={};todo=deque([start])
    while todo:
        s=todo.popleft();B,w=reps[s]
        for a,A in mats.items():
            P=B*A;t=sig(P);edge[s,a]=t
            if t not in reps:
                reps[t]=(P,w+(a,));todo.append(t)
    # Span of all words in each trace class, obtained by finite saturation.
    spaces={s:Basis() for s in reps};spaces[start].add(I)
    todo=deque([(start,I,())])
    while todo:
        s,B,w=todo.popleft()
        for a,A in mats.items():
            P=B*A;t=edge[s,a];v=w+(a,)
            if spaces[t].add(P,v):todo.append((t,P,v))
    idem=[s for s,(B,w) in reps.items() if sig(B*B)==s]
    for s in idem:
        B,w=reps[s];E=spectral_projector(B)
        if sig(E)!=s:raise ArithmeticError("projector has wrong quotient type")
        corner=Basis()
        for U,u in zip(spaces[s].items,spaces[s].words):corner.add(E*U*E,u)
        for i,X in enumerate(corner.items):
            for j,Y in enumerate(corner.items[:i]):
                C=X*Y-Y*X
                if C!=sp.zeros(d):
                    return Result(False,d,len(alg.items),len(reps),len(idem),{
                        'idempotent_word':list(w),'u':list(corner.words[i]),'v':list(corner.words[j]),
                        'projector':str(E),'nonzero_commutator':str(C)})
    return Result(True,d,len(alg.items),len(reps),len(idem))


def tests():
    I=sp.eye(2);N=sp.Matrix([[1,1],[0,1]])
    examples={
      'scattered_ab':([[1,0,0]],{'a':[[1,1,0],[0,1,0],[0,0,1]],'b':[[1,0,0],[0,1,1],[0,0,1]]},[[0],[0],[1]],False),
      'all_ab_pairs':([[1,0,0,0]],{'a':sp.kronecker_product(N,I),'b':sp.kronecker_product(I,N)},[[0],[0],[0],[1]],True),
      'within_block_pairs':([[1,0,0]],{'a':[[1,1,0],[0,1,1],[0,0,1]],'#':[[1,0,0],[0,0,0],[0,0,1]]},[[0],[0],[1]],True),
      'between_block_pairs':([[1,0,0,0]],{'a':[[1,0,1,0],[0,1,0,1],[0,0,1,0],[0,0,0,1]],'#':[[1,0,0,0],[0,1,0,0],[0,1,0,0],[0,0,0,1]]},[[0],[0],[0],[1]],True),
      'nonminimal_constant':([[1,0,0,0]],{'a':[[1,0,0,0],[0,1,1,0],[0,0,1,1],[0,0,0,1]],'b':sp.eye(4)},[[1],[0],[0],[0]],True),
      'zero_series':([[0,0]],{'a':N},[[1],[1]],True),
      'odd_length_indicator':([[1,0]],{'a':[[0,1],[1,0]]},[[0],[1]],True),
    }
    for name,(l,A,r,expected) in examples.items():
        res=buffered_test(l,A,r)
        assert res.invariant==expected,(name,res)
        print(json.dumps({'example':name,**vars(res)},ensure_ascii=False))

if __name__=='__main__':tests()

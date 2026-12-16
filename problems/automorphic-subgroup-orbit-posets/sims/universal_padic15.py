#!/usr/bin/env python3
"""Exact universal prime-power elimination over Z[t]/(t^L).

Every pivot used is t^v times a series with constant coefficient +1 or -1.
Consequently every row/column operation specializes to an invertible operation
modulo p^L for EVERY prime p, including primes dividing other coefficients.
No numerical prime, random specialization, or floating point occurs here.
"""
from __future__ import annotations


class Series:
    __slots__=('c',)
    def __init__(self,coefficients,L=6):
        if isinstance(coefficients,Series): coefficients=coefficients.c
        if isinstance(coefficients,int): coefficients=(coefficients,)
        coefficients=tuple(coefficients)
        self.c=(coefficients+(0,)*L)[:L]
    @classmethod
    def variable(cls,L=6): return cls((0,1),L)
    def coerce(self,other): return Series(other,len(self.c))
    def __add__(self,other):
        other=self.coerce(other)
        return Series(tuple(a+b for a,b in zip(self.c,other.c)),len(self.c))
    __radd__=__add__
    def __neg__(self): return Series(tuple(-a for a in self.c),len(self.c))
    def __sub__(self,other): return self+-self.coerce(other)
    def __rsub__(self,other): return self.coerce(other)+-self
    def __mul__(self,other):
        other=self.coerce(other);L=len(self.c)
        return Series(tuple(sum(self.c[i]*other.c[n-i] for i in range(n+1)) for n in range(L)),L)
    __rmul__=__mul__
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        out=Series(1,len(self.c));a=self
        while n:
            if n&1: out=out*a
            a=a*a;n//=2
        return out
    def __bool__(self): return any(self.c)
    def __eq__(self,other): return self.c==self.coerce(other).c
    def __repr__(self): return 'Series'+repr(self.c)
    def valuation(self): return next((i for i,c in enumerate(self.c) if c),len(self.c))
    def divide_power(self,v):
        assert all(c==0 for c in self.c[:v])
        return Series(self.c[v:],len(self.c))
    def unit_inverse(self):
        assert self.c[0] in (-1,1),self.c
        out=[self.c[0]]
        for n in range(1,len(self.c)):
            out.append(-self.c[0]*sum(self.c[i]*out[n-i] for i in range(1,n+1)))
        inv=Series(out,len(self.c))
        assert self*inv==1
        return inv
    def evaluate(self,p): return sum(c*p**i for i,c in enumerate(self.c))


def kernel_certificate(rows,nvars,L,selected=None,record=False):
    """Return universal kernel length and mod-p projection certificate.

    Variables range over Z/p^L. Formal row/column diagonalization is exact
    modulo t^L. Nonzero diagonal variables have zero residue; the zero columns
    give the complete projected kernel. Residue bases are integral, not reduced
    modulo a sample prime. Raise ValueError if a universal unit pivot is absent.
    """
    if selected is None: selected=list(range(nvars))
    a=[[Series(x,L) for x in row] for row in rows]
    nr=len(a)
    assert all(len(row)==nvars for row in a)
    track=[[int(i==j) for j in range(nvars)] for i in selected]
    valuations=[];operations=[];k=0
    while k<min(nr,nvars):
        val=min((a[i][j].valuation() for i in range(k,nr) for j in range(k,nvars)),default=L)
        if val==L: break
        pivot=next(((i,j) for i in range(k,nr) for j in range(k,nvars)
                    if a[i][j].valuation()==val and abs(a[i][j].c[val])==1),None)
        if pivot is None: raise ValueError(('no universal unit pivot',k,val,[[x.c for x in row[k:]] for row in a[k:]]))
        i,j=pivot
        a[k],a[i]=a[i],a[k]
        if record: operations.append(('rswap',k,i))
        if j!=k:
            for row in a: row[k],row[j]=row[j],row[k]
            for row in track: row[k],row[j]=row[j],row[k]
            if record: operations.append(('cswap',k,j))
        unit=a[k][k].divide_power(val)
        inv=unit.unit_inverse()
        a[k]=[x*inv for x in a[k]]
        if record: operations.append(('rscale',k,inv.c))
        power=Series([0]*val+[1],L)
        assert a[k][k]==power
        for i in range(k+1,nr):
            if a[i][k]:
                q=a[i][k].divide_power(val)
                a[i]=[x-q*y for x,y in zip(a[i],a[k])]
                if record: operations.append(('radd',i,k,(-q).c))
        for j in range(k+1,nvars):
            if a[k][j]:
                q=a[k][j].divide_power(val)
                a[k][j]=Series(0,L)
                for row in track: row[j]-=q.c[0]*row[k]
                if record: operations.append(('cadd',j,k,(-q).c))
        valuations.append(val);k+=1
    assert all(not a[i][j] for i in range(nr) for j in range(nvars) if i!=j or i>=k)
    basis=[[row[j] for row in track] for j in range(k,nvars)]
    return {'valuations':valuations,'kernel_log':L*nvars-sum(L-v for v in valuations),
            'residue_basis':basis,'operations':operations,
            'diagonal':[[x.c for x in row] for row in a] if record else None}


def integral_coordinate_span(rows,ncols):
    """Prove that integer rows span a coordinate prefix as a Z-lattice.

    Uses only swaps/signs and integer row additions. The returned rank means
    the lattice is exactly Z^rank x0; hence every field specialization is that
    same coordinate subspace. Nonunit residual pivots are rejected.
    """
    a=[list(row) for row in rows];k=0
    for j in range(ncols):
        if not any(row[j] for row in a[k:]): continue
        pivot=next((i for i in range(k,len(a)) if abs(a[i][j])==1),None)
        if pivot is None: raise ValueError(('no integral unit pivot',a,j))
        a[k],a[pivot]=a[pivot],a[k]
        if a[k][j]==-1: a[k]=[-x for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                c=a[i][j];a[i]=[x-c*y for x,y in zip(a[i],a[k])]
        assert j==k,('non-prefix span',j,k,a)
        k+=1
    assert all(row==[int(i==j) for j in range(ncols)] for i,row in enumerate(a[:k])),a
    assert not any(any(row) for row in a[k:])
    return k

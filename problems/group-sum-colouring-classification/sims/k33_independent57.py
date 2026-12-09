#!/usr/bin/env python3
"""Independent exact two-port count certificate. Standard library only.
Rows are constructed from vertex weights; integer echelon elimination is
performed recursively over forbidden-equation subsets. No author code used.
All divisions and branch-defining nonzero tests are recorded, proving
transport to finite fields of the indicated characteristics.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import gcd, isqrt
import argparse
import time

ALL = ('all',)
NONE = ('none',)

def root(r):
    return ('root', r)

def polynomial(coeffs):
    return ('poly', tuple(coeffs))

class Audit:
    def __init__(self): self.values = set()
    def unit(self, x):
        x = F(x)
        assert x
        self.values.add(abs(x.numerator))
        self.values.add(x.denominator)
        return x
    def compare(self, a, b):
        if a == b: return True
        self.unit(a-b)
        return False


def primitive(row, audit, den=None):
    if den is None:
        g = gcd(*row)
        if g > 1:
            audit.unit(g)
            row = [x//g for x in row]
        return tuple(row), 1
    g = gcd(den, *row)
    if g > 1:
        audit.unit(g)
        row = [x//g for x in row]
        den //= g
    return tuple(row), den


def reduce_row(row, basis, audit, keep_scale=False):
    den = 1
    for p, r in basis:
        a, b = row[p], r[p]
        if a:
            # b is a recorded nonzero pivot, so multiplication is a unit
            row = tuple(b*x-a*y for x,y in zip(row,r))
            if keep_scale:
                row, den = primitive(row,audit,den*b)
            else:
                row, _ = primitive(row,audit)
    if keep_scale:
        return tuple(F(x,den) for x in row)
    return row


def restrict_linear(allowed, a, b, audit):
    # a+b*r=0, r != 0
    if not b:
        if a:
            audit.unit(a)
            return NONE
        return allowed
    audit.unit(b)
    r = F(-a,b)
    if not r: return NONE
    audit.unit(r)
    if allowed == ALL: return root(r)
    if audit.compare(allowed[1],r): return allowed
    return NONE


def intersect(a,b,audit):
    if a==NONE or b==NONE: return NONE
    if a==ALL: return b
    if b==ALL: return a
    assert a[0]==b[0]=='root'
    return a if audit.compare(a[1],b[1]) else NONE


def evalp(poly,r):
    return sum(c*r**i for i,c in enumerate(poly))


def zero_conditions(poly, allowed, audit):
    """Disjoint zero set as ALL/singleton(s)/one normalized quadratic."""
    assert allowed != NONE
    if allowed != ALL:
        v = evalp(poly,allowed[1])
        if v:
            audit.unit(v)
            return []
        return [allowed]
    while poly and poly[-1]==0: poly=poly[:-1]
    if not poly: return [ALL]
    audit.unit(poly[-1])
    if len(poly)==1: return []
    if len(poly)==2:
        r = -poly[0]/poly[1]
        if not r: return []
        audit.unit(r)
        return [root(r)]
    assert len(poly)==3
    a,b,c=poly
    disc=b*b-4*a*c
    # Decide rational splitting independently; a nonsplit polynomial is
    # retained literally, so no finite-extension roots are discarded.
    if disc>=0 and isqrt(disc.numerator)**2==disc.numerator and isqrt(disc.denominator)**2==disc.denominator:
        s=F(isqrt(disc.numerator),isqrt(disc.denominator))
        roots={(-b-s)/(2*c),(-b+s)/(2*c)}-{F(0)}
        for r in roots: audit.unit(r)
        if len(roots)==2: audit.unit(max(roots)-min(roots))
        return [root(r) for r in sorted(roots)]
    # leading coefficient a unit, so normalization is valid in target fields
    return [polynomial([a/c,b/c,F(1)])]


def setup(full):
    n = 8 if full else 6
    def e(i): return tuple(int(i==j) for j in range(n+2))
    def add(*rows): return tuple(sum(z) for z in zip(*rows))
    def neg(row): return tuple(-x for x in row)
    def sub(a,b): return add(a,neg(b))
    if full:
        x,y,z,w,u,v,s,t=map(e,range(8))
    else:
        x,z,u,v,s,t=map(e,range(6)); y=neg(x); w=neg(z)
    a,c=e(n),e(n+1)
    bsum=add(x,y); dsum=add(z,w)
    A=add(a,bsum); X=add(c,dsum); B=add(z,u,v); C=add(w,s,t)
    Y=add(x,u,s); Z=add(y,v,t)
    forbidden=[e(i) for i in range(n)]+[sub(i,j) for i,j in [(A,Y),(A,Z),(X,B),(X,C),(B,Y),(B,Z),(C,Y),(C,Z)]]
    return n,forbidden,bsum,dsum


def run(full):
    n,rows,bsum,dsum=setup(full)
    audit=Audit(); coeff=Counter(); classes=Counter(); leaves=0; bad=0
    def term(cond,exp,sign):
        assert cond != NONE and exp>=0
        coeff[cond,exp]+=sign
    def leaf(basis,allowed,sign):
        nonlocal leaves
        leaves+=1; classes[allowed]+=1
        free=n-len(basis)
        if not full:
            term(allowed,free,sign);return
        br=reduce_row(bsum,basis,audit,True); dr=reduce_row(dsum,basis,audit,True)
        B,alpha,beta=br[:n],br[n],br[n+1]
        C,gamma,delta=dr[:n],dr[n],dr[n+1]
        poly=(gamma,delta-alpha,-beta)
        # If both variable rows are zero, extra constraint is purely scalar.
        if not any(B) and not any(C):
            term(allowed,free,sign)
            for cond in zero_conditions(poly,allowed,audit): term(cond,free,-sign)
            return
        # Otherwise generically the new row is nonzero and rank rises by 1.
        assert free>=1
        term(allowed,free,sign);term(allowed,free-1,-sign)
        if not any(B):
            audit.unit(next(x for x in C if x))
            return
        j=next(j for j,x in enumerate(B) if x)
        audit.unit(B[j]);r=C[j]/B[j]
        if not r:return
        audit.unit(r)
        # A nonzero difference eliminates the rank-drop possibility.
        diffs=[c-r*b for b,c in zip(B,C)]
        if any(diffs):
            audit.unit(next(x for x in diffs if x))
            return
        special=intersect(allowed,root(r),audit)
        if special==NONE:return
        term(special,free-1,sign)
        z=evalp(poly,r)
        if z:audit.unit(z)
        else:term(special,free,-sign)
    def visit(i,basis,allowed,sign):
        nonlocal bad
        if allowed==NONE:
            bad+=1<<(len(rows)-i)
            return
        if i==len(rows):leaf(basis,allowed,sign);return
        visit(i+1,basis,allowed,sign)
        row=reduce_row(rows[i],basis,audit)
        pivot=next((j for j in range(n) if row[j]),None)
        if pivot is None:
            allowed=restrict_linear(allowed,*row[n:],audit)
        else:
            if row[pivot]<0: row=tuple(-x for x in row)
            audit.unit(row[pivot])
            basis=basis+((pivot,row),)
        visit(i+1,basis,allowed,-sign)
    visit(0,(),ALL,1)
    assert leaves+bad==1<<len(rows)
    result=defaultdict(lambda:[0]*(n+1))
    for (cond,exp),coef in coeff.items(): result[cond][exp]+=coef
    result={k:tuple(v) for k,v in result.items() if any(v)}
    print('full' if full else 'slice', 'subsets',leaves+bad,'consistent',leaves,'inconsistent',bad,'unit tests',sorted(audit.values))
    print('classes:', sorted(classes.items(),key=str))
    print('polynomial contributions:')
    for k,v in sorted(result.items(),key=str): print(k,v)
    if full:
        expected={ALL:(4883,-9115,8628,-5282,2247,-671,136,-17,1),root(F(1)):(-3221,4963,-3720,1697,-486,81,-6,0,0),root(F(-1)):(-8,0,0,0,0,0,0,0,0),root(F(2)):(-40,8,0,0,0,0,0,0,0),root(F(1,2)):(-40,8,0,0,0,0,0,0,0),polynomial([F(1),F(-1),F(1)]):(-8,0,0,0,0,0,0,0,0)}
        for x in audit.values:
            while x%2==0:x//=2
            assert x==1
    else:
        expected={ALL:(339,-550,438,-214,66,-12,1),root(F(1)):(-156,192,-108,32,-4,0,0),root(F(-1)):(-4,0,0,0,0,0,0),root(F(2)):(-6,2,0,0,0,0,0),root(F(1,2)):(-6,2,0,0,0,0,0)}
        for x in audit.values:
            while x%2==0:x//=2
            assert x==1
    assert result==expected,(result,expected)
    print('PASS: independent symbolic count and characteristic transport')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=['slice','full']);a=p.parse_args();start=time.monotonic();run(a.mode=='full');print('seconds',round(time.monotonic()-start,3))

"""Near-top Dyck row certificates, Agent49. Python 3/SymPy 1.14.
Run with individual excess-band arguments; default bands 2..14.
"""
from functools import lru_cache
from fractions import Fraction
from math import comb,gcd,lcm
import sys
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ,ZZ
R,x=ring('x',QQ)
RI,xi=ring('x',ZZ)
ZI,zi=ring('z',RI)
def C(e,p):
    return int(e==0) if p==0 else (comb(e-1,p-1) if e>=p else 0)
def pmul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,u in enumerate(p):
        for j,v in enumerate(q):z[i+j]+=u*v
    return z
def trim(p):
    p=list(p)
    while p and not p[0]:p.pop(0)
    while p and not p[-1]:p.pop()
    return p
@lru_cache(None)
def symbolic_block(r,w,c,a0):
    l=r*(x+a0)-w
    u,v=r*c+w,w
    out=[R.zero]
    fac=R.one
    for k in range(1,u+v+1):
        if k>1:fac=fac*(l-k+1)/k
        out.append(fac*sum(comb(k,p)*C(u,p)*C(v,k-p) for p in range(k+1)))
    return out
@lru_cache(None)
def numeric_block(r,w,c,a):
    l=r*a-w
    if l<1:return [Fraction(0)]
    U,V=r*c+w,w
    return [Fraction(comb(l,k),l)*sum(comb(k,p)*C(U,p)*C(V,k-p) for p in range(k+1))
            for k in range(min(l,U+V)+1)]
def recurrence(n,c,d,a,symbolic):
    D={(0,0):[R.one if symbolic else Fraction(1)]}
    for r in range(1,n+1):
        for v in range(d+1):
            o=[R.zero if symbolic else Fraction(0)]*(r*c+2*v+1)
            for s in range(1,r+1):
                for w in range(v+1):
                    q=D.get((r-s,v-w))
                    if q is None:continue
                    b=symbolic_block(s,w,c,a) if symbolic else numeric_block(s,w,c,a)
                    f=QQ(s,r) if symbolic else Fraction(s,r)
                    for j,z in enumerate(pmul(q,b)):o[j]+=z*f
            D[r,v]=o
    return trim(D[n,d])
def evalp(p,a):
    return [v.evaluate(x,a) for v in p]
def disc(p):
    den=lcm(*(int(v.denominator) for pp in p for v in pp.values()))
    q=ZI.from_dict({(i,):RI.from_dict({k:int(v*den) for k,v in pp.items()}) for i,pp in enumerate(p)})
    return R.from_dict(q.discriminant())
def shiftpoly(p,t):
    z=R.zero
    for (k,),v in p.items():
        z+=R.from_dict({(j,):v*comb(k,j)*t**(k-j) for j in range(k+1)})
    return z
def pos(p):
    return p.get((0,),0)>0 and all(v>=0 for v in p.values())
def threshold(ps):
    for t in range(1001):
        if all(pos(shiftpoly(p,t)) for p in ps):return t
    raise AssertionError('No positive-shift certificate found')
def neg_roots(p):
    p=trim(p)
    if not p:return True
    assert all(v>=0 for v in p) and p[0]>0
    z=sp.Symbol('z')
    f=sp.Poly.from_list(list(reversed(p)),z,domain=sp.QQ)
    return f.count_roots(-sp.oo,0)==f.sqf_part().degree()
def certify(g,d,n):
    c=g//n
    a0=max(2,d+1)
    p=recurrence(n,c,d,a0,True)
    for a in [a0,a0+1]:
        assert trim(evalp(p,a-a0))==recurrence(n,c,d,a,False),(g,d,n,a)
    D=disc(p)
    assert D
    t=threshold([p[-1],D])
    assert neg_roots(evalp(p,t))
    finite=0
    for a in range(2,a0+t):
        if gcd(a,c)!=1 or n*a<=d:continue
        assert neg_roots(recurrence(n,c,d,a,False)),(g,d,n,a)
        finite+=1
    return (g,d,n,a0,t,len(p)-1,D.degree(),finite)
def band(E):
    results=[]
    for g in range(2,E+1):
        if (E-g)%2:continue
        d=(E-g)//2
        for n in range(2,g+1):
            if g%n:continue
            r=certify(g,d,n)
            results.append(r)
            print(r,flush=True)
    print('PASS excess',E,'families',len(results),'finite',sum(r[-1] for r in results),flush=True)
    return results
if __name__=='__main__':
    rows=[]
    for E in (map(int,sys.argv[1:]) if len(sys.argv)>1 else range(2,15)):
        rows.extend(band(E))
    print('PASS families',len(rows),'finite',sum(r[-1] for r in rows),
          'max a0+t',max(r[3]+r[4] for r in rows),'max shift',max(r[4] for r in rows),flush=True)

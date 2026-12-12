"""Exact scalar and quotient-image checks for Agent99's listed-frequency law.

The analytic weighted lattice count and thin-shell estimates are proved in the
manuscript, not inferred from these finite examples. Python standard library.
"""
from fractions import Fraction
from itertools import combinations
from functools import lru_cache
from math import comb, factorial, gcd, prod
from random import Random

@lru_cache(None)
def compositions(n, k):
    if k == 1:
        return ((n,),) if n >= 1 else ()
    return tuple((a,) + b for a in range(1, n-k+2)
                 for b in compositions(n-a, k-1))

@lru_cache(None)
def density(weights):
    """density of sum |d_i| U_i at half total weight (exact spline)."""
    s = sum(weights)//2
    m = len(weights)
    terms = 0
    for mask in range(1 << m):
        x = s - sum(w for j,w in enumerate(weights) if mask >> j & 1)
        terms += (-1)**mask.bit_count() * max(x,0)**(m-1)
    return Fraction(terms, factorial(m-1)*prod(weights))

def shell(k, s, primitive):
    """Sum normalized-direction density over signed directions, with zeros.
    Sign support sizes determine multiplicities; each nonzero direction occurs once.
    """
    total = Fraction(0)
    checks = 0
    for a in range(1,k):
        for b in range(1,k-a+1):
            mult = comb(k,a)*comb(k-a,b)
            for x in compositions(s,a):
                for y in compositions(s,b):
                    if primitive and gcd(*x,*y) != 1:
                        continue
                    f = density(tuple(sorted(x+y)))
                    assert f >= Fraction(1,s)
                    total += mult * s * f
                    checks += 1
    return total, checks

def mobius(n):
    p=2; sign=1
    while p*p <= n:
        if n%p == 0:
            n//=p; sign=-sign
            if n%p == 0: return 0
        p+=1
    return -sign if n>1 else sign

def coeff_checks():
    checks=0; gaps=0
    for k in range(4,8):
        a,b=comb(k,3),comb(k,4)
        c2=(Fraction(3*a,2)+2*b)/factorial(k)
        for s in range(2,11):
            w,c=shell(k,s,False)
            p,d=shell(k,s,True)
            checks+=c+d
            inv=sum(mobius(v)*shell(k,s//v,False)[0]
                    for v in range(1,s+1) if s%v==0)
            assert p==inv
            cs=p/(2*factorial(k)*s)
            if s==2: assert cs==c2
            else:
                assert cs>=c2+Fraction(b,factorial(k))
                gaps+=1
    print('density inequalities / signed-shell summands:',checks,
          'primitive inversion cases:',4*9,'strict coefficient gaps:',gaps)

def cross(o,a,b):
    return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])

def hull(points):
    p=sorted(set(points)); lo=[]; hi=[]
    for a in p:
        while len(lo)>1 and cross(lo[-2],lo[-1],a)<=0: lo.pop()
        lo.append(a)
    for a in p[::-1]:
        while len(hi)>1 and cross(hi[-2],hi[-1],a)<=0: hi.pop()
        hi.append(a)
    return lo[:-1]+hi[:-1]

def inpoly(p,poly):
    return all(cross(a,b,p)>=0 for a,b in zip(poly,poly[1:]+poly[:1]))

def image_checks():
    """Saturated graph lattices in Z^4, quotient Z^2. A basis [I|B]
    has quotient map (x,y) -> y-xB. The shrunken translated simplex
    gives guaranteed attainable integral projected points by rounding."""
    rng=Random(99); checked=0; total=0
    for case in range(30):
        B=[(rng.randint(-2,2),rng.randint(-2,2)) for _ in range(2)]
        verts=[(0,0),(-B[0][0],-B[0][1]),(-B[1][0],-B[1][1]),(1,0),(0,1)]
        E=sum(max(1,*map(abs,b)) for b in B) # generous integer rounding bound
        t=4*E
        h=5*t+12
        attained={(0,0)}
        for _ in range(h):
            attained={(x+a,y+b) for x,y in attained for a,b in verts}
        shift=(t*sum(a for a,b in verts),t*sum(b for a,b in verts))
        shrunk=h-5*t
        poly=hull([(shift[0]+shrunk*a,shift[1]+shrunk*b) for a,b in verts])
        for x in range(min(a for a,b in poly),max(a for a,b in poly)+1):
            for y in range(min(b for a,b in poly),max(b for a,b in poly)+1):
                if inpoly((x,y),poly):
                    assert (x,y) in attained
                    checked+=1
        total+=len(attained)
    print('exact graph-lattice quotient images:',30,'attainable points:',total,
          'inner projected points checked:',checked)

if __name__=='__main__':
    coeff_checks(); image_checks()

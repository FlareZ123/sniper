"""Exact replay of four-block ordinary/minimum-eccentricity integrality.
No external dependencies. All characteristic polynomials use integer arithmetic.
"""
from itertools import permutations, product
from math import gcd, isqrt


def mul(p, q):
    z = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            z[i+j] += a*b
    return z


def determinant_poly(matrix):
    """Independent 24-term det(xI-M), descending coefficients."""
    out = [0]*5
    for p in permutations(range(4)):
        f = [(-1)**sum(p[i] > p[j] for i in range(4) for j in range(i+1, 4))]
        for i,j in enumerate(p):
            f = mul(f, [1,-matrix[i][j]] if i == j else [-matrix[i][j]])
        for i, a in enumerate(reversed(f)):
            out[4-i] += a
    return out


def matrix(a,b,c,d,minimum=False):
    return [[2*a-1,0 if minimum else b,2*c,d],
            [0 if minimum else a,1 if minimum else b,2*c,d],
            [2*a,2*b,2*c-1,d], [a,b,c,d]]


def distance_coeffs(a,b,c,d):
    return [1,-2*a-b-2*c-d+2,
            a*b+a*d-2*a-2*b*c-2*b+c*d-2*c-2*d+1,
            2*a*b*c+a*b+a*d+b*c*d-2*b*c-b+c*d-d,
            -(a-1)*b*c*d]


def evaluate(p,x):
    v = 0
    for c in p: v = v*x+c
    return v


def split(p,bound):
    """Exact, repeated-root-safe synthetic division over the full root interval."""
    p=list(p); roots=[]
    for x in range(-bound,bound+1):
        while len(p)>1:
            q=[p[0]]
            for e in p[1:]: q.append(q[-1]*x+e)
            if q[-1]: break
            roots.append(x); p=q[:-1]
        if len(p)==1: return roots
    return None


def poly_from_roots(roots):
    p=[1]
    for x in roots: p=mul(p,[1,-x])
    return p


def divisors(n):
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            yield d
            if d*d!=n: yield n//d


def square(n):
    return isqrt(n) if n>=0 and isqrt(n)**2==n else None


def inverse_distance(p):
    """All genuine positive four-block words with prescribed monic quartic."""
    if len(p)!=5 or p[0]!=1: raise ValueError('monic quartic required')
    U=-p[4]; W=-evaluate(p,-1)-U; S=2-p[1]; E=p[2]
    if U<=0 or W<=0: return set()
    out=set()
    for h in divisors(gcd(U,W)):
        T,L=U//h,W//h; H=S-L
        if H<=0: continue
        su,sv=square((L-2)**2-8*T),square(H*H-8*h)
        if su is None or sv is None: continue
        K=H*(L+2)-4*(E-T+2*h+2*H+L-1)
        for u,v in product({su,-su},{sv,-sv}):
            if u*v!=K or (L+2+u)%4 or (H+v)%4: continue
            a,c=(L+2+u)//4,(H+v)//4
            b,d=H-2*c,L-2*a
            if a>=2 and min(b,c,d)>=1:
                assert distance_coeffs(a,b,c,d)==p
                out.add((a,b,c,d))
    return out


def main():
    count=0; witnesses=[]
    for n in range(4,25):
        for a in range(1,n-2):
            for b in range(1,n-a-1):
                for c in range(1,n-a-b):
                    d=n-a-b-c; count+=1
                    p=distance_coeffs(a,b,c,d)
                    assert p==determinant_poly(matrix(a,b,c,d))
                    r=split(p,2*n-1)
                    if r is not None: witnesses.append((n,(a,b,c,d),r))
                    if a>=2: assert (a,b,c,d) in inverse_distance(p)
    assert count==10626
    assert witnesses==[(24,(1,8,3,12),[-4,0,3,27]),(24,(6,3,8,7),[-4,2,3,35])]
    y,u=5,1; pell=[]
    for j in range(80):
        assert y*y-27*u*u==-2
        assert (u%4==3)==(j%4 in (1,2))
        if u%4==3:
            n=(u+1)//4
            r=[2*n-1,-3*n,(24*n-7+y)//2,(24*n-7-y)//2]
            sizes=(2*n,9*n-3,2*n,6*n-3)
            assert all(t>0 for t in sizes)
            assert poly_from_roots(r)==determinant_poly(matrix(*sizes))
            pell.append(n)
        y,u=26*y+135*u,5*y+26*u
    assert pell[:2]==[13,663]
    for n in range(100):
        for a,b in [(12*n+8,(n+1)*(12*n+9)),(12*n+11,(n+1)*(12*n+15))]:
            assert 12*b==(a+4)*(a+1)
            assert determinant_poly(matrix(a,b,2,4,minimum=True))==poly_from_roots([1,2*a+7,a,-a-1])
    print('Exact words checked:',count,'; order-24 witnesses:',witnesses)
    print('Pell members checked:',len(pell),'; first parameters:',pell[:2])
    print('MIN eccentricity members checked: 200; inverse checked on every genuine word through order 24')

if __name__=='__main__': main()

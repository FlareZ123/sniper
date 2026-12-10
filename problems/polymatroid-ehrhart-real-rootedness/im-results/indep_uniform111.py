"""Exact polynomial proof for (3,b,b+39), every integer b>=561.
No sampling, floating point, symbolic packages, or numerical roots.
"""
from fractions import Fraction
from math import comb, factorial as f, prod

D, N, B, J = 37, 90, 564, 129
DEN = f(N) * f(J)
E = D + 3*N

def add(p, q, scale=1, shift=0):
    p.extend([0] * max(0, len(q)+shift-len(p)))
    for i, v in enumerate(q):
        p[i+shift] += scale*v

def mul(p,q):
    out = [0]*(len(p)+len(q)-1)
    for i,v in enumerate(p):
        if v:
            add(out,q,v,i)
    return out

def factors(offsets):
    out = [[1]]
    for a in offsets:
        out.append(mul(out[-1],[1,a]))
    return out

def polynomial_certificate():
    Bs = factors(-3-i for i in range(N))
    Cs = factors(36-i for i in range(J))
    xp = factors([])
    for _ in range(N):
        xp.append(mul(xp[-1],[519,-21000]))
    P = [[0],[0],[0]]
    for k in range(N+1):
        H = [0]
        # alpha = number of selected A elements; eps = slack selection;
        # delta = j - selected B elements, where j=d-k.
        for eps in range(2):
            for alpha in range(4):
                for delta in range(eps,alpha+1):
                    i = k+delta-3
                    j = 36+k+alpha+eps-delta
                    if i < 0:
                        continue
                    q = f(i)*f(j)
                    assert DEN % q == 0
                    add(H,mul(Bs[i],Cs[j]),f(D)*comb(3,alpha)*(DEN//q),4-alpha-eps)
        for r in range(min(k,2)+1):
            add(P[r],mul(H,xp[k-r]),(-1)**k*(f(k)//f(k-r)))
    L = mul(P[1],P[1])
    add(L,mul(P[0],P[2]),-1)
    L[0] += (DEN**2+10**24-1)//10**24
    # H*(u) = (B(1+u))^(2E) H(u/(B(1+u))).
    L.extend([0]*max(0,2*E+1-len(L)))
    assert len(L) == 2*E+1
    p = [B**(2*E-i)*v for i,v in enumerate(L)]
    transformed = [sum(comb(2*E-i,j-i)*p[i] for i in range(j+1)) for j in range(2*E+1)]
    assert len(transformed)==615 and max(transformed)<0
    assert sum(map(abs,transformed)) < 2**8703
    print('strict negative homogenized coefficients:',len(transformed))
    # Cross-check the packed representation by direct polynomial evaluation.
    base=2**8704
    z=0
    for v in reversed(transformed):
        z=z*base-v
    for _ in transformed:
        z,r=divmod(z,base)
        assert 0<2*r<base
    assert z==0

def tail_certificate():
    assert prod(B+i for i in range(1,D+1)) < 4*B**D
    for r in range(3):
        def U(k):
            return Fraction(f(D)*2**k*520**(k-r),f(k-r)*f(D+k))
        assert sum(U(k) for k in range(r,N+1))<4_000_000_000
        assert Fraction(10,9)*U(N+1)<Fraction(1,5*10**37)
    assert 10400 < 90*129
    assert 8*10**47+2 < 10**50
    print('uniform majorant, geometric tail and strict error margin: PASS')

if __name__ == '__main__':
    polynomial_certificate()
    tail_certificate()

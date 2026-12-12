"""Exact universal degree-three weighted Jacobi discriminant certificate.
Run with Python 3 / SymPy 1.14.0. Every coefficient is in ZZ.
The printed triples (e,h,g,m) represent m*(X^h+X^g-2*X^e).
"""
from math import comb
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

R,c,i,j,u,v,w,z = ring("c,i,j,u,v,w,z", ZZ)
s = u+v+w+z
r1,r2,r3 = u-v-w-z, u+v-w-z, u+v+w-z

def rf(x,k):
    p = R.one
    for l in range(k):
        p *= x+l
    return p

def coefficient_vector(n,a,b):
    out = [R.zero]*(n+1)
    for k in range(n+1):
        cf = comb(n,k)*rf(a+k,n-k)*rf(b+n-k,k)
        for h in range(k+1):
            for l in range(n-k+1):
                out[h+l] += cf*comb(k,h)*(-1)**(k-h)*comb(n-k,l)
    return out

def discriminant(a,b):
    p = [-r1*r2*r3,r1*r2+r1*r3+r2*r3,-(r1+r2+r3),R.one]
    q = [R.zero]*4
    for k in range(4):
        for l,t in enumerate(coefficient_vector(k,a,b)):
            q[l] += p[k]*2**(3-k)*rf(c+k,3-k)*t*s**(k-l)
    D,C,B,A = q
    return B**2*C**2-4*A*C**3-4*B**3*D-27*A**2*D**2+18*A*B*C*D

def verify(case,a,b,expected_count,expected_negative,expected_pure):
    F = discriminant(a,b)
    neg = sorted((e,k) for e,k in F.items() if k<0)
    assert len(F)==expected_count and len(neg)==expected_negative
    rem = dict(F)
    cert = []
    for e,k in neg:
        assert k%2==0 and rem[e]==k
        need = -k//2
        options = []
        for h,hh in rem.items():
            if h>=e or hh<=0:
                continue
            g = tuple(2*x-y for x,y in zip(e,h))
            if min(g)<0:
                continue
            cap = min(hh,rem.get(g,0))
            if cap>0:
                options.append((cap,h,g))
        for cap,h,g in sorted(options,reverse=True):
            amt = min(need,cap,rem.get(h,0),rem.get(g,0))
            if amt<=0:
                continue
            assert h!=g and tuple(x+y for x,y in zip(h,g))==tuple(2*x for x in e)
            rem[h]-=amt
            rem[g]-=amt
            rem[e]+=2*amt
            need-=amt
            cert.append((e,h,g,amt))
            if not need:
                break
        assert need==0 and rem[e]==0
    assert len(cert)==expected_negative
    assert all(k>=0 for k in rem.values())
    pure = [rem.get(tuple(6 if k==l else 0 for k in range(7)),0) for l in range(3,7)]
    assert pure==expected_pure and min(pure)>0
    # Reconstruct the original polynomial independently from the nonnegative
    # remainder and all explicitly nonnegative AM-GM terms.
    reconstructed = dict(rem)
    for e,h,g,m in cert:
        assert m>0 and tuple(x+y for x,y in zip(h,g))==tuple(2*x for x in e)
        for t,k in ((h,m),(g,m),(e,-2*m)):
            reconstructed[t]=reconstructed.get(t,0)+k
    assert {e:k for e,k in reconstructed.items() if k}==dict(F)
    print(case, "terms", len(F), "AM-GM terms", len(cert))
    for term in cert:
        print(term)
    print("positive pure-gap coefficients:",pure)

if __name__=="__main__":
    verify("I",c+2+i,c+2+j,19833,20,[5607014400,9248980992,9248980992,5607014400])
    verify("II",c+1,c+2+j,4490,5,[114462720,1595576320,2552483840,2284277760])

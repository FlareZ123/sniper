"""Exact scalar-orbit arithmetic for four-dimensional Sidon spaces in F_(5^9).
Geometry and orbit-count justification: ../im-results/square-geometry-agent20.md.
No external libraries or field-point census in F_(5^9) required.
"""
from collections import Counter
from fractions import Fraction

def trace_powers(q,t,n):
    s=[2,t]
    for _ in range(2,n+1):
        s.append(t*s[-1]-q*s[-2])
    return s

def counts(q):
    assert q==5 # short Weierstrass arithmetic below uses the prime field
    h=2*q*q*(q**4-1)
    tcount=Counter()
    for a in range(q):
        for b in range(q):
            if (4*a**3+27*b*b)%q:
                n=1+sum((y*y-x**3-a*x-b)%q==0
                        for x in range(q) for y in range(q))
                tcount[q+1-n]+=1
    assert sum(tcount.values())==q*(q-1)
    smooth=0
    smooth_points=0
    smooth_rank8=Fraction(0)
    for t,k in sorted(tcount.items()):
        s=trace_powers(q,t,9)
        n9=q**9-q**3-s[9]+s[3]
        count=Fraction(h*k*(q+t),2*(q-1))
        assert count.denominator==1
        count=int(count)
        smooth+=count
        smooth_points+=count*n9
        smooth_rank8+=Fraction(k*n9,q-1)
        print('trace',t,'models',k,'smooth_curves',count,'degree9_geom_points',n9)
    singular_types=[Fraction(h*q,4),Fraction(h*(q-2),4),Fraction(h,2)]
    assert all(v.denominator==1 for v in singular_types)
    singular=int(sum(singular_types))
    assert smooth==h*q*q//2
    assert singular==h*q//2
    # Independent factorization of Frobenius-invariant (2,2) divisors:
    # unordered pair of rational (1,1) divisors, orbit of two non-rational
    # irreducible (1,1)'s, or orbit of four ruling lines.
    a=(q+1)*(q*q+1)
    reducible=a*(a+1)//2+(q*q*(q**4-1)-q*(q*q+1))//2+(q**4-q*q)//2
    total=(q**9-1)//(q-1)
    assert smooth+singular+reducible==total
    nd=q**18-q**10*(q*q+1)+q**4
    singular_points=singular*(q**9-q**3)
    residual=nd-smooth_points-singular_points
    assert residual%h==0
    sidon=residual//h
    rank8=smooth_rank8+Fraction(q*(q**9-q**3),q-1)
    assert rank8==Fraction(q*q*(q**9-q**3),q-1)
    progression=Fraction(q**9-q**3,q*(q*q-1))
    print('H',h,'smooth',smooth,'singular types',singular_types,'reducible',reducible,'total',total)
    print('nondegenerate',nd,'bad smooth',smooth_points,'bad singular',singular_points)
    print('Sidon scalar classes',sidon,'rank8 E-span3 scalar classes',rank8,'progression scalar classes',progression)
    assert sidon==92960460 and rank8==12206250 and progression==16275

if __name__=='__main__':counts(5)

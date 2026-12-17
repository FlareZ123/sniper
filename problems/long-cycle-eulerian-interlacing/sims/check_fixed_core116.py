#!/usr/bin/env python3
"""Independent exact alphabet and finite Eulerian-gap checks (stdlib only).
No numeric root approximations or external solver. Fractions are exact.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb, factorial, gcd


def primitive_words(j, q):
    # Partition all q^j words by least period dividing j.
    a = [0]*(j+1)
    for i in range(1, j+1):
        a[i] = q**i - sum(a[d] for d in range(1, i) if i%d == 0)
        assert a[i] % i == 0
    return a[j]


def alphabet(part, q):
    out = 1
    for j,m in Counter(part).items():
        # Polynomial multiset binomial, including negative q.
        z = primitive_words(j,q)//j
        for r in range(m): out *= z+r
        out //= factorial(m)
    return out


def h(part, sigma, q):
    n = sum(part)
    scale = 1
    for j,m in Counter(part).items(): scale *= j**m*factorial(m)
    return Q(q*scale*sigma**n*alphabet(part,sigma*q), q**n)


def desc(part):
    n=sum(part)
    # multiply series directly by (1-t)^(n+1), not triangular inversion.
    f=[alphabet(part,q) for q in range(1,n+2)]
    d=[sum((-1)**i*comb(n+1,i)*f[k-i] for i in range(k+1)) for k in range(n+1)]
    assert d[0] == d[-1] == d[-2] == 0 and d[1] > 0 and d[-3] > 0
    assert min(d) >= 0
    assert sum(d) == factorial(n)//prod(j**m*factorial(m) for j,m in Counter(part).items())
    return d[1:-2]


def prod(xs):
    z=1
    for x in xs: z*=x
    return z


def trim(p):
    while p and p[-1] == 0: p.pop()
    return p


def prim(p):
    p=trim(p)
    if not p:return p
    g=0
    for x in p:g=gcd(g,x)
    return [x//g for x in p]


def sgn(x):return (x>0)-(x<0)


def sturm(p):
    a=prim(p[:]); b=prim([i*a[i] for i in range(1,len(a))]); seq=[a,b]
    while len(b)>1:
        # Fraction-free positive rescaling of the remainder.
        c=a[:]
        while c and len(c)>=len(b):
            v=c[-1]; g=b[-1]; k=len(c)-len(b)
            c=[abs(g)*x for x in c]
            for i,x in enumerate(b):c[i+k]-=sgn(g)*v*x
            c=prim(c)
        if not c:break
        a,b=b,[-v for v in c]; seq.append(b)
    return seq


def val(p,x):
    # homogeneous Horner, sign of p(a/b) for b>0
    a,b=x.numerator,x.denominator
    y=p[-1]; z=1
    for v in p[-2::-1]:z*=b; y=y*a+v*z
    return sgn(y)


def var(signs):
    s=[v for v in signs if v]
    return sum(a!=b for a,b in zip(s,s[1:]))


def v_at(seq,x):
    if x is None: return var(sgn(p[-1])*(-1)**(len(p)-1) for p in seq)
    return var(val(p,x) for p in seq)


def eulerian(m):
    a=[1]
    for k in range(2,m+1):
        b=[0]*k
        for i,v in enumerate(a):
            b[i]+=(i+1)*v; b[i+1]+=(k-i-1)*v
        a=b
    return a


def interval_val(p,l,r):
    lo=hi=Q(p[-1])
    for c in p[-2::-1]:
        terms=[lo*l,lo*r,hi*l,hi*r]
        lo=min(terms)+c; hi=max(terms)+c
    return 1 if lo>0 else -1 if hi<0 else 0


def finite_witness(part,sigma):
    n=sum(part)
    p=desc(part)
    st=sturm(p)
    count=v_at(st,None)-v_at(st,Q(0))
    assert count==len(p)-1 and len(st[-1])==1
    # Reverse the class polynomial for the negative sigma; the reference
    # Eulerian polynomial is reciprocal. Isolate root #2 from zero using
    # Sturm counts at -1 and 0, not approximate roots nor previous rows.
    if sigma<0:p=p[::-1]
    a=eulerian(n-1); st=sturm(a); v0=v_at(st,Q(0))
    def right_count(x):return v_at(st,x)-v0
    l,r=Q(-1),Q(0)
    assert right_count(l)>=2 and right_count(r)==0
    for steps in range(1,500):
        mid=(l+r)/2
        assert val(a,mid)!=0, 'unexpected exact reference root'
        if right_count(mid)>=2:l=mid
        else:r=mid
        if right_count(l)==2 and right_count(r)==1 and interval_val(p,l,r)==1:
            # Expected sign at second root from zero is negative.
            print('finite n=%d degree=%d: %d distinct negative roots, strict wrong sign at second %s Eulerian root, dyadic bracket in %d steps'%(n,len(p)-1,count,'reversed' if sigma<0 else 'forward',steps))
            return
    raise AssertionError('failed to isolate wrong sign')


def main():
    for part,sigma in [([4]*3+[5]*3+[7]*3,1),([4]*3+[6]*3+[10],-1)]:
        assert all(m <= primitive_words(j,2)//j for j,m in Counter(part).items() if j%2)
        diff=h(part,sigma,2)-h(part,sigma,3)
        assert diff>0
        print('n=%d exact h(2)-h(3) ='%sum(part),diff)
        finite_witness(part,sigma)
    # A two-alphabet test fails at q=3 even when both signs increase at q=2.
    part=[2]*4+[3]*2+[4]
    assert all(m <= primitive_words(j,2)//j for j,m in Counter(part).items() if j%2)
    for s,k in [(1,2),(-1,2),(-1,3),(-1,4)]:
        d=h(part,s,k+1)-h(part,s,k)
        assert d>0 if k==2 else d<0
        print('n=18 increment',s,k,d)
    print('PASS independent exact witnesses')

if __name__=='__main__':main()

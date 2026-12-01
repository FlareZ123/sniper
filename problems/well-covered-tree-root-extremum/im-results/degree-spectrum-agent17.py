#!/usr/bin/env python3
"""Exact scalar-potential margins for all bounded-degree growth exponents."""
from fractions import Fraction as Q

def log_unit(x):
    assert 1 <= x <= 2
    t=(x-1)/(x+1); n=36
    s=2*sum((t**(2*j+1)/Q(2*j+1) for j in range(n)),Q(0))
    return s,s+2*t**(2*n+1)/(Q(2*n+1)*(1-t*t))

LOG2=log_unit(Q(2))
def log_box(x):
    assert x>0
    k=0
    while x>2: x/=2; k+=1
    while x<1: x*=2; k-=1
    l,u=log_unit(x); a,b=LOG2
    return l+min(k*a,k*b),u+max(k*a,k*b)

def root_box(b):
    d=2**64; lo=0; hi=d; rhs=d**(b+1)
    while hi-lo>1:
        m=(lo+hi)//2
        if m*(d+m)**b<rhs: lo=m
        else: hi=m
    assert lo*(d+lo)**b<rhs<hi*(d+hi)**b
    return Q(lo,d),Q(hi,d)

last=Q(0)
for b in range(5,76):
    l,u=root_box(b); p=l/(1+l); P=u/(1+u)
    B=log_box(Q(b))[0]/log_box(1/p)[1]
    C=log_box(Q(b))[1]/log_box(1/P)[0]
    Llo=-log_box(u)[1]; Lhi=-log_box(l)[0]
    assert 1<B<C<Q('1.353') and 1<b*p<b*P<Q('3.085')
    alpha_lo=1-1/B; alpha_hi=1-1/C
    assert last<alpha_lo; last=alpha_hi
    # c is the affine offset, not the clipped correction of the old proof.
    clo=(1+b*p)/(C*(1-p))-Lhi
    chi=(1+b*P)/(B*(1-P))-Llo
    if b<=74:
        assert 0<clo<chi
        # H'(L*)<0, multiplying through by beta(1-p).
        assert (b*P-1)*(C-1)<1
    else:
        assert clo<chi<0
    # Positive fixed point lies strictly between two reciprocal integer seeds;
    # both seeds can be attached without exceeding b+1, even after modification.
    assert l>Q(1,b)
    j=(1/u).numerator//(1/u).denominator
    assert 1<=j<b and Q(1,j+1)<l<u<Q(1,j)
    if b in [5,6,10,20,50,73,74,75]:
        print('b',b,'alpha interval',float(alpha_lo),float(alpha_hi),'offset interval',float(clo),float(chi))
# b<=4: c=3/2 and beta=1; derivative maximum at L0>log(31/10).
assert log_box(Q(31,10))[1] < Q(82,31)-Q(3,2)
assert Q(20,31)-log_box(Q(41,31))[0] < Q(3,8)-Q(1,200)
assert LOG2[1]<Q(7,10)
print('PASS: 70 positive affine offsets; negative offset at 75; 71 strictly ordered exponents; subcritical margin 1/200.')

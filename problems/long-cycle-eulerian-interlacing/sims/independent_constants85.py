"""Independent exact constants for A35: construct signed log coefficients
by divisor recurrences, sum in length/loss coordinates, and bound the tail.
No floating point or root approximation."""
from fractions import Fraction as Q
from math import gcd

L=256
# Mobius inverse of the constant divisor-sum function, independently of prime factorization.
mu=[0]*(L+1);mu[1]=1
for j in range(2,L+1):
    mu[j]=-sum(mu[d] for d in range(1,j) if j%d==0)
assert all(x in (-1,0,1) for x in mu)
vs=[Q(4,5),Q(93,100)]
maxima=[ [Q(0),Q(0)] for _ in range(2)]
for k in range(3,58):
    # Accumulate uncollected primitive and repetition terms into actual (i,h) cells.
    coeff={}
    for j in range(k,L+1):
        for d in range(1,j+1):
            if j%d or not mu[d]:continue
            for b in range(1,L//j+1):
                i=j*b; h=j//d
                if i==h:continue
                coeff[i,h]=coeff.get((i,h),0)+mu[d]
    assert all(not a or (h<k and i-h>=((i+1)//2)) for (i,h),a in coeff.items())
    for t,v in enumerate(vs):
        c=sum((Q(abs(a),i)*v**(i-h) for (i,h),a in coeff.items() if a),Q(0))
        # first omitted length L+1; at most k-1 nonzero h and abs divisor sum <= k-1.
        c+=Q((k-1)**2,L+1)*v**(L-k+2)/(1-v)
        group=0 if k<=7 else 1
        maxima[group][t]=max(maxima[group][t],c)
        assert c < ((Q(672,1000),Q(1573,1000)),(Q(365,1000),Q(255,100)))[group][t], (k,t)
    if k<=7:
        p=[Q(1)]+[Q(0)]*(k-1)
        for m in range(k,20+k):p.append(sum(p[:m-k+1],Q(0))/m)
        assert min(p[20:20+k])*201>=max(p[20:20+k])*200
print('PASS collected log majorants (lengths 1..256, 55 cutoffs), recurrence windows')
# Rational upper bound from (1-x/N)^(-N), by -log(1-y)>=y.
def exp_hi(x):return (1-x/256)**(-256)
v,V=vs;s0=Q(179,200)
assert v<=s0*s0 and v**58< Q(1,2) and (v/s0)**58<Q(1,40)
assert 117*5*s0**58<1 and 119*s0<117
assert Q(201,200)*(exp_hi(Q(672,1000))-1)+14*(v/V)**55*(exp_hi(Q(1573,1000))-1)<1
assert 2*(exp_hi(Q(365,1000))-1)+114*(v/V)**64*(exp_hi(Q(255,100))-1)<Q(971,1000)
# Independently sum a longer initial pole range, with integral tail from ell=15.
for scale,lim in [(16,Q(4,3)),(8,Q(11,10))]:
    c=sum((ell*Q(scale,scale+ell*ell-1)**6 for ell in range(1,15,2)),Q(0))
    c+=scale**6*(Q(1,15**11)+Q(1,20*15**10))
    assert c<lim
m=128;n=m+1;R=Q(63,25);B=Q(2,25)
assert Q(25,4)*m+10<R*R*n and R*R>Q(25,4)
assert Q(31,10)**2>Q(3,2)*R*R and Q(31,10)>Q(6,5)*R
assert (R/v)**2*Q(n,m*(m-1))<B
assert (R/v)**2*Q(n,(m//2)**2)<Q(4,9)
assert (R/v)**2*Q(n,(m-2)**2)<Q(1,4)
assert Q(11,4)**2*(R/v)**2*Q(n,m*m)<Q(16,25)
assert R*R*n/8<m
assert Q(25,36)*m*m*n*Q(4,5)**m<Q(1,1000)**2
assert Q(4,5)*Q((m+1)*(m+2),m*m)<1
assert Q(10,7)**2>2 and 1-Q(1,30)**2>Q(9,10)**2
assert Q(10,7)*Q(4,3)*B+Q(1,1000)<Q(1,5)
assert 2*Q(5,8)**3==Q(125,256)<Q(1,2)
assert Q(3,2)*Q(5,8)<1 and Q(25,256)<Q(1,10)
# e^2>7 and e^4>50 by positive Taylor partial sums.
from math import factorial
assert sum(Q(2**j,factorial(j)) for j in range(6))>7
assert sum(Q(4**j,factorial(j)) for j in range(9))>50
Ltail=2*(Q(1,49**2)+Q(3,49))
assert Ltail==Q(296,2401)
assert Q(1,2)-3*(Q(2,50)+Ltail)>0
assert Q(9,10)-Q(11,10)*Q(2,7)-3*Ltail>0
print('PASS analytic constants and all three coefficient-majorant regimes')

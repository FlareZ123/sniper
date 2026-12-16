#!/usr/bin/env python3
"""Independent exact rational bounds for unpenalized profiles and all-order induction."""
from fractions import Fraction as Q
from math import comb
A=Q(132471795724474,10**14); B=Q(132471795724475,10**14)
assert A**3-A-1<0<B**3-B-1
H=1/A; R=H**2; S=H**3
q=Q(993,1000); beta=Q(9961,10000); K=Q(5,2)
# Unary invariants and all branch counts.
assert S*H<R
assert R+H*S<q
assert 4*H**5<q and Q(5,4)*H<1<Q(4,3)/B
assert Q(3,2)*R<1
assert 2*R*(1-q)+H*q*q<q
assert 2*R*R+H*S*S<q
# F=z+t+x<=1, one leaf, k=2 or 3 (multiaffine corners).
for k in (2,3):
    for j in range(k):
        assert S**(j+1)+R**k+H*R**(k-1)*j < 1
assert S+R**4+3*H*R**3<1
assert Q(4,3)*R<1
# F<=1, no leaves: secant slope estimate for all k>=2.
assert 2*R*R+S*S<1
# D <= K*p^n; j children with D_i>0 have size >=3.
for k in range(2,13):
    for j in range(k+1):
        d=K*j*S**(j-1)*H**(k-j+1) if j else 0
        for a in range(3):
            b=2-a
            if a<=j and b<=k-j:
                d+=H**3*comb(j,a)*comb(k-j,b)*S**(j-a)*H**(k-j-b)
        assert d<K,(k,j,float(d))
assert K*13*H**13+comb(13,2)*H**14<K
assert Q(14,12)*H<1
# Markov norm scalar comparison; pi_1=pi_3 and pi_2.
dmax=2*B+R; dmin=2*A+1/B**2
pi=A/dmax; pi2=1/B**2/dmax; cmax=B**2/dmin
assert pi>Q(1,4) and R*R/pi+S*S/pi2<Q(49,25)
assert H<q
assert q*Q(100001,100000)+2*R*A**(-77)/(1-H)**2<Q(999,1000)
assert Q(7,5)*beta**159+2*R*159*A**(-83)<Q(999,1000)
assert Q(160,159)**2<A
assert Q(100001,100000)*Q(999,1000)<Q(9996,10000)**2
edge=cmax*Q(9996,10000)+2*K*A**(-77)
assert edge<Q(545,1000)
T=159*(1+(B**76-1)/76)
centroid=H*beta**159+(K*T+H*H*T*T/2)*A**(-160)
assert centroid<Q(545,1000)
# Path lower bound using scalar recurrence, independent of matrix J^50.
P=[0,1,1,1]
for n in range(4,55):P.append(P[n-2]+P[n-3])
for n in (52,53,54):assert Q(P[n])>Q(545,1000)*B**n
print('PASS independent unpenalized induction, D bound, Markov norm, edge/centroid estimates and scalar path base')
print('edge upper',float(edge),'centroid upper',float(centroid))

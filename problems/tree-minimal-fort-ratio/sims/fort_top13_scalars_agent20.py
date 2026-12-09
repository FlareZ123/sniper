#!/usr/bin/env python3
"""Exact scalar certificate for eventual top thirteen distinct minimal-fort counts."""
from fractions import Fraction as Q
A=Q(132471795724474,10**14);B=Q(132471795724475,10**14)
assert A**3-A-1<0<B**3-B-1
H=1/A;Hlo=1/B;R=H**2;Rlo=Hlo**2;S=H**3;Slo=Hlo**3
q=Q(993,1000);v=Q(861,1000);u=Q(915,1000);K=Q(5,2)
g=4*H**5;glo=4*Hlo**5;g2=3*H**4;g2lo=3*Hlo**4;g5=5*H**6;g5lo=5*Hlo**6
assert g2<glo<1 and g5<g2lo and u<g5lo
assert g*(H+(1-Hlo)/2)<v and 2*H**3<v and 6*H**7<v
assert Q(7,6)*H<1 and Q(5,4)*H<1<Q(4,3)*Hlo
assert S+R*R<v and 2*R*(1-q)+S*q*q<v and 2*R*R+S**3<v
# One leaf: k=2, exact other child of size2, otherwise n_other>=3.
assert H**5+2*H**4<u and S+R*S+(H-Slo)*R<u
# k>=3 multiaffine bound maximized at j=0 or j=k-1; decreases in k.
assert max(S+R**3,S**3+R**3+2*H*R**2)<u
assert Q(3,2)*R<1
# No leaf, small child <=3.
for a,w,z in [(R,R,S),(2*S,S,0),(S+H**5,S,H**4)]:
    assert a*g+w*(1-glo)+z*R<u
assert 2*R/(1+Slo)<1
# All children >=4 and at least one not a bare 3-,4-,5-leaf star.
rho=2*R*H**4/(1-S*S);U=v*g
assert rho<1 and Q(3,2)*H**4<1 and U+rho*(1-U)<u
# Excluded products: any 5-star with another factor, >=5 factors, or >=2 3-stars among four factors.
assert max(g*g5,g**5,g*g*g2*g2)<u
assert glo**3*g2lo>u
# Exact ordering of thirteen forms by their counts, including constant terms.
forms=[(1,0,0),(4,5,6),(3,4,3),(16,10,12),(12,9,9),(9,8,6),(64,15,18),(48,14,15),(36,13,12),(5,6,10),(27,12,9),(256,20,24),(192,19,21)]
P=[0,1,1,1]
for n in range(4,123):P.append(P[n-2]+P[n-3])
for (a,s,d),(b,t,e) in zip(forms,forms[1:]):
    for n in (120,121,122):assert a*P[n-s]-b*P[n-t]>abs(d-e)
# Leaf penalty and entrywise Perron upper for a long degree-two segment.
L=471; b=Q(996,1000);lower=Q(545,1000)*glo**3*g2lo
assert (K+H)*b**(L-2)<lower
J=((0,1,1),(0,0,1),(1,0,0));M=tuple(tuple(int(i==j) for j in range(3)) for i in range(3))
dmax=2*B+R;dmin=2*A+Rlo;cmax=B**2/dmin;vl=(A,Hlo,Q(1));wl=(Q(1),Hlo,A)
found=None
for ell in range(1,51):
    M=tuple(tuple(sum(M[i][k]*J[k][j] for k in range(3)) for j in range(3)) for i in range(3))
    alpha=max(Q(M[i][j])*dmax/(A**ell*vl[i]*wl[j]) for i in range(3) for j in range(3))
    bound=alpha*cmax*u+2*K*A**(-ell-1)
    if bound<lower:found=(ell,alpha,bound);break
assert found
ell,alpha,bound=found
cutoff=(2*(L-1)-2)+(ell-1)*(2*(L-1)-3)+1
print('PASS top13 scalars, cutoff',cutoff,'ell',ell,'alpha',float(alpha),'upper',float(bound),'lower',float(lower))

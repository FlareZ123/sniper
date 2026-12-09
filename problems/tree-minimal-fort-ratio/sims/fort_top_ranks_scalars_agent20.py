#!/usr/bin/env python3
"""Exact rational scalars for sharp third place and eventual tied fourth place."""
from fractions import Fraction as Q
from math import comb
A=Q(132471795724474,10**14); B=Q(132471795724475,10**14)
assert A**3-A-1<0<B**3-B-1
H=1/A; Hlo=1/B; R=H**2; Rlo=Hlo**2; S=H**3; Slo=Hlo**3
q=Q(993,1000); u=Q(956,1000); v=Q(93,100); beta=Q(997,1000); K=Q(5,2)
g=4*H**5; glo=4*Hlo**5; g2=3*H**4; g2lo=3*Hlo**4
dmax=2*B+R; dmin=2*A+Rlo; cmax=B**2/dmin
pi=A/dmax; pi2=Rlo/dmax
assert g2<glo<1 and g*g<g2lo and g*g2<u and g**3<u
# x+y and x+t: only the bare 3- and 4-leaf stars can reach .93.
assert H<v and R+H*S<v and S+R*R<v
assert Q(5,4)*H<1<Q(4,3)*Hlo
assert 2*H**3<v and 5*H**6<v
assert g*(H+(1-Hlo)/2)<v
assert 2*R*(1-q)+H*q*q<v and 2*R*R+H*S*S<v
assert Q(3,2)*R<1
# F with one leaf: corners at k=2,3; all k>=4 by monotonicity.
for k in (2,3):
    for j in range(k):
        assert S**(j+1)+R**k+H*R**(k-1)*j<u
assert S*q**3+(R+3*H)*R**3<u
assert Q(4,3)*R<1
# F with no leaves, one child of size 2 or 3. a=x+t, w=p^(-size).
# Upper bounds use a,g,w,z upper and lower g for 1-g; w<=a exactly.
for a,w,z in [(R,R,S),(2*S,S,0),(S+H**5,S,H**4)]:
    assert a*g+w*(1-glo)+z*R<u
assert 2*R/(1+Slo)<1
# F with all children >=4 and at least one not a bare special star.
rho=2*R*H**4/(1-S*S)
assert rho<1 and Q(3,2)*H**4<1
U=v*g
assert U+rho*(1-U)<u
# New norm induction: large root with child >=87, all branching roots bad2.
E=2*R*A**(-87)/(1-H)**2
allnorm=Q(100001,100000) # conservative bound on sqrt(1.00001)
branch=Q(981,1000); bad=Q(970,1000)
assert max(v,g*g,H)*allnorm+E<bad
assert g*branch+E<bad
# For single bare star j=3 or 4 and large endpoint path, z>2/5.
assert Q(545,1000)/B>Q(2,5)
for j,gj in [(3,g2),(4,g)]:
    # Squared normalized path norm after suppressing third coordinate by 1/j.
    assert gj**2*(Q(100001,100000)-(1-Q(1,j*j))*Q(4,25))<(bad-E)**2
assert pi>Q(1,4) and R*R/pi+S*S/pi2<Q(49,25)
# All children <=86, n>=184.
n0=184;m0=87
assert Q(7,5)*beta**(n0-1)+2*R*(n0-1)*A**(-(n0-m0))<bad
assert Q(n0,n0-1)**2<A
# Global edge/centroid upper bounds strictly below W3, hence also W4.
edge=cmax*max(branch**2,bad*allnorm)+2*K*A**(-m0)
T=(n0-1)*(1+(B**(m0-1)-1)/(m0-1))
centroid=H*beta**(n0-1)+(K*T+H*H*T*T/2)*A**(-n0)
assert edge<Q(545,1000)*g2lo and centroid<Q(545,1000)*g2lo
# Fourth-rank simultaneous induction: all large branching roots have norm <.958.
bad1=Q(975,1000); bad3=Q(958,1000)
assert max(v,g*g2,g**3,H)*allnorm+E<bad3
assert g*bad1+E<bad3 and g2*branch+E<bad3 and g*g*branch+E<bad3
# For good-four stems of size >=87, z>=.545*g/p >3/8; endpoint path z>2/5.
assert Q(545,1000)*glo/B>Q(3,8)
for gj,j,zlow in [(g,4,Q(3,8)),(g2,3,Q(2,5)),(g*g,16,Q(2,5))]:
    assert gj**2*(Q(100001,100000)-(1-Q(1,j*j))*zlow*zlow)<(bad3-E)**2
assert Q(7,5)*beta**(n0-1)+2*R*(n0-1)*A**(-(n0-m0))<bad3
edge4=cmax*max(branch*bad1,bad3*allnorm)+2*K*A**(-m0)
assert edge4<Q(545,1000)*glo**2 and centroid<Q(545,1000)*glo**2
print('fourth Markov edge/centroid',float(edge4),float(centroid))
# The order between W4 and W3 and between W3 and the tied fourth shapes.
P=[0,1,1,1]
for n in range(4,200):P.append(P[n-2]+P[n-3])
for m in (82,83,84):assert 4*P[m]>3*P[m+1]
for m in (77,78,79):assert 3*P[m+6]>16*P[m]+9
# The difference recurrence ensures strict >9 thereafter, since previous two >9.
assert 3*P[82]>16*P[76]+9
# Fourth rank: accepted leaf penalty, then Perron entrywise comparison.
b=Q(996,1000); fourth_lower=Q(545,1000)*glo**2
L=458
assert (K+H)*b**(L-2)<fourth_lower
J=((0,1,1),(0,0,1),(1,0,0))
M=tuple(tuple(int(i==j) for j in range(3)) for i in range(3))
vl=(A,Hlo,Q(1));wl=(Q(1),Hlo,A)
found=None
for ell in range(1,41):
    M=tuple(tuple(sum(M[i][k]*J[k][j] for k in range(3)) for j in range(3)) for i in range(3))
    alpha=max(Q(M[i][j])*dmax/(A**ell*vl[i]*wl[j]) for i in range(3) for j in range(3))
    bound=alpha*cmax*u+2*K*A**(-ell-1)
    if bound<fourth_lower:
        found=(ell,alpha,bound);break
assert found is not None
ell,alpha,bound=found
# L<=457 gives <=912 skeleton vertices and <=911 skeleton edges.
cutoff=(2*(L-1)-2)+(ell-1)*(2*(L-1)-3)+1
print('PASS top-ranks scalars; third edge/centroid',float(edge),float(centroid))
print('fourth cutoff',cutoff,'ell',ell,'alpha',float(alpha),'upper',float(bound),'lower',float(fourth_lower))

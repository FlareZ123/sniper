from fractions import Fraction as Q
from math import comb
l=Q(132471795724474,10**14); h=Q(132471795724475,10**14)
assert l**3-l-1<0<h**3-h-1
r=l**-2; s=l**-3; il=h**-1; iu=l**-1
# Use interval outward bounds, and identities where they help.
rl=h**-2; sl=h**-3
b=Q(999,1000);q=Q(984,1000);u=Q(991,1000)
assert q+(1-q)*iu<Q(997,1000)<b
assert Q(5,4)<l*b<h*b<Q(4,3)
assert 4/(l**5*b**3)<q
assert q+(1-u)*iu<u
assert 2*r/(2-r)<Q(4,5)
assert 3*r/2<b
assert Q(4,5)<(b-u)/(1-u)*b
assert s**2+r**2+r*iu<b
assert s+r**3<b*b and s**2+r**3+2*r*r*iu<b*b
assert s+(r+3*iu)*(r/b)**3<1
assert 4*r/(3*b)<1
# Exact global constant and original leaf count.
x=1/(l*b);C=iu+r*((1+4*x+x*x)/(1-x)**4-1)
assert C<735 and 735*b**7499<sl
J=((0,1,1),(0,0,1),(1,0,0)); M=tuple(tuple(int(i==j) for j in range(3)) for i in range(3))
for _ in range(60):M=tuple(tuple(sum(M[i][k]*J[k][j] for k in range(3)) for j in range(3)) for i in range(3))
vlow=(l,il,Q(1)); vhigh=(h,iu,Q(1)); ulow=(Q(1),il,l); uhigh=(Q(1),iu,h)
dl=2*l+rl;dh=2*h+r;eps=Q(1,10000)
for i in range(3):
 for j in range(3):
  assert (1-eps)*h**60*vhigh[i]*uhigh[j]/dl<M[i][j]<(1+eps)*l**60*vlow[i]*ulow[j]/dh
cl=l*l/dh;ch=h*h/dl
assert Q(545,1000)<cl<ch<Q(546,1000)
assert 1470*l**-60<Q(7,100000)<((1-eps)-(1+eps)*b)*cl
print('PASS independent original interval bounds, Perron powers, strict threshold')

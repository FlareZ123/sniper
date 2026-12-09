"""Exact replay of centered 3x6 and 4x5 quotient lifts and face tests.
Only Python standard library. No LP solver, floating-point, or random tests.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import prod

# 3x6 coefficient comparisons.
a=F(1,13); cp=F(49,3600); cm=F(1,72)
tp=F(300,91); tm=F(10,13); lam=F(20123,276822)
assert cp>0 and cm>0 and tp>0 and tm>0 and lam>0
assert F(3,2)-F(5,2)*a == F(5,2)*(cp*tp**3+cm*tm**3)+lam
assert F(15,2)-F(45,2)*a == F(45,2)*(cp*tp**2*F(8,5)+cm*tm**2*F(12,5))
assert 1-15*a == 15*(cp*tp*F(-4,5)+cm*tm*F(12,5))
assert 6 == 15*(cp*tp+cm*tm)*F(36,5)
assert F(1,72)==cp+F(1,3600) and F(1,72)==cm
assert F(1,9)-a==F(4,117)
assert 16/(1+15*a)==F(52,7)

# 4x5: independent projected Laplacian reconstruction of target.
# Monomial in power sums, represented by index tuple; empty is 1.
def ps(v,k): return sum(t**k for t in v)
def ev(v,ks):return prod(ps(v,k)for k in ks)
def lap(v,ks):
 n=len(v);ans=F(0)
 for i,k in enumerate(ks):
  ans+=k*(k-1)*F(n-1,n)*ps(v,k-2)*ev(v,ks[:i]+ks[i+1:])
 for i,j in combinations(range(len(ks)),2):
  k,l=ks[i],ks[j]
  ans+=2*k*l*(ps(v,k+l-2)-F(ps(v,k-1)*ps(v,l-1),n))*ev(v,tuple(t for h,t in enumerate(ks)if h not in (i,j)))
 return ans
x=(-3,1,1,1);y=(-4,1,1,1,1)
P=[((),(2,2,2)),((),(2,4)),((),(3,3)),((2,),(2,2)),((2,),(4,)),((2,2),(2,)),((4,),(2,)),((2,2,2),()),((2,4),()),((3,3),())]
T=[(4*lap(x,k)*ev(y,l)+5*ev(x,k)*lap(y,l))/30 for k,l in P]
S=[ev(x,k)*ev(y,l)for k,l in P]
assert T==[3200,1680,540,1280,592,832,400,F(4032,5),F(2096,5),F(576,5)]
assert S==[8000,5200,3600,4800,3120,2880,1680,1728,1008,576]
X=[x,(-1,-1,1,1),(-1,0,0,1)]
Y=[y,(-3,-3,2,2,2),(-1,0,0,0,1)]
rows=[(0,0,F(0),F(1608988160,4882359)),(0,1,F(2,3),F(4288443264,8137265)),(0,1,F(5,6),F(1044016128,8137265)),(1,0,F(1,6),F(4365278208,8137265)),(1,2,F(1,5),F(3176108100,1627453)),(1,2,F(1,4),F(9321590272,8137265)),(1,2,F(1,3),F(3340552716,8137265)),(2,1,F(1,2),F(20429479104,8137265)),(2,1,F(3,5),F(662705850,1627453)),(2,2,F(1,3),F(1717646526,8137265))]
assert all(w>0 and 0<=b<=1 for i,j,b,w in rows)
C=[]
for i,j,b,w in rows:
 z,u=X[i],Y[j]
 C.append([ev(z,k)*ev(u,l)*(b/ps(z,2))**(sum(k)//2)*((1-b)/ps(u,2))**(sum(l)//2)for k,l in P])
assert [sum(w*c[k]for (*_,w),c in zip(rows,C))for k in range(10)]==[t-F(1,15)*s for t,s in zip(T,S)]

# Modular ranks certify real lower bounds, since integer/rational rows.
p=101
def mod(a):
 a=F(a);return a.numerator*pow(a.denominator,-1,p)%p
def rank(M):
 M=[[mod(a)for a in row]for row in M];k=0
 for j in range(len(M[0])):
  i=next((i for i in range(k,len(M))if M[i][j]),None)
  if i is None:continue
  M[k],M[i]=M[i],M[k]
  z=pow(M[k][j],-1,p);M[k]=[z*u%p for u in M[k]]
  for i in range(k+1,len(M)):
   z=M[i][j]
   if z:M[i][j:]=[(u-z*v)%p for u,v in zip(M[i][j:],M[k][j:])]
  k+=1
  if k==len(M):break
 return k
assert rank(C)==10

# 3x6: degree-six space vanishing with first derivatives on all
# pair planes in H6. 15 independent products of matching cubics.
def comps(n,d):
 if d==1:yield(n,);return
 for i in range(n+1):
  for a in comps(n-i,d-1):yield(i,)+a
E=list(comps(6,5));assert len(E)==210
V=[[5 if j==i else -1 for j in range(5)]for i in range(6)]
def row(z,der):
 out=[]
 for a in E:
  b=list(a);c=1
  for i in der:
   c*=b[i];b[i]-=1
  out.append(c*prod(pow(t%p,j,p)for t,j in zip(z,b))%p if c else 0)
 return out
M=[]
for i,j in combinations(range(6),2):
 for t in range(6):
  z=[a+t*b for a,b in zip(V[i],V[j])]
  M.extend(row(z,(k,))for k in range(5))
assert rank(M)==195
match=[((0,1),(2,3),(4,5)),((0,1),(2,5),(3,4)),((0,3),(1,2),(4,5)),((0,5),(1,2),(3,4)),((0,5),(1,4),(2,3))]
def products(z):
 z=tuple(z)+(-sum(z),);v=[prod(z[i]-z[j]for i,j in m)for m in match]
 return [v[i]*v[j]for i,j in combinations_with_replacement(range(5),2)]
assert rank([products(z)for z in product(range(3),repeat=5)])==15
# Invertibility after two off-pair points, for degree 2 and 3 jets.
Z=[(0,1,2,3,4),(0,1,2,3,5)]
N=[[row(z,d)for k in (2,3)for d in combinations_with_replacement(range(5),k)]for z in Z]
assert rank(M+N[0])==209 and rank(M+N[1])==209
assert rank(M+N[0]+N[1])==210
# Alternative: three pair-sum points suffice using Hessians only.
H=[row([a+b for a,b in zip(V[0],V[j])],d)for j in (1,2,3)for d in combinations_with_replacement(range(5),2)]
assert rank(M+H)==210
print('PASS: 3x6 exact seven coefficient identity; 4x5 ten positive orbit weights, rank 10; 3x6 double-vanishing space dimension 15, matching products rank 15, two-point jet rank 210, three pair-sum Hessian rank 210 (mod 101)')

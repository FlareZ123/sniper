"""Exact number-field witness of rank 68 at order 243."""
from sympy import QQ
N=27;K=QQ.cyclotomic_field(N);z=K.unit;ZP=[z**i for i in range(N)]
zero=K.zero;one=K.one
cos=lambda j:(ZP[3*j%N]+ZP[-3*j%N])/2
def solve(A,b,n):
 A=[list(a)+[v] for a,v in zip(A,b)];r=0;piv=[]
 for j in range(n):
  k=next((k for k in range(r,len(A)) if A[k][j]),None)
  if k is None:continue
  A[r],A[k]=A[k],A[r];v=A[r][j];A[r]=[a/v for a in A[r]]
  for k in range(len(A)):
   if k==r:continue
   v=A[k][j]
   if v:A[k]=[a-v*c for a,c in zip(A[k],A[r])]
  piv.append(j);r+=1
 if any(row[-1] for row in A[r:]):return None
 C=[zero]*n
 for i,j in enumerate(piv):C[j]=A[i][-1]
 return C
S=(6,7,8,10,11,12,15,16,17,19,20,21)
Z=(1,25,4,22,7,19,10,16,13)
R=[0,9,18,3,12,21]+list(Z)
b=[-cos(2),one/2,-cos(2)]+[zero]*12
C=solve([[ZP[x*t%N] for t in S] for x in R],b,len(S))
assert C is not None and all(C)
F=[sum((c*ZP[x*t%N] for t,c in zip(S,C)),zero) for x in range(N)]
assert all(F[x]==y for x,y in zip(R,b))
conj=lambda x: sum((K.convert(a)*z**(-i) for i,a in enumerate(reversed(x.to_list()))),zero)
assert all(conj(x)==x for x in F)
U=[sum((c*ZP[x*t%N] for t,c in zip(S,C) if t%3),zero) for x in range(N)]
Gcoef={t//3:c for t,c in zip(S,C) if t%3==0}
G=[sum((c*ZP[3*x*t%N] for t,c in Gcoef.items()),zero) for x in range(9)]
assert all(F[x]==U[x]+G[x%9] for x in range(N))
assert all(F[x]*F[-x%N]==zero for x in range(N) if x%3)
# G' in order27 with two lifts of each required character, one coset zero.
Gp=[zero]*N
for t in (2,4):
 c=Gcoef[t];d=c/(one-ZP[9]);a=-ZP[9]*d
 for x in range(N):
  q=a*ZP[x*t%N]+d*ZP[x*(t+9)%N];Gp[x]+=q+conj(q)
assert all(Gp[3*x]==G[x] for x in range(9))
assert all(Gp[x]==zero for x in range(1,N,3))
# F' in order81
Fp=[Gp[x%27]+(U[x//3] if x%3==0 else zero) for x in range(81)]
assert all(Fp[3*x]==F[x] for x in range(27))
assert all(Fp[x]*Fp[-x%81]==zero for x in range(81) if x%9)
# A on order27. Vanishes t=1 mod3; on t=3i equals cos(2pi(i-1)/9).
a=ZP[-3%N]/(one-ZP[9]);A=[]
for t in range(27):
 q=a*ZP[t]*(one-ZP[9*(1-t)%N]);A.append((q+conj(q))/2)
assert all(A[t]==zero for t in range(1,27,3))
assert all(A[3*t]==cos(t-1) for t in range(9))
f=[Fp[x%81]+(A[x//9] if x%9==0 else zero) for x in range(243)]
assert f[0]!=zero
f=[v/f[0] for v in f]
assert f[0]==one and all(f[x]*f[-x%243]==zero for x in range(1,243));assert all(conj(x)==x for x in f)
# Spectra of three base vectors are exact and contributions to f disjoint by conductor.
spectrum=lambda v:{j for j in range(len(v)) if sum((x*ZP[(27//len(v)*j*i)%27] for i,x in enumerate(v)),zero)}
assert len(spectrum(A))==4 and len(spectrum(U))==8 and len(spectrum(Gp))==8
assert all(j%3 for j in spectrum(A)|spectrum(U)|spectrum(Gp))
print('PASS rank',4*9+8*3+8,'nonzero entries',sum(bool(v) for v in f),flush=True)

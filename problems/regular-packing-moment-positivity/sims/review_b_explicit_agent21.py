import sys
from fractions import Fraction as F
from hashlib import sha256
C=(-65,110,-127,111,-120,111,-111,107,-102,101,-93,91,-84,80,-74,68,
     -63,56,-51,45,-39,34,-29,24,-19,15,-11,8,-5,3,-1,0,0,0,-2,3,
     -6,8,-13,17,-22,30,-34,45,-49,60,-68,75,-90,92,-112,111,-131,
     137,-143,167,-152,193,-167,205,-197,195,-241,173,-276,169,-266,
     216,-191,311,-82,389,-34,334,-161,64,-486,-361,-859,-709,-1000,
     -711,-734,-352,-249)
M=list(map(F,sys.stdin))
A=37;d=84
assert len(M)>=171 and M[1:6]==[F(1),F(2,3),F(61,60),F(2873,1260),F(1170469,181440)]
assert len(C)==85 and max(map(abs,C))==1000
R=[0]*(d+1);p=[1];q=[-A,10]
for j in range(d+1):
    if j>=2:
        z=[0]*(j+1)
        for i,a in enumerate(q):z[i]-=2*A*a;z[i+1]+=20*a
        for i,a in enumerate(p):z[i]-=A*A*a
        p,q=q,z
    v=p if j==0 else q
    fac=C[j]*A**(d-j)
    for i,a in enumerate(v):R[i]+=a*fac
Q=[0]*(2*d+1)
for i,a in enumerate(R):
    for j,b in enumerate(R):Q[i+j]+=a*b
q=sum(a*b for a,b in zip(Q,M[2:]))/A**(2*d)
assert -64<q<-63
digest=sha256(f'{q.numerator}/{q.denominator}'.encode()).hexdigest()
assert digest=='5e5bf3e9cbbc81fedd4ebb763ad24dfc682aaf7ef915608fd7c9f804b81662e6'
assert 3**15*(85000*47**84)**2<10**300
print('PASS: independent exact -64<Q_B<-63 and H>=10^300 error <1')
print(digest)

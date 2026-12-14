"""Exact lower barrier for constant-direction independent-edge upper relaxation.
This certifies a limitation of a proof technique, NOT a lower bound for K.
"""
from fractions import Fraction as F

D=10**6
p=list(map(lambda x:F(x,D),[261317,302311,275900,270986,261317,302311,249266,278663]))
r=list(map(lambda x:F(x,D),[1309783,989856,1111849,1346129,1309783,989856,1526337,1232563]))
ell=list(map(lambda x:F(x,D),[830993,0,769513,0,825699,0,781829,0]))
n=8;m=3
q=[1-x for x in p]
assert all(0<x<1 for x in p) and min(ell)>=0
c0=[(2*i)%n for i in range(n)];c1=[i+1 for i in c0]

def logs(x,N=80):
    assert x>=1
    k=0
    while x>2:x/=2;k+=1
    def series(v):
        z=(v-1)/(v+1)
        lo=2*sum(z**(2*j+1)/F(2*j+1) for j in range(N))
        return lo,lo+2*z**(2*N+1)/((2*N+1)*(1-z*z))
    a,b=series(x);c,d=series(F(2));return a+k*c,b+k*d

# Infinite zero-spine sum has exactly m transient steps then a geometric tail.
Z=[]
for i in range(n):
    z=F(0);w=F(1);j=i
    for _ in range(m):
        z+=w*ell[j];w*=p[j];j=c0[j]
    assert j==0
    Z.append(z+w*ell[0]/(1-p[0]))
assert all(Z[i]==ell[i]+p[i]*Z[c0[i]] for i in range(n))
L=[ell[i]+q[i]*Z[c1[i]] for i in range(n)]
slack=[]
for i in range(n):
    assert r[i]*p[i]<=q[i]
    A=p[i]*r[i]/(1+r[i])
    B=p[i]*(logs(1/(p[i]*(1+r[i])))[0]+r[i]/(1+r[i]))
    slack.extend((B-p[i]*L[c0[i]],A-q[i]*L[c1[i]]))
assert min(slack)>0
T=[[F(0)]*n for _ in range(n)]
for i in range(n):T[i][c0[i]]+=p[i];T[i][c1[i]]+=q[i]
A=[[T[j][i]-(i==j) for j in range(n)]+[F(0)] for i in range(n)]
A[-1]=[F(1)]*(n+1)
for i in range(n):
    k=next(k for k in range(i,n) if A[k][i]);A[k],A[i]=A[i],A[k];x=A[i][i];A[i]=[z/x for z in A[i]]
    for k in range(n):
        if k!=i:
            x=A[k][i];A[k]=[u-x*v for u,v in zip(A[k],A[i])]
mu=[row[-1] for row in A]
assert min(mu)>0 and sum(mu)==1
assert all(sum(mu[j]*T[j][i] for j in range(n))==mu[i] for i in range(n))
H=sum(mu[i]*(p[i]*logs(1/p[i])[1]+q[i]*logs(1/q[i])[1]) for i in range(n))
W=sum(mu[i]*ell[i] for i in range(n))
# round the numerator downward and the denominator upward for compact Lean check
Q=10**12
Wlo=F(W.numerator*Q//W.denominator,Q)
Hhi=F((H.numerator*Q+H.denominator-1)//H.denominator,Q)
assert Wlo/Hhi>F(1857,5000)
print('PASS: independent-edge relaxation barrier (NOT true K lower)')
print('min directed slack',float(min(slack)))
print('stationary multiplier >=',Wlo,'entropy <=',Hhi)
print('barrier >1857/5000; diagnostic',float(Wlo/Hhi))
print('corresponding relaxation Gamma-bound floor',27*F(1857,5000)**2,float(27*F(1857,5000)**2))

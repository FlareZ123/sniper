"""Independent exact collected-log majorant and 51/20 stability margins."""
from fractions import Fraction as Q
from math import factorial

# Compute Mobius by its divisor-sum recurrence, not factorization.
N=300
mu=[0]*(N+1);mu[1]=1
for j in range(1,N+1):
    for i in range(2*j,N+1,j):mu[i]-=mu[j]
# Directly collect unnormalized coefficients i*[z^i y^(i-h)] log(product).
C=[[0]*(i+1) for i in range(N)]
v,V=Q(4,5),Q(93,100)
vp=[v**i for i in range(N+1)];Vp=[V**i for i in range(N+1)]
def expupper(x):return (1-x/256)**(-256)
for k in range(N-1,2,-1):
    for i in range(k,N,k):
        for h in range(1,k+1):
            if k%h==0:C[i][h]+=mu[k//h]
    if k>57:continue
    c=Q(0);cc=Q(0)
    for i in range(k,N):
        assert C[i][i]==1 and not any(C[i][k:i])
        for h in range(1,k):
            if C[i][h]:
                c+=Q(abs(C[i][h]),i)*vp[i-h]
                cc+=Q(abs(C[i][h]),i)*Vp[i-h]
    c+=Q((k-1)**2,N)*v**(N-k+1)/(1-v)
    cc+=Q((k-1)**2,N)*V**(N-k+1)/(1-V)
    if k<=7:
        assert c<Q(672,1000) and cc<Q(1573,1000)
        # Obtain p_j from integer permutation counts via an explicit cycle insertion.
        a=[1]+[0]*(k-1)
        for j in range(k,20+k):
            a.append(sum(factorial(j-1)//factorial(j-l)*a[j-l] for l in range(k,j+1)))
        p=[Q(a[j],factorial(j)) for j in range(20,20+k)]
        assert max(p)/min(p)<=Q(201,200)
    else:assert c<Q(365,1000) and cc<Q(255,100)
assert Q(201,200)*(expupper(Q(672,1000))-1)+14*(v/V)**55*(expupper(Q(1573,1000))-1)<1
assert 2*(expupper(Q(365,1000))-1)+114*(v/V)**64*(expupper(Q(255,100))-1)<Q(971,1000)
s=Q(179,200)
assert v<=s*s and v**58<Q(1,2) and (v/s)**58<Q(1,40)
assert 117*5*s**58<1 and Q(119,117)*s<1
print('PASS independent 55 coefficient majorants; explicit cycle counts and large-k bound')
# Central region scalar estimates.
m=128;n=m+1;R=Q(63,25);B=Q(2,25)
assert Q(25,4)*m+10<R*R*n and R*R>Q(25,4)
assert Q(31,10)**2>Q(3,2)*R*R and Q(31,10)>Q(6,5)*R
for scale,bound in ((16,Q(4,3)),(8,Q(11,10))):
    tail=scale**6*(Q(1,7**11)+Q(1,20*7**10))
    assert 1+sum(l*Q(scale,scale+l*l-1)**6 for l in (3,5))+tail<bound
assert (R/v)**2*Q(n,m*(m-1))<B
assert (R/v)**2*Q(n,(m//2)**2)<Q(4,9)
assert (R/v)**2*Q(n,(m-2)**2)<Q(1,4)
assert Q(11,4)**2*(R/v)**2*Q(n,m*m)<Q(16,25)
assert R*R*n/8<m
assert Q(25,36)*m*m*n*v**m<Q(1,1000)**2
assert v*Q((m+1)*(m+2),m*m)<1
assert Q(10,7)**2>2 and 1-Q(1,30)**2>Q(9,10)**2
assert Q(10,7)*Q(4,3)*B+Q(1,1000)<Q(1,5)
# New nearly sharp coefficient-radius theorem.
M=Q(51,20)
assert M*Q(5,8)**2==Q(255,256)
assert 2-2*M*Q(5,8)**2==Q(1,128)
assert 2+2*M*Q(5,8)**2<4
for d in (2,3,4):assert (Q(1,2)**(d-1)-Q(1,3)**(d-1))/v**d<Q(7,25)
assert 2*Q(5,8)**5<Q(7,25)
assert 1-M*Q(7,25)>Q(7,25) and 1+M*Q(7,25)<Q(43,25)
assert M*Q(25,256)<Q(1,4) and M/5<Q(4,5)
assert Q(128,9)>14 and 2**14>10000 and Q(128,25)>5
assert sum(Q(5**j,factorial(j)) for j in range(7))>100
assert sum(Q(4**j,factorial(j)) for j in range(8))>50
assert sum(Q(2**j,factorial(j)) for j in range(6))>7
L=lambda r:2*(r/(1-r)**2+2*r/(1-r))
small=Q(1,128)-4*(Q(2,10000)+L(Q(1,10000)))
medium=Q(7,25)-Q(43,25)*(Q(2,50)+L(Q(1,100)))-Q(57,2500)
large=Q(3,4)-Q(5,4)*Q(2,7)-Q(43,25)*L(Q(1,50))-Q(57,25*50**3)
assert min(small,medium,large)>0
print('PASS exact 51/20 exterior margins:',small,medium,large)

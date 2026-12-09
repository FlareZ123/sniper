"""Exact factorial-transform identity and rational signs; numerical coefficients only."""
from fractions import Fraction as Q
from math import comb
import mpmath as m
m.mp.dps = 45

def integ(l,j):
    return m.exp(-l)*sum((-l)**r/m.factorial(r)*([1/m.mpf(r)+2/m.mpf(r+1)-3/m.mpf(r+2),2/m.mpf(r+1)-6/m.mpf(r+2),1-2/m.mpf(r+2)][j]) for r in range(2,90))
H=lambda l:integ(l,0)
L=lambda l:integ(l,1)
U=lambda l:integ(l,2)
F=lambda l:l*H(l)
A=lambda l:l*(-l*l*m.diff(H,l,2)+L(l))
B=lambda l:l*(F(l)+l**4/2*m.diff(H,l,4)+5*l**3/3*m.diff(H,l,3)+(1+l)*l*l/2*m.diff(H,l,2)-l*l*m.diff(L,l,2)+U(l))
D1=lambda l:2*l*m.diff(F,l)
D2=lambda l:l*m.diff(F,l)+2*l*l*m.diff(F,l,2)+2*l*m.diff(A,l)-A(l)
D3=lambda l:2*l*l*m.diff(F,l,2)+m.mpf(4)/3*l**3*m.diff(F,l,3)+A(l)-l*m.diff(A,l)+2*l*l*m.diff(A,l,2)+2*l*m.diff(B,l)-2*B(l)
l=m.findroot(lambda x:m.diff(F,x),(2,3))
u=-D2(l)/m.diff(D1,l)
v=-(D3(l)+m.diff(D2,l)*u+m.diff(D1,l,2)*u*u/2)/m.diff(D1,l)
coef=(1/l,-u/l**2,u*u/l**3-v/l**2)
print('mu0,u,v',*[m.nstr(a,24) for a in (l,u,v)])
print('N_k coefficients',*[m.nstr(a,24) for a in coef])

def W(k,j):
    return Q(j,j+2)+Q(k*(k-j)*(4*j+2),j*(j+1)*(j+2))
def T(n,k):
    return sum(((-1)**j*Q(comb(k,j)*comb(n-k,k-j),comb(n,k))*W(k,j) for j in range(2,k+1)),Q(0))/(n-1)
def T_falling(n,k):
    e=Q(1);out=Q(0)
    for r in range(1,k+1):
        e*=Q((k-r+1)**2,(n-r+1)*r)
        if r>=2:
            out+=(-1)**r*e*sum((comb(r,j)*W(k,j) for j in range(2,r+1)),Q(0))
    return out/(n-1)

for n in range(5,30):
    for k in range(2,n//2+1):
        assert T(n,k)==T_falling(n,k)
print('Exact factorial-transform identity PASS')
for k in (10,20,40,80,160):
    p=coef[0]*k*k+coef[1]*k+coef[2]; n=int(m.floor(p))
    d=lambda n:T(n,k+1)-T(n,k)
    while d(n)>0:n-=1
    while d(n+1)<0:n+=1
    assert d(n)<=0<=d(n+1)
    assert T(n,k)>=T(n,k-1) and T(n,k+1)>=T(n,k+2) if d(n)==0 else T(n,k)>T(n,k-1)
    print('k',k,'approx',m.nstr(p,16),'bracket',n,n+1,'signs',int(d(n)>0)-int(d(n)<0),int(d(n+1)>0)-int(d(n+1)<0))

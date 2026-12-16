"""Exact certificates for diagonal-periodic excess 5 and universal +5/+6 bounds."""
from fractions import Fraction as Q
from math import comb
p=Q(1,5); u=2*p*(1-p); a=1-u; z=p/(1-p)
assert a<Q(5,6)**2
assert Q(361,6400)>Q(7,130)
assert Q(361,3200)>Q(7,70)
finite=[]
for h in range(51,256):
    y=h//16; x=y+6; m=(h-2*y-1)//2; r=h//100
    assert 6*r<=m+1
    S=Q(h+1,2)*a**(m//2)*sum(Q(comb(m,i))*z**i for i in range(r+1))
    N=x*h*sum(Q(comb(m,i))*u**i*a**(m-i) for i in range(r+1))
    caps=Q(1,2**(h//13))+Q(x,2**(h//7))
    E=Q(h+1,2)*p**3/(r+1)
    U=S+N+caps+E
    assert U<1,(h,U)
    finite.append((U,h))
assert max(finite)[0]<Q(109,125)
print('periodic finite cases',len(finite),'max',float(max(finite)[0]),'at h',max(finite)[1])
A=Q(1781,2500)
assert 10**56*A**1225*2**400<1
assert 10**12*A**525*2**200<1
assert A>Q(1,2)
assert 2**8>=14*(8+10)
assert 2**8>=6*(2*8+10)
assert 2**8//13>=19
assert 2**8//7>=8-2+29
assert Q(1,512)+Q(1,1024)+Q(1,2**19)+Q(1,2**29)+Q(2,5)<1

def deficit(e,t):
    c=e+2
    ordinary=c*t+(4*t*t-2*t)//3
    small=2*c*t+max(0,2*t-c)**2//4
    half=max((t-l)*max(50,8*l+15)+l*(c+l) for l in range(0,t,2))
    return max(ordinary,small,half)

def budget(e,L):
    E0=e//2
    def V(k):
        E=E0+k
        return Q(3 if (E+1)%L==0 else 2,2**(E-E//L+1))
    acc=Q(0)
    for k in range(1,129):
        a_k=V(k-1)-2*V(k)+V(k+1)
        assert a_k>=0
        d=deficit(e,2*k)
        assert d<=40*k*k+160*k
        acc+=a_k*d/4
    j=64
    M0=Q(2,2**j); M1=Q(2*j+2,2**j); M2=Q(2*j*j+4*j+6,2**j)
    tail=Q(3,4)*(320*M2+1120*M1+680*M0)
    return acc+tail

H10=budget(10,7); H12=budget(12,7); H12g=budget(12,5); H14g=budget(14,5)
assert H10<Q(4,5) and H12<Q(3,5)
assert H12g<Q(4,5) and H14g<Q(4,5)
assert Q(4,5)+Q(11,64)<1
print('high-order bounds',*[float(x) for x in (H10,H12,H12g,H14g)])

def ceildiv(a,b): return -(-a//b)
count=0
for e in (12,14):
    for n in range(e+2,180,2):
        E0=e//2; pairs=(n-e-2)//4
        if Q(pairs,2**(E0-E0//3))<1: count+=1; continue
        v=n; power=1
        while v%3==0: v//=3; power*=3
        E=max(E0,ceildiv(ceildiv(n,6)+E0-2,2))
        f=E-E//3
        low3=Q(min(pairs,(power-1)//2),2**f)
        low4=Q(1,2**(E0-E0//4)) if n%4==0 else Q(0)
        assert Q(4,5)+low3+low4<1,(e,n,low3,low4)
        count+=1
assert Q(4,5)+Q(99,8192)+Q(1,32)<1
print('general finite cases',count,'large-order low-target bound passes')

"""Exact all-order analytic cutoff for bounded startup bank, A9."""
from fractions import Fraction as F
from math import comb
A=lambda i:(i+1)*(i+2)//2
TABLE={8:(35,1541,15965524),9:(40,1581,330590252),10:(44,1617,4811167598),11:(50,1648,204037636760),12:(56,1677,9763246185198),13:(62,1703,518324018046450),14:(70,1727,90523959158036649),15:(78,1748,17830169329234665272),16:(87,1768,6979770873175284312882)}
def prefix_mass(K,M):
    U=[1,2]
    for i in range(2,M+4):
        z=A(i)+(K-2)*(U[i-4] if i>=4 else 0)
        U.append((U[i-3] if i>=3 else 0)+(28*z//(K+33) if i>=4 else 7*z//10))
    return U

def ceilq(a,b):return -(-a//b)
for K,(M,num,C) in TABLE.items():
    d=37-K
    rho=F(num,1000)
    U=prefix_mass(K,M)
    w0=16 if K<=10 else 32
    e0=25 if K<16 else 65
    B=lambda m:(m+1)*max(w0*d,16*(m+K+2))+e0*d
    assert all(U[M+j]<=C*rho**j for j in range(4))
    assert C*(rho**4-rho-F(28*(K-2),K+33))>=F(28*A(M+4),K+33)
    assert rho>=F(A(M+5),A(M+4))
    assert d*d*2**(M-6)>B(M)*C
    assert rho*F(M+1,M)**2<2
    # Refine the finite residual using the monotone first-negative dual.
    scale=64
    ell=2
    while comb(ell+1,3)-(ell-1)<=K:ell+=1
    last=5
    for m in range(6,M):
        next_=total=0
        for i in range(m,-1,-1):
            di=0
            while comb(di+3,3)<=K+i:di+=1
            low=max(0,i-di,1 if i>=ell-1 else 0)
            if i==m:low=max(low,m+2)
            high=1 if i==0 else min(2**(i-1),U[i]-i)
            w=ceilq(scale*high+next_,low+1)
            if i>=2:
                a,b=(16,37-K) if i>=4 else (8,22-K)
                beta=a*(K-2)
                w=min(w,max(ceilq(scale*beta,b),ceilq(scale*(a*A(i)+beta*low)+b*next_,b*(low+1))))
            next_=max(next_,w);total+=next_
        s=U[m]-m-2
        tlo=d*2**(m-6)
        if scale*(tlo+1)<=s*(total-scale)-next_:last=m
    print(K,'infinite cutoff',M,'last possible by refined dual',last)

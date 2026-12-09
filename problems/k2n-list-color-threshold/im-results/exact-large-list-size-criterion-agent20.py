from fractions import Fraction as F
from itertools import combinations

def comps(n, k):
    if k==1:
        yield (n,); return
    for x in range(n+1):
        for c in comps(n-x,k-1): yield (x,)+c

def criterion(q,n):
    z=F(1,q); rho=1-z;p=1-z*z;s=q-1;k=q+1
    M=n//2
    G=lambda j:p**(j//2)+p**((j+1)//2)
    D0=2*G(M)-2+2*s*(rho**(n//2)+rho**((n+1)//2))-(4*k-6)*rho**n
    if n%2==0 or n==1: return (D0,)
    C=2-z; D=C-z*z
    w1=s+z; w2=s*rho+z
    D1=-2+z+D*G(M-1)+w1*rho**(M+1)+w2*(rho**(M-1)+2*rho**M)+rho**(2*M)*((s-1)*(s-2)*rho+2*(s-1)-k*(k-1)*rho)
    return D0,D1

def calc(q,counts,extra):
    # d=2; C are common, a0,a1 in A and b0,b1 in B.
    s=q-1;k=q+1; common=set(range(s)); a0,a1,b0,b1=range(s,s+4)
    A=common|{a0,a1}; B=common|{b0,b1}
    leaves=[(common|set(p),v) for p,v in zip(combinations(range(s,s+4),2),counts) if v]
    if extra==1: leaves.append(((common-{0})|{a1,b0,b1},1))
    if extra==2: leaves.append(((common-{0,1})|{a0,a1,b0,b1},1))
    n=sum(v for l,v in leaves)
    val=0
    for a in A:
        for b in B:
            count=1
            for l,v in leaves: count*=(k-len(l&{a,b}))**v
            val+=count
    return F(val-k*q**n-k*q*(q-1)**n,q**n)

def selftest():
    cases=0; assignments=0
    for q in range(2,8):
        for M in range(1,5):
            m=2*M;n=m+1
            d0,d1=criterion(q,n)
            vals=[calc(q,c,1) for c in comps(m,6)]
            assert min(vals)==d1,(q,n,min(vals),d1)
            assignments+=len(vals)
            vals=[calc(q,c,0) for c in comps(n,6)]
            assert min(vals)==d0,(q,n,min(vals),d0)
            assignments+=len(vals)
            if q>=3:
                vals=[calc(q,c,2) for c in comps(m,6)]
                z=F(1,q);rho=1-z;s=q-1;k=q+1
                D_B=rho*(2*((1-z*z)**(M//2)+(1-z*z)**((M+1)//2))-2)+4*(s*rho+2*z)*rho**M+rho**m*((s-2)*(s-3)*rho+4*(s-2)+2*(1+z)-k*(k-1)*rho)
                assert min(vals)==D_B,(q,n,min(vals),D_B)
                assert D_B>rho*d0,(q,n,D_B,rho*d0)
                assignments+=len(vals)
            cases+=1
    print('Verified',cases,'small q,M combinations across',assignments,'assignments; exact formulas hold.')

if __name__=="__main__":
    selftest()

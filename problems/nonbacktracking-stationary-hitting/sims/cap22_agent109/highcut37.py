"""Independent finite high-cut bridge, exact arithmetic."""
from fractions import Fraction as F
from functools import lru_cache
from laminar109 import weighted
A=F(1674427,8769900);B=F(4172173,26309700);tau=F(2,9);c=F(9,40)
@lru_cache(None)
def flow(n,p):
    f=[0]
    for r in range(1,n-1):f.append(min(f[r-a]+min(4*a,p+a*(a-1)//2) for a in range(1,min(8,r)+1)))
    return p+f[-1]
def finite(n,k):
    N=n-1;m=4*N+F(k,2);m0=m-k;ell=F(k+6,8*k-1)
    U=F(flow(n,7),flow(n,7)+49);V=F(flow(n,k-1),flow(n,k-1)+(k-1)**2)
    tmax=3*N//2+(k==6);d1=F(1,360);lam=F(1,640);d7=F(7,576)
    K=4*N-F(k*(k-1),2);H=(d1-lam)*(m0-tmax)+lam*K
    P0=F(31,35)**7;P4=F(559,630)**7
    L0=N*P0+F(tmax,2)*(P4-P0)-k*(P0-(F(31,35)-(ell-c)/7)**7)
    beta=F(1,6) if k==6 and 23<=n<=26 else F(1,5)
    q8=(6*n-(33 if k==2 else 48))//13
    cut=min(F(q8,20)+(F(n-15,30) if beta==F(1,6) else 0),weighted((k,)+(8,)*N,beta=beta,floor=8))
    root=[2*F(5,9),min(2*F(flow(n-1,7)+49,flow(n-1,7)+98),N-tau*m0-H)] if k==2 else [k*ell,min(k*V,N-tau*m0-H)]
    assert root[0]<=root[1]
    ans=[]
    for mu in root:
        reserve=(U-tau)*H-d7*(N-mu-tau*m0)
        s=(tau+U)*(N-mu)-tau*U*m0-reserve
        if k==2:s+=mu**2/2;leaf=2-mu
        else:s+=(ell+V)*mu-ell*V*k;leaf=((k-mu)/(k-1))**(k-1)
        forest=N*beta+(F(1,4)-beta)*L0+cut+(F(2,k)-beta)*leaf
        ans.append(3*(N*A-F(k,2)*B)-s-forest)
    return min(ans)
def old21(k):
    n=21;N=n-1;m=4*N+F(k,2);m0=m-k;ell=F(k+6,8*k-1)
    U=F(m-1,m+48);V=F(m-1,m-1+(k-1)**2);beta=F(1,7)
    mu0=k*ell;mu1=min(k*V,N-tau*m0)
    W=weighted((k,)+(8,)*N,beta=beta,floor=8)
    if k==6:W=min(W,F(4,20)+F(6,30)+F(8,42))
    return min(3*(N*A-F(k,2)*B)-((tau+U)*(N-mu)-tau*U*m0+(ell+V)*mu-ell*V*k+N*beta+(F(1,4)-beta)*N*F(559,630)**7+(F(2,k)-beta)*((k-mu)/(k-1))**(k-1)+W) for mu in (mu0,mu1))
if __name__=='__main__':
    for n in (21,23,24,25,26):
        for k in (2,4,6):
            x=old21(k) if n==21 else finite(n,k);print(n,k,str(x),float(x),flush=True);assert x>0

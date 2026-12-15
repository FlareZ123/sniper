"""Exact ambient-dimension-two formula and secant-incidence bound."""
from ambient_reconstruction78 import G,K,P,u,ambient
from ambient_degree78 import direct_details
from fractions import Fraction as F
import random,sys

def test(q,R,E):
    if R<4:return False
    _,spaces=ambient(q,R)
    if any(d==3 and not E&T for d,T in spaces):return False
    res=direct_details(q,R,E)
    if res is None:return False
    spaces,ranks,spans,Q,y=res
    m=e=a=C=B4=M=0
    for d,T in spaces:
        k=(T&E).bit_count();r=ranks[T&E]
        if d==1 and k==0:m+=1
        if d==2:
            if k==0:e+=1
            elif k==1:a+=1
            else:M+=q+1-k
        if d==3 and r==1:C+=1
        if d==4 and r==2:
            assert k==q+1
            B4+=q
        if d==4 and r==3:B4-=Q[T&E][1]
    f=[F(x,p) for x,p in zip(y,P(R,q))]
    z=[(1-F(1,q**i))*(1-F(1,q**(R-i))) for i in range(R+1)]
    A=f[0];S=(f[1]-A)/z[1];B=(f[2]-A-S*z[2])/(z[2]*(z[2]-z[1]))
    lam=F(q)**(-2*R+3)/((1-F(1,q**R))*(1-F(q,q**R)))
    J=G(R-2,1,q)*e-q*q*C;X=q**(R-2)
    assert S==lam*(M-F(J,X))/q
    assert B>=0 and S>=0
    assert all(f[i]==A+S*z[i]+B*z[i]*(z[i]-z[1]) for i in range(R+1))
    loc=0
    for d,T in spaces:
        if d==4 and ranks[E&T]==4:
            eT=sum(k==2 and L&T==L and not E&L for k,L in spaces)
            CT=sum(k==3 and L&T==L and (E&L).bit_count()==1 for k,L in spaces)
            JT=(q+1)*eT-q*q*CT
            assert JT>=eT
            loc+=JT-eT
    kappa=F(q,(q-1)*(q*q-1))
    assert B==lam*kappa*loc/(q*G(R-2,2,q))
    assert B*(z[2]-z[1])<=F(q*(q-1),q+1)*S
    assert all(2*f[i]>=f[i-1]+f[i+1] for i in range(2,R-1))
    if q<=3:assert all(y[i]**2>y[i-1]*y[i+1] for i in range(1,R))
    return True

if __name__=='__main__':
    rng=random.Random(78121507)
    for q,R in ((2,4),(2,5),(3,4),(5,4)):
        if len(sys.argv)>1 and f'{q},{R}' not in sys.argv[1:]:continue
        pts,_=ambient(q,R);n=len(pts)
        samples=range(1<<n) if n<=15 else [sum((rng.random()<p)<<i for i in range(n)) for p in (.2,.35,.5,.65,.8,.9,.98) for _ in range(12 if q<=3 else 3)]
        c=sum(test(q,R,E) for E in samples)
        print(q,R,'dense-two',c,'PASS',flush=True)

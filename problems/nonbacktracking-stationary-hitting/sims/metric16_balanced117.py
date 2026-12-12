"""Exact scalar coefficients for the d=16 strengthened rooted-cap reserve.
Uses Fraction only. Graph and weighted-tree inequalities are analytic.
"""
from fractions import Fraction as F
from functools import lru_cache
D=16; bs=tuple(range(16,3,-2)); w0=F(2,17); A0=F(3,2)-w0
lam=F(15,14)
def A(k):
    a=17-k
    return F(a*(a-1),16*k*17)/(1+16*lam)+F(a,a+1)/(1+(k-1)*lam)+F(k*(k-2),16*(a+1)*18)/(1+17*lam)
c=(F(2,3)-F(1,16)+A(14))/18
M0=[F(0)]+[max(A(2*r)-17*c,r*(A(2)-17*c)) for r in range(1,8)]
M=[F(0),F(-130,1000),F(-215,1000),F(-288,1000),F(-349,1000),F(-411,1000),F(-483,1000),M0[7]]
h={b:F(1,16)+c-M[8-b//2] for b in range(2,17,2)}
assert all(x>=y for x,y in zip(M,M0)) and h[2]==F(2,3) and M[1]<=c
assert all(M[i]+M[j]<=M[i+j] for i in range(8) for j in range(8-i))
assert M[1]>=-2*(1+F(1,14))/(3*(3+F(2,14)))
Rroot={b:h[b]-M[b//2] for b in range(2,16,2)}; Rmax=max(Rroot.values())
assert Rmax<F(4,5)
a=F(1,8); alpha=(1-a)/2; sigma=A0/(1+a)-alpha-F(1,2)/(1+a)**2-a*a/(2*(1+a)); gamma=F(1,2)-w0
base=3-A0+alpha+sigma; charge=F(2,125); sigp=sigma-charge
assert base-charge>3*Rmax
assert sigma<=alpha+a and 2*(alpha+a)>=sigma+F(1,2)/(1+a)**2

def C4(b):return (A0-F(3,2))*F(b,2)+3-A0
s_b={b:3*h[b]-C4(b) for b in bs}
def cut(K):return F(224,30*(K//2)*(16-K//2)-16)
def e(K):return cut(K)-w0 if K<16 else F(0)
def W(K):return F(2,K)-F(2,K+2)
def f(m):return m*(17-m)

def bead_R(w):
    n=17;k=(2-n*w)/(2*n*(n-2))
    sw2=F((n-2)*(n-3),2)*w0*w0+2*(n-2)*(w0+k)**2+w*w
    grad=2*(n-2)*k*k+F(4,n)*(F(n-1,n)+2*k)
    Ruv=F(2,n-2)*(1-w)
    return 3*n*h[16]-(3-A0)-F(3,2)*(sw2+grad)+(1-w)*(w0+Ruv/2-F(3,2)*w)
R0=F(2,15); bead0=bead_R(F(0)); beadcredit=bead0-alpha
# interpolate quadratic exactly at three points
b2=2*(bead_R(F(1))+bead0-2*bead_R(F(1,2)))
b1=bead_R(F(1))-bead0-b2
assert b1<0 and b2<0 and beadcredit>0
kappa=R0*(-b1-b2*R0/(2*(1+a)))
delta=F(1,14); Dterm=delta*F(16,15); Tmin=2*(1+a)
Kterm=3*F(16,15)*Dterm/2*(1-F(2,16))**2
termcredit=Kterm*Tmin/(Tmin+Dterm)
bulkcredit=3*15*F(14,32)*(1/F(17**2)-1/(17*(1+16*lam)))
knew=kappa-termcredit; bcnew=beadcredit+bulkcredit
assert (knew-e(4)*a)/Tmin-bcnew < charge
assert max(F(0),knew/(1+a)-3*bcnew) < F(1,6)/(1+a)**2
assert base-2*max(F(0),knew/Tmin-bcnew)>3*Rmax
# B even 14..30; g improves K=4 by quotient effective resistance.
@lru_cache(None)
def coefficients(B,g=F(0)):
    assert B in range(14,32,2) and 0<=g<=F(1,3)-cut(4)
    beta=F(2,B);zeta=F(1,2)-beta
    rho={};C={};chi={};ds={};aa={}
    for K in range(4,B,2):
        d=e(K)-e(K+2) if K+2<B else e(K)
        ak=W(K)-d
        ds[K]=d;aa[K]=ak
        if K<=12:
            if K==4:
                assert W(4)<=3*d # q4=1 contributes <=0
                ak-=g; de=d-3*g;C[K]=ak+2*(d+g)
            else: de=d;C[K]=ak+2*d
            assert 0<=ak<=6*de
            rho[K]=ak/17;chi[K]=lambda b,k,ak=ak:ak*(16-b+k)/12
        elif K==14:
            v=ak-6*d;r=(ak+3*v)/20
            assert v>=r and 16*r>=6*d and max(v-16*r,ak-17*r)+v-r<=0
            al=max(F(17-t,f(t)-K) for t in range(2,17));be=max(F(16-t,f(t)-2*K) for t in range(2,16))
            rho[K]=r;C[K]=ak+2*d+5*(v-r)
            chi[K]=lambda b,k,r=r,v=v,d=d,al=al,be=be:max(r*min(al*(16-b+k),15),r*min(be*(16-b+k),14),(v-r)*min(16-b+k,2),16*r if b<=14 else 0)+d/2*min(16-b+k,12)
        else:
            S=max(t for t in range(1,9) if f(t)<=2*K);P=17-S
            choices={16:[(3,4,F(2)),(4,6,F(1))],18:[(3,5,F(3,2))],20:[(3,6,F(1))],22:[(3,7,F(2))]}.get(K,[])
            st=[];cs={}
            for ell,m0,cc in choices:
                gg=f(m0)-ell*K;m1=17-m0
                assert gg>0 and m0+S-1<=m1 and 0<=cc<=F(ell*S-m0+2,2)
                st.append((gg,cc,m1));cs[ell]=cc
            v=max(F(S+1-cs.get(ell,0),ell-2) for ell in range(3,18));r=(S+1+v)/(16+S+v)
            assert all((1-r)*cc/m1<=r for gg,cc,m1 in st) and (1-r)*(S+1)<=r*(P-1)
            al=max(F(16-t,f(t)-K) for t in range(2,16));be=max(F(P-t,f(t)-2*K) for t in range(S+1,P));ga=max(F(t,f(t)-2*K) for t in range(S+1,2*S+1))
            rho[K]=W(K)*r;C[K]=W(K)*(1+(1-r)*(S+2*v))
            def ch(b,k,K=K,r=r,S=S,P=P,al=al,be=be,ga=ga,st=st):
                j=16-b+k
                return W(K)*(max(min(r*al*j,r*14),min(r*be*j,r*(P-S-1)),min((1-r)*ga*j,(1-r)*2*S))+(1-r)*max([F(0)]+[2*cc/gg*min(j,gg) for gg,cc,m1 in st]))
            chi[K]=ch
    R=sum(rho.values()); X=lambda b,k:sum(ch(b,k) for ch in chi.values())
    Dfun=lambda t:sum(min(rho[K]*t,C[K]) for K in rho)
    L=lambda b:F(b+14,16*b-1)
    mu=lambda b,k:max(F(1),(b-k)*L(b))
    leafcoeff=max(F(0),F(1,8)-beta)
    def leaf_f(b,m):return leafcoeff*((b-m)/(b-1))**(b-1)
    leaf=lambda b,k:leaf_f(b,mu(b,k))
    theta=min(leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
    # Use exact lower theta but floor to make subsequent denominators simpler.
    theta=F((theta*10**6).__floor__(),10**6)
    assert theta>=0 and all(mu(b,0)+1<=b and theta<=leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
    rr=lambda b,k:max(F(0),1-(b-k)*L(b))
    Q=lambda b,k:leaf(b,k)+X(b,k)+theta*rr(b,k)-theta*k*(L(b)-w0)
    G={b:3*h[b]-(C4(b)-zeta)-leaf(b,0)-R-X(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
    slope=max((Q(b,k)-Q(b,0))/k for b in bs for k in range(1,b+1))-theta*w0/2
    V=e(4)+g+2*slope;eta=gamma-e(4)-g-2*slope
    assert eta<=F(1,2)-2*slope
    H={b:3*h[b]-(C4(b)-zeta)-leaf(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
    return dict(B=B,g=g,beta=beta,zeta=zeta,rho=rho,C=C,chi=chi,ds=ds,aa=aa,D=Dfun,R=R,X=X,theta=theta,leaf=leaf,Q=Q,G=G,V=V,eta=eta,H=H,slope=slope)

if __name__=='__main__':
    print('c',c,'M',M,'Rmax',Rmax,'base-charge-3Rmax',base-charge-3*Rmax)
    print('bead polynomial',bead0,b1,b2,'credit',beadcredit,'kappa',kappa)
    for B in range(14,32,2):
        for g in [F(0),F(1,250),F(1,50)]:
            P=coefficients(B,g); print(B,float(g), 'Gmin',float(min(P['G'].values())), 'Gd',float(P['G'][16]),'V',float(P['V']),'eta',float(P['eta']),'sigp-V',float(sigp-P['V']),'Csum',float(sum(P['C'].values())), 'theta',float(P['theta']))

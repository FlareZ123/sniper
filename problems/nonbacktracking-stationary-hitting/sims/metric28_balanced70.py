"""Exact scalar certificate for balanced dual potentials and the d=28 full-degree frontier.
No sampled graphs: all checks use Fraction or integer arithmetic.
"""
from fractions import Fraction as F

d=28; B=54; bs=tuple(range(4,29,2)); ks=tuple(range(4,B,2))
w0=F(2,29); A0=F(3,2)-w0; beta=F(2,B); zeta=F(1,2)-beta
lam=F(27,26)
def A(k):
    m=29-k
    return F(m*(m-1),28*k*29)/(1+28*lam)+F(m,m+1)/(1+(k-1)*lam)+F(k*(k-2),28*(m+1)*30)/(1+29*lam)
c=(F(2,3)-F(1,28)+A(26))/30
M0=[F(0)]+[max(A(2*r)-29*c,r*(A(2)-29*c)) for r in range(1,14)]
M=[max(M0[r],F(r,13)*M0[13]-F(1,20)) for r in range(14)]
h=lambda b:F(1,28)+c-M[(28-b)//2]
assert c==F(897671628751,40511828391300)
assert M[0]==0 and M[13]==M0[13] and h(2)==F(2,3)
assert all(M[r]>=M0[r] for r in range(14))
assert all(M[i]+M[j]<=M[i+j] for i in range(14) for j in range(14-i))
assert -F(2)*(1+F(1,26))/(3*(3+F(2,26)))<=M[1]<=c
Rmax=max(h(2*r)-M[r] for r in range(1,14)); assert Rmax<F(407,500)

def cut(z):
    s=z//2
    return F(28*26,2*27*s*(28-s)-28)
e={k:cut(k)-w0 if k<28 else F(0) for k in range(4,B+1,2)}
dk={k:e[k]-e[k+2] for k in ks}; W={k:F(2,k)-F(2,k+2) for k in ks}; ak={k:W[k]-dk[k] for k in ks}
assert all(dk[k]>=0 for k in ks)
checks=0
for z in range(4,28,2):
    for x in range(z):
        for y in range(z-x):
            H=26+z-2*x; a=27-x; b=y
            den=783*H-28*(a*a+b*b)-2*a*b; num=54*H-(a+b)**2
            assert den>0 and F(num,den)>=cut(z)
            checks+=1
rho={}; Ck={}; chi={}
for K in ks:
    a=ak[K]; delta=dk[K]
    if K<=24:
        assert 0<=a<=12*delta and delta>0
        rho[K]=a/29; Ck[K]=a+2*delta
        chi[K]=lambda j,a=a:a*j/24
    elif K==26:
        b=12*delta; v=a-b; r=(a+3*v)/32
        assert v>=r>0 and 28*r>=b and max(v-28*r,a-29*r)+v-r<=0
        assert all(t*(29-t)>K and F(29-t,t*(29-t)-K)<=F(27,28) for t in range(2,29))
        assert all(t*(29-t)>2*K and F(28-t,t*(29-t)-2*K)<=13 for t in range(2,28))
        rho[K]=r; Ck[K]=a+2*delta+5*(v-r)
        chi[K]=lambda j,r=r,v=v,delta=delta:max(r*min(F(27,28)*j,27),r*min(13*j,26),(v-r)*min(j,2))+delta/2*min(j,24)
    else:
        S=max(s for s in range(1,15) if s*(29-s)<=2*K); P=29-S; L=28
        assert all(t*(29-t)>K for t in range(2,L))
        assert all(t*(29-t)>2*K for t in range(S+1,P))
        assert all(t*(29-t)>2*K for t in range(S+1,2*S+1))
        a1=max(F(L-t,t*(29-t)-K) for t in range(2,L))
        b1=max(F(P-t,t*(29-t)-2*K) for t in range(S+1,P))
        g1=max(F(t,t*(29-t)-2*K) for t in range(S+1,2*S+1))
        r=F(2*(S+1),L+1+2*S)
        assert 0<r<1 and 2*P>=L+1 and min(a1,b1,g1)>0
        rho[K]=W[K]*r; Ck[K]=W[K]*(1+(1-r)*(3*S+2))
        chi[K]=lambda j,r=r,S=S,P=P,a1=a1,b1=b1,g1=g1,K=K:W[K]*max(min(r*a1*j,r*26),min(r*b1*j,r*(P-S-1)),min((1-r)*g1*j,(1-r)*2*S))
assert all(rho[K]>0 and Ck[K]>0 for K in ks)
R=sum(rho.values()); X=lambda j:sum(f(j) for f in chi.values()); D=lambda t:sum(min(rho[K]*t,Ck[K]) for K in ks)

def leaf(b,k):
    mu=max(F(1),F((b-k)*(b+26),28*b-1))
    return (F(2,b)-beta)*((b-mu)/(b-1))**(b-1)
def C4(b):return (A0-F(3,2))*b/2+3-A0
G={b:3*h(b)-(C4(b)-zeta)-leaf(b,0)-R-X(28-b) for b in bs}
g=F(23,5000); thetaG=F(129,10000); glo=F(7,50)
assert all(G[b]>g+thetaG*((28-b)//2) for b in bs)
assert all(G[b]>glo for b in bs if b<28)
inc=F(53,1000); eta=F(13,100); V=F(3,10); gamma=F(1,2)-w0
assert all(leaf(b,k)-leaf(b,0)+X(28-b+k)-X(28-b)<=inc*k for b in bs for k in range(b+1))
assert e[4]+2*inc<=V and min(gamma-e[4],F(1,2))-2*inc>=eta
a=F(1,14); alpha=(1-a)/2; sigma=A0/(1+a)-alpha-F(1,2)/(1+a)**2-a*a/(2*(1+a))
assert sigma==F(2828,6525) and sigma>max(V,gamma)
base=3-A0+alpha+sigma; assert base>3*Rmax
req0=3*Rmax-(3-A0)
assert 92*g+D(92)-zeta>req0
assert 76*g+D(76)-zeta-V>alpha
assert 2*g+D(2)-zeta+10*eta>req0
assert 2*g+D(2)-zeta-V+10*eta>alpha
assert 2*g+D(2)-zeta-V*10>alpha-sigma*9
assert 9*glo+D(9)-zeta>req0
assert 8*glo+D(8)-zeta-V>alpha
s={b:3*h(b)-C4(b) for b in bs}
for t in range(2,9):
    m=min(s[b]+gamma*F(max(0,b-t+1),2) for b in bs if b<28)
    assert t*m>req0 and t*m-gamma>alpha
th=F(82,1000); thL=F(46,1000); beta28=F(1,2)-F(2,28)
assert all(s[b]>=s[28]+th*((28-b)//2) for b in bs)
assert all(s[b]+F(1,2)-F(2,b)>=s[28]+beta28+thL*((28-b)//2) for b in bs)
nprofiles=0; minmargin=None
for t in range(2,27):
    Dt=D(t); k=min(2,t-1)
    for J in range(12*(t-1)+1):
        E=14*t-J
        for p in range(min(9,E)+1):
            qmin=max(0,E-p-t*(t-1)//2,29-t-p)
            P=t*s[28]+k*beta28+th*J-(th-thL)*min(12*k,J)+gamma*qmin
            Q=t*g+thetaG*J+Dt+eta*qmin-V*p-zeta
            req=req0 if p==0 else alpha-sigma*(p-1)
            margin=max(P,Q)-req
            assert margin>0,(t,J,p,margin)
            minmargin=margin if minmargin is None else min(minmargin,margin)
            nprofiles+=1
print('cut triples',checks,'balanced Rmax',Rmax,'base gap',base-3*Rmax)
print('G minimum',min(G.values()),'low degree min',min(G[b] for b in bs if b<28))
print('small full-degree profiles',nprofiles,'minimum margin',minmargin,'PASS')
print('unbounded tails and all low-degree cores PASS')

"""Exact rational certificate for d7-augmented-cubic-agent36.md.
Requires SymPy solely for polynomial expansion. No numerical LP solver."""
from fractions import Fraction as F
from math import comb
import sympy as S
X,Y,U,V=S.symbols('x y u v')
rho=F(13127871,95851112); lam=F(13806045,95851112); cap=F(317829,333976)
R0=F(5,7); B=10; beta=F(14,150); M=F(3,7)+beta*R0
K0=F(43,50); K1=F(9,20)
Dc=1+beta-K0*F(121,120)
s0=(M-beta+(beta-F(5,6)*K0)/7)/7+K1/343

def poly(x,y,a,b):
    R=1-a-b; C=F(1,2)-R/(6*R0); t=x+y; u=x*y
    return ((K0*(x*x+y*y)-K1*(x**3+y**3)+beta*(a*y+b*x))*(1-u)**2-C*(t-2*u)**2-(M-beta*R)*u*(2-t)*(1-u))

def berncoef(p,lo1,hi1,lo2,hi2):
    p=S.Poly(p.subs({X:lo1+(hi1-lo1)*U,Y:lo2+(hi2-lo2)*V},simultaneous=True),U,V)
    d=p.degree(U); e=p.degree(V); pd={m:F(c) for m,c in p.terms()}
    return min(sum(pd.get((k,l),0)*F(comb(i,k),comb(d,k))*F(comb(j,l),comb(e,l))
        for k in range(i+1) for l in range(j+1)) for i in range(d+1) for j in range(e+1))

def scalar():
    s=F(5,42); h=F(1,6)
    zones=[('small',X,X*Y,0,s,0,1,F(6,5)*X,F(6,5)*X*Y),
           ('mixed',X,Y,s,h,0,s,F(1,7),F(6,5)*Y),
           ('large',X,Y,s,h,s,h,F(1,7),F(1,7))]
    for name,x,y,l1,h1,l2,h2,ua,ub in zones:
        for i,a in enumerate([F(5,6)*x,ua]):
            for j,b in enumerate([F(5,6)*y,ub]):
                p=poly(x,y,a,b)
                if name=='small': p=S.cancel(p/X**2)
                if name=='large' and i==j==1:
                    mid=(l1+h1)/2
                    m=min(berncoef(p,l1,mid,l2,h2),berncoef(p,mid,h1,l2,h2))
                else: m=berncoef(p,l1,h1,l2,h2)
                assert m>0,(name,i,j,m)
                print('Bernstein',name,i,j,m)
    assert M-beta+(beta-F(5,6)*K0)/7>0
    assert M-beta+2*(beta-F(5,6)*K0)/7>0
    # finite cluster checks for (4)
    for j in range(1,8):
        for m in (1,2):
            b=max(0,j*(8-j)-3*m)
            assert j+F(7,2)*b+F(7,2)*(m-2)>=F(9,2)
    for r,s in [(4,1),(5,1),(6,2)]:
        eta=F(7,7-r)
        for j in range(1,8):
            assert j+eta*max(0,j*(8-j)-r)>=8
            if j>s: assert j+eta*max(0,j*(8-j)-2*r)>=8-s

def rows(P):
    rs=list(range(P,B)); ix={r:i+2 for i,r in enumerate(rs)}; N=2+len(rs); ans={}
    def add(d,b,name,c=0):
        row=[F(0)]*N
        for i,v in d.items(): row[i]=F(v)
        ans[name]=(row,F(b),F(c))
    add({0:1},F(1,7),'A')
    for r in rs:
        if r+1<B: add({ix[r]:1,ix[r+1]:-1},0,f'm{r}')
        add({ix[r]:1},1,f'n{r}',-1)
        for tt in range(2,30):
            t=F(tt,2); d={ix[i]:1 for i in rs if i<r}
            d[ix[r]]=2*t-r-1; d[0]=-t*t; d[1]=-1
            add(d,0,f'h{r}:{t}',-(2*t-1))
        if r==3: add({ix[r]:F(9,2),1:-F(7,2)},1,'p3',-8)
        if r==4: add({ix[r]:F(11,4),1:-F(77,24)},1,'p4',-8)
        if r==5: add({ix[r]:F(11,4),1:-F(21,4)},1,'p5',-8)
        if r==6: add({ix[r]:F(13,6),1:-F(49,6)},1,'p6',-8)
    return ans

CASES=[
(3,F(1,7),[F(3,10),F(2,5),F(1,2)]+[F(7,10)]*4,340,None,{'A':41342560,'p3':9093271,'p4':7696337,'p5':4013596,'h6:11/2':1612371,'m7':2060294,'h7:5':383553,'m8':2060385,'h9:11/2':11164218}),
(4,F(4,35),[F(2,5)]*2+[F(3,5)]*4,33,None,{'p4':9059671,'p5':5481062,'h6:6':408045,'p6':3236493,'h7:6':1672412,'h8:6':1924541,'h9:11/2':1699342,'h9:6':3706633}),
(5,F(11,140),[F(2,5)]+[F(1,2)]*4,22,None,{'p5':6194563,'p6':4934652,'h7:13/2':1653414,'h8:13/2':1802377,'h9:6':2853235,'h9:13/2':1139819}),
(6,F(1,14),[F(1,2)]*4,18,23,{'h6:7':195769,'p6':5094636,'h7:7':1666134,'h8:7':1784216,'h9:7':2281481}),
(7,F(1,14),[F(1,2)]*3,16,20,{'h7:21/2':943327,'h8:21/2':854847,'h9:9':551709,'h9:11':392688}),
]

def affine(P,an,ns,qmin,capmin,weights):
    rs=list(range(P,B)); ar=[]; h=F(0)
    for r,n in zip(rs,ns):
        c=F(14,15*r*(r+1))
        ar.append(c*(1-n*(2+(r-1)*n)/(1+(r-1)*n)**2))
        h+=c*n*n/(1+(r-1)*n)**2
    D=Dc+2*K1*an; Q0=beta+K1*an*an+h; Kbase=s0+h; C0=1-M
    R=rows(P); L=[F(0)]*(2+len(rs)); Bq=Bc=F(0)
    for name,num in weights.items():
        w=F(num,10**9); assert w>=0
        row,b,c=R[name]
        L=[a+w*x for a,x in zip(L,row)]; Bq+=w*b; Bc+=w*c
    Q=Q0+Bq+max(F(0),-D-L[0])/7+sum(max(F(0),a-b) for a,b in zip(ar,L[2:]))
    Kb=Kbase-L[1]; C=C0+Bc
    assert Q<rho and Kb<lam
    assert Q*qmin+Kb+C<rho*qmin-lam
    if capmin:
        assert Q<F(1,8) and Kb<F(1,8)
        assert Q*capmin+Kb+C<cap+F(capmin-8,8)
    print(P,'Q,Kb,C',Q,Kb,C,'threshold',qmin,'cap',capmin)

if __name__=='__main__':
    scalar()
    for case in CASES: affine(*case)
    print('PASS: all exact scalar and dual certificates')

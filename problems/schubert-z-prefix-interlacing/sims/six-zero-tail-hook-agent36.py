import sympy as s
from sympy.polys.rings import ring
from sympy import QQ,ZZ
from math import comb
import time
# u parity tracked by polynomial in u, replace even powers after numerator product.
R,n,a,u=ring('n,a,u',QQ); X=u*u
H=(n+3)*(n+4); D=(n+3)*(a*n*(n+1)+n+4)+n*(n+4-3*a)*X
K=n*((a-1)*n*n+(7*a-3)*n+4+(n+4-3*a)*X)
maxz=6
# Denominator of B_j, j>=1, is prod_{i=1}^{j-1} (n-i)(X+4).
B=[(R.one,R.zero),(R.zero,R.one)]
den=[R.one,R.one]
for j in range(2,maxz+2):
    g=(n-j+1)*(X+4); q=den[-1].exquo(den[-2])
    B.append(tuple((2*n-2*j+5)*u*B[-1][i]-(n-j+4)*q*B[-2][i] for i in range(2)))
    den.append(den[-1]*g)
Ps=[(D,K,H)]
for z in range(1,maxz+1):
    E,F,fac=Ps[-1]; g=(n-z)*(X+4); fac=fac*g
    rz=sum((-1)**k*comb(z,2*k)*(comb(2*k,k)//(k+1))*u**(z-2*k) for k in range(z//2+1))
    E=g*E-a*fac+H*rz*(a*g*B[z][0]-(a-1)*u*B[z+1][0])
    F=g*F-(a-1)*fac-H*(rz*(a*g*B[z][1]-(a-1)*u*B[z+1][1])).exquo(u)
    Ps.append((E,F,fac))
# Convert ring even u to n,a,X.
S,nn,aa,xx=ring('n,a,X',QQ)
def conv(p):
    assert all(k%2==0 for (i,j,k) in p)
    return S.from_dict({(i,j,k//2):v for (i,j,k),v in p.items()})
Ps=[tuple(map(conv,q)) for q in Ps]
T,N,A,y=ring('N,A,y',QQ)
def trans(f,cap,base):
    degree=f.degree(xx); coeffs=[T.zero for _ in range(degree+1)]
    powers_n=[(N+base)**i for i in range(f.degree(nn)+1)]
    powers_a=[(A+1)**i for i in range(f.degree(aa)+1)]
    for (i,j,k),v in f.items():coeffs[k]+=v*powers_n[i]*powers_a[j]
    return sum(coeffs[k]*cap**k*y**k*(1+y)**(degree-k) for k in range(degree+1))
def positive(p,degree):
    return all(c>=0 for c in p.values()) and all(p.get((0,0,i),0)>0 for i in range(degree+1))
def find_square(p,z):
    p=p.copy(); top=(3*z+2,QQ(1,3**z)); k,c=top
    p-=c*N**k*(N*N-N*A+A*A)*y**z*(1+y)
    squares=[]
    for (e,i,j),c in sorted(p.items(),reverse=True):
        if c>=0: continue
        if i!=1:return None,('not linear A',e,i,j,c)
        v2=p.get((e,2,j),0)
        if v2<=0:return None,('no A^2',e,j,c)
        t=v2/2; b=-c/(2*t)
        p-=t*N**e*(A-b)**2*y**j
        squares.append((e,j,t,b))
    return (p,squares),None

def certify(z,base):
    E,F,fac=Ps[z]; d,k,_=Ps[z-1]; d=d.compose(nn,nn-1); k=k.compose(nn,nn-1); m=nn-1
    V=4*m*d*E-xx*(((2*m+3)*E-(m+3)*F)*k-m*d*E)
    div=(nn+2)*(nn+3)*(xx+4)**z
    for i in range(1,z+1):div*=nn-i
    v=V.exquo(div); assert v.degree(xx)==z+1
    L=(N+base)**2/3; M=(N+base)*(N+base+1)/3; prev=(N+base-1)**2/3
    dT=trans(E,L,base); fT=trans(F,M,base); vT=trans(v,prev,base)
    assert positive(dT,z+1) and positive(fT,z+1)
    res,err=find_square(vT,z); assert res is not None,err
    p,squares=res
    assert positive(p,z+1)
    return len(dT),len(fT),len(p),len(squares)

for z,base in [(4,14),(5,18),(6,25)]:
    m=nn-1; r=nn-z-1
    inc=nn-1+r*(r+1)/2
    fourth=(m*(m-1)/2)**2-m*(m-1)*(m-2)*(m-3)/6
    margin=(inc*inc-fourth).compose(nn,nn+base)
    assert all(c>=0 for c in margin.values()) and margin.get((0,0,0),0)>0
    print('z',z,'base',base,'PASS',*certify(z,base),'root-sum margin PASS')

u,A,X=s.symbols('u A X')
# Direct finite-rank cut polynomials, affine in A.
def R(n):return s.Poly.from_dict({(n-2*k,):(-1)**k*comb(n,2*k)*(comb(2*k,k)//(k+1)) for k in range(n//2+1)},u,domain=ZZ)
Rs=[R(i) for i in range(50)]
def S(n,r):
    p=Rs[n]; q=s.Poly(0,u,domain=ZZ)
    for j in range(1,r+1):
        x=Rs[n]-Rs[j]*Rs[n-j]; p+=x
        q+=x if j==1 else x-Rs[1]*Rs[n-1]+Rs[1]*Rs[j-1]*Rs[n-j]
    return p,q

def parity(p,n):
    assert all((i[0]-n)%2==0 for i,c in p.terms())
    return s.Poly.from_dict({(i[0]//2,):c for i,c in p.terms()},X,domain=ZZ)

def check(n,z):
    r=n-z-1; p,q=S(n,r); b,c=S(n-1,r)
    v,w=p.to_field(),b.to_field()
    while w.degree()>0:
        rem=-v.rem(w)
        assert rem.degree()==w.degree()-1 and rem.LC()>0,(n,z,rem)
        v,w=w,rem
    p,q,b,c=parity(p,n),parity(q,n),parity(b,n-1),parity(c,n-1)
    domain=ZZ.poly_ring(A)
    P=s.Poly(p.as_expr()+A*q.as_expr(),X,domain=domain)
    B=s.Poly(b.as_expr()+A*c.as_expr(),X,domain=domain)
    res=s.Poly(P.resultant(B),A,domain=ZZ)
    assert res.eval(0)!=0
    if res.eval(0)<0:res=-res
    assert all(v>=0 for v in res.all_coeffs())
    assert res.degree()==n-2
    ep,eq=(p,q) if n%2==0 else (b,c)
    assert ep.eval(0)*((-1)**ep.degree())>0 and eq.eval(0)*((-1)**ep.degree())>=0
    return res.degree()

count=0
for z,base in [(4,14),(5,18),(6,25)]:
    for n in range(z+6,base):
        print(z,n,'resultant degree',check(n,z),'PASS'); count+=1
print('PASS',count,'unbounded-width finite-rank cases')

"""Exact regression for the unbounded 4/5-list Wang--Sun companion.
Run: python test_four_five39.py (requires SymPy).
The proof is symbolic plus a run-parity argument, not finite word enumeration.
"""
from functools import lru_cache
from itertools import product
import random
import sympy as s

I = s.eye(2)
@lru_cache(None)
def M(d):
    return s.Matrix([[d, -1], [d*(d-1), -d]])
A, B = M(3), M(4)
J = A*B-3*I
basis = s.Matrix.hstack(*(Q.reshape(4,1) for Q in (I,A,B,J)))
invbasis = basis.inv()
def coords(Q):
    c,u,v,h=invbasis*Q.reshape(4,1)
    return tuple(s.factor(q) for q in (c,3*u+3*v,3*u+4*v,h))
def mat(c,x,y,h):
    return c*I+(4*x/3-y)*A+(y-x)*B+h*J
def R(d,k):
    return M(d+k)*M(d).inv()
def bar(Q):
    return J*Q*J.inv()
def j(Q):
    return coords(Q)[-1]
def equal(a,b):
    assert s.expand(a-b)==0, (a,b,s.factor(a-b))
def eqtuple(a,b):
    for x,y in zip(a,b): equal(x,y)

x,y,X,Y,c,h,m,n,w,W,z,Z=s.symbols('x y X Y c h m n w W z Z')
p,p1,p2,yy,UU,VV=s.symbols('p p1 p2 yy UU VV')
K=mat(0,x,y,0)
H=mat(c,X,Y,h)
L=H+K*K
UA=lambda p:(6*c-24*Z-4*p*p)/5
SA=lambda p:(14*c-36*Z+44*p*p)/5
VB=lambda p,q:2*c-6*Z+4*p*p+4*q*q
SB=lambda p,q:-15*Z-4*(p+q)**2
WA=lambda p:3*(c+6*Z+p*p)/5
WB=lambda p,q:2*c+4*Z+s.Rational(8,3)*(p*p+p*q+q*q)

@lru_cache(None)
def local_second(d,e):
    """The exact adjacent-deficit J-coordinate before simplifying."""
    R1,R2=R(d,1),R(d,2)
    S1=M(d)*R(e,1)*M(d).inv()
    S2=M(d)*R(e,2)*M(d).inv()
    S0=M(d)*R(e,-1)*M(d).inv()
    D0=R(d,-1)
    Kr=K-m*R1-n*S1
    Lr=L-(m*m+w)*R2-(n*n+W)*S2-2*m*n*R1*S1-2*(m*R1+n*S1)*Kr
    return j(D0*S0*Lr+2*m*S0*Kr+2*n*D0*Kr
             +(m*m+s.Rational(d+2,d)*w)*R1*S0
             +(n*n+s.Rational(e+2,e)*W)*D0*S1)

def symbolic():
    assert A*A==3*I and B*B==4*I and J*J==-3*I
    assert A*B+B*A==6*I and A*J==-J*A and B*J==-J*B
    eqtuple([s.trace((A*B)**k) for k in range(6)], [2,6,12,0,-144,-864])
    assert (A*B)**3==24*J and (A*B)**6==-1728*I
    qx=2*x*y-2*y*y
    qy=s.Rational(16,3)*x*x-8*x*y+3*y*y
    for d in (3,4):
        R1,R2=R(d,1),R(d,2)
        equal(j(R1),-s.Rational(1,3))
        equal(coords(R1)[0],1)
        first=j(R(d,-1)*(K-m*R1))
        # B row gives total mean zero once alternating mean vanishes.
        fullfirst=j(R(d,-1)*(K+s.Symbol('b')*I-m*R1))
        if d==3: equal(first,-(m+x)/9)
        else:
            equal(first,0)
            equal(fullfirst,s.Symbol('b')/4)
        Kp=M(d).inv()*(K+m*(bar(R1)-R1))*M(d)
        Lp=M(d).inv()*(L+(m*m+w)*(bar(R2)-R2)
                        +2*m*(K*bar(R1)-R1*K)
                        +2*m*m*(R1*R1-R1*bar(R1)))*M(d)
        Hp=Lp-Kp*Kp
        cp,xp,yp,hp=coords(Kp)
        hc,Xp,Yp,hh=coords(Hp)
        equal(cp,0);equal(hp,0);equal(hc,c);equal(hh,-h)
        if d==3: eqtuple((xp,yp),(x,2*x-y))
        else: eqtuple((xp,yp),((3*y-2*x-m)/2,y))
        Kr=K-m*R1
        Lr=L-(m*m+w)*R2-2*m*R1*Kr
        diag=j(R(d,-2)*Lr+2*m*R(d,-1)*Kr).subs(h,0)
        contracted=j(R(d,-1)*(Lr+2*Z*I)+2*m*Kr
                     +(m*m+s.Rational(d+2,d)*w)*R1).subs(h,0)
        if d==3:
            diag=diag.subs(m,-x); contracted=contracted.subs(m,-x)
            equal(9*diag,-3*X+6*c-4*w-6*x*y+6*y*y)
            equal(9*contracted,-X+3*c-3*w+x*x-4*x*y+3*y*y+6*Z)
            # Exact elimination (not numerical fitting).
            sol=s.solve([diag,contracted],[X,w],dict=True)[0]
            equal(sol[w],WA(x-y)); equal(sol[X]+qx,UA(x-y))
            Xshift=Xp+qx.subs({x:xp,y:yp},simultaneous=True)
            Yshift=Yp+qy.subs({x:xp,y:yp},simultaneous=True)
            equal(Xshift.subs(m,-x),X+qx)
            equal((Yshift+Y+qy).subs(m,-x).subs(sol,simultaneous=True),SA(x-y))
        else:
            equal(72*diag,-6*Y+30*c+12*m*m+36*m*x-12*m*y-9*w+40*x*x-60*x*y+30*y*y)
            equal(24*contracted,6*c+2*m*m+4*m*x-3*w+8*x*x-12*x*y+6*y*y+12*Z)
            sol=s.solve([diag,contracted],[Y,w],dict=True)[0]
            equal(sol[w],WB(x-y,xp-y));equal(sol[Y]+qy,VB(x-y,xp-y))
            Xshift=Xp+qx.subs({x:xp,y:yp},simultaneous=True)
            Yshift=Yp+qy.subs({x:xp,y:yp},simultaneous=True)
            equal(Yshift,Y+qy)
            equal((Xshift+X+qx).subs(sol,simultaneous=True),SB(x-y,xp-y))
    for d,e in product((3,4),repeat=2):
        jj=local_second(d,e)
        x0=p+yy
        y_next=2*x0-yy if d==3 else yy
        sub={x:x0,y:yy,h:0,X:UU-2*x0*yy+2*yy*yy,
             Y:VV-s.Rational(16,3)*x0*x0+8*x0*yy-3*yy*yy,
             m:-x0 if d==3 else -yy-2*(p+p1),
             n:-(p1+y_next) if e==3 else -y_next-2*(p1+p2),
             w:WA(p) if d==3 else WB(p,p1),
             W:WA(p1) if e==3 else WB(p1,p2)}
        jj=s.factor(jj.subs(sub,simultaneous=True))
        if d==3:
            jj=s.factor(jj.subs({UU:UA(p),p1:-p},simultaneous=True))
            if e==4: jj=s.factor(jj.subs(VV,SA(p)-VB(-p,p2)))
            else: jj=s.factor(jj.subs(p2,p))
        else:
            jj=s.factor(jj.subs(VV,VB(p,p1)))
            if e==3: jj=s.factor(jj.subs({UU:SB(p,p1)-UA(p1),p2:-p1},simultaneous=True))
        expected={(3,3):0,(3,4):(Z+c+p*p)/5,
                  (4,3):-(Z+c+p1*p1)/5,(4,4):(p2*p2-p*p)/4}[d,e]
        equal(jj,expected)
    print('Exact symbolic local matrix identities: PASS')

# Independent literal trace computation, not based on relative matrices.
@lru_cache(None)
def T(ds):
    a,b,c,d=1,0,0,1
    for k in ds:
        a,b,c,d=a*k+b*k*(k-1),-a-b*k,c*k+d*k*(k-1),-c-d*k
    return a+d

def shift(ds,minus=(),plus=()):
    x=list(ds)
    for i in minus:x[i]-=1
    for i in plus:x[i]+=1
    return tuple(x)

def coeff(ds,i,j,p):
    """Variance multiplier after w=sigma^2/(d+2)."""
    d=ds[p]; beta=d-(p==i)-(p==j)
    return (s.Rational((d+1)*(d+2),(beta+1)*(beta+2)) if beta+2>d else 0)

def m2value(ds,i,j,mu,ws,root):
    beta=shift(ds,(i,j)); N=len(ds)
    return (sum(mu[p]*mu[q]*T(shift(beta,(),(p,q))) for p in range(N) for q in range(N))
            +sum(ws[p]*coeff(ds,i,j,p)*T(shift(beta,(),(p,p))) for p in range(N))
            -root*T(beta))

def contractions(ds):
    """Check every coefficient of each weighted contraction literally."""
    N=len(ds); E=sum(ds)-N
    assert T(ds)==0
    for p in range(N):
        equal(sum(ds[i]*T(shift(ds,(i,),(p,))) for i in range(N)),(E+1)*T(shift(ds,(),(p,))))
    for i in range(N):
        weights=[d-(j==i) for j,d in enumerate(ds)]
        equal(sum(weights[j]*T(shift(ds,(i,j))) for j in range(N)),(E-1)*T(shift(ds,(i,))))
        for p in range(N):
            base=shift(ds,(i,),(p,p))
            equal(sum(weights[j]*coeff(ds,i,j,p)*T(shift(ds,(i,j),(p,p))) for j in range(N)),
                  (E+1)*(1+s.Rational(2,ds[i])*int(i==p))*T(base))
            for q in range(p,N):
                equal(sum(weights[j]*T(shift(ds,(i,j),(p,q))) for j in range(N)),
                      (E+1)*T(shift(ds,(i,),(p,q)))-T(shift(ds,(i,),(p,)))-T(shift(ds,(i,),(q,))))

def literal_local(ds,rng):
    """Test local matrix normalization against independently computed M2 rows.
    Means are random points of the exact M1 kernel, but w,z are arbitrary.
    Therefore the raw expressions need not vanish; they must agree exactly.
    """
    N=len(ds); E=sum(ds)-N
    ker=s.Matrix(N,N,lambda i,j:T(shift(ds,(i,),(j,)))).nullspace()
    mu=s.zeros(N,1)
    for v in ker:mu+=rng.randint(-5,5)*v
    assert sum(mu)==0 and sum((-1)**i*mu[i] for i in range(N))==0
    ws=[s.Rational(rng.randint(1,9),rng.randint(1,4)) for i in range(N)]
    root=s.Rational(rng.randint(1,9),rng.randint(1,4))
    for start in range(N):
        dd=ds[start:]+ds[:start]
        mm=list(mu)[start:]+list(mu)[:start]
        ww=ws[start:]+ws[:start]
        P=I; r1=[]; r2=[]
        for d in dd:
            r1.append(P*R(d,1)*P.inv());r2.append(P*R(d,2)*P.inv());P=P*M(d)
        lam=coords(P)[-1];assert P==lam*J and lam!=0
        scale=-6*lam
        k=s.zeros(2);ell=-root*I
        for i in range(N):
            k+=mm[i]*r1[i];ell+=(mm[i]**2+ww[i])*r2[i]
            for j2 in range(i+1,N):ell+=2*mm[i]*mm[j2]*r1[i]*r1[j2]
        hh=ell-k*k
        kc,kx,ky,kh=coords(k);hc,hx,hy,hj=coords(hh)
        equal(kc,0);equal(kh,0)
        d=dd[0];mu0=mm[0];w0=ww[0]
        kr=k-mu0*r1[0];lr=ell-(mu0**2+w0)*r2[0]-2*mu0*r1[0]*kr
        diag=j(R(d,-2)*lr+2*mu0*R(d,-1)*kr)
        equal(scale*diag,m2value(dd,0,0,mm,ww,root))
        con=j(R(d,-1)*(lr+2*root/(E+1)*I)+2*mu0*kr+(mu0**2+s.Rational(d+2,d)*w0)*r1[0])
        direct=sum((dd[k2]-(k2==0))*m2value(dd,0,k2,mm,ww,root) for k2 in range(N))
        equal(scale*con,direct/(E+1))
        pair=local_second(d,dd[1]).subs({x:kx,y:ky,X:hx,Y:hy,c:hc,h:hj,
                                        m:mu0,n:mm[1],w:w0,W:ww[1]},simultaneous=True)
        equal(scale*pair,m2value(dd,0,1,mm,ww,root))

if __name__=='__main__':
    symbolic()
    rng=random.Random(3945)
    profiles=[]
    for n2 in (6,8,10,12,18):
        if n2<=10:
            candidates=[ds for ds in product((3,4),repeat=n2) if T(ds)==0]
            rng.shuffle(candidates);profiles+=candidates[:2]
        else:
            while len([ds for ds in profiles if len(ds)==n2])<1:
                ds=tuple(rng.choice((3,4)) for _ in range(n2))
                if T(ds)==0 and ds not in profiles:profiles.append(ds)
    for ds in profiles:
        contractions(ds);literal_local(ds,rng)
        T.cache_clear()
    print(f'Literal trace contractions and local row normalization: PASS ({len(profiles)} profiles, n=6..18)')

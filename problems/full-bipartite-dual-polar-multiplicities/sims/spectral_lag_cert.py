"""Exact polynomial certificates for A61 all-rank absolute spectral lag comparison."""
from collections import defaultdict
from math import comb
from sympy.polys.rings import ring
from sympy import ZZ
import sympy as sp
from time import perf_counter
R,q,a=ring('q,a',ZZ)

def atransform(P,which):
    # a=(num0+num1*v)/(den*(1+v)), v>=0.
    # a_lo=q/(1+q), a_star=q-10q^3/(10+21q), a_hi=q.
    d=max(j for i,j in P)
    S,Q,V=ring('q,v',ZZ)
    if which=='low':
        num=Q*(10+21*Q)+(Q*(10+21*Q)-10*Q**3)*(1+Q)*V
        den=(1+Q)*(10+21*Q)*(1+V)
    elif which=='high':
        num=Q*(10+21*Q)-10*Q**3+Q*(10+21*Q)*V
        den=(10+21*Q)*(1+V)
    else: raise ValueError(which)
    out=S.zero
    for j in range(d+1):
        coeff=S.from_dict({(i,0):c for (i,k),c in P.items() if k==j})
        if coeff:out+=coeff*num**j*den**(d-j)
    return out

def positive_box(P,which,label,verbose=True):
    S=atransform(P,which)
    n=max(i for i,j in S);m=max(j for i,j in S)
    # q=u/(1+2u), homogeneous degree n.
    result=defaultdict(int)
    factors=[[comb(n-i,k)*2**k for k in range(n-i+1)] for i in range(n+1)]
    for (i,j),c in S.items():
        for k,f in enumerate(factors[i]): result[i+k,j]+=int(c)*f
    bad=[(k,c) for k,c in result.items() if c<0]
    nonzero=sum(c!=0 for c in result.values())
    # Strict positivity all four parameter faces, including q=1/2, a endpoints.
    corners=[result[n,0],result[n,m]]
    face0=any(c>0 for (i,j),c in result.items() if j==0)
    facem=any(c>0 for (i,j),c in result.items() if j==m)
    if verbose:print(label,'deg',n,m,'nonzero',nonzero,'bad',len(bad),'corners',all(c>0 for c in corners), 'faces',face0,facem,flush=True)
    return len(bad)==0 and all(c>0 for c in corners) and face0 and facem, nonzero, bad[:5]

def central_polys(N):
    L=[{0:R.one}];K=[R.one]
    for D in range(1,N+1):
        B=a*q**(D-1);A=1-a;C=a*(1-q**(D-1))*(1+a*q**(D-2)) if D>=2 else R.zero
        f=L[-1];g=L[-2] if D>=2 else {}
        # Store only nonnegative k by symmetry, including center's double neighbor.
        L.append({k:A*f.get(k,R.zero)+B*(f.get(abs(k-1),R.zero)+f.get(k+1,R.zero))+C*g.get(k,R.zero) for k in range(D+1)})
        K.append(K[-1]*(1+a*q**(D-1)))
    return L,K

def rank1_exclusion(N=14):
    L,K=central_polys(N)
    Ktail=R.one
    for D in range(2,N+1):
        Ktail*=1+a*q**(D-1)
        poly=L[D][0]-(1-a)*Ktail
        ok,n,bad=positive_box(poly,'high',f'rank1 exclusion D={D}')
        if not ok: print('BAD',bad,flush=True)
        assert ok
    # D=3 -> D=6 central decrease on a1..astar.
    poly=L[3][0]*K[6]-L[6][0]*K[3]
    ok,n,bad=positive_box(poly,'low','rank3->6')
    if not ok: print('BAD',bad,flush=True)
    assert ok

def limit_exclusion(N=12,L=3):
    P=[R.one]
    for n in range(1,L+1):P.append(P[-1]*(1-q**n))
    S=R.zero
    for l in range(L+1):
        tail=R.one
        for i in range(l+1,L+1):tail*=1-q**i
        S+=a**(2*l)*q**(l*(l-1))*tail**2
    K=R.one
    for i in range(N):K*=1+a*q**i
    poly=100*(1+a)*(1-q-a*q**N)**2*S-(100*(1-a)+(1+a)*q**5)*K**2*P[-1]**2*(1-q)**2
    ok,n,bad=positive_box(poly,'high',f'limit N={N},L={L}')
    if not ok:print('BAD',bad,flush=True)
    assert ok

def rational_certificates():
    q,a,x,h=sp.symbols('q a x h')
    delta=q-a; p=a*q; b=p/(1-q); b1=b*q/(1+q)
    umin=(1-x)*delta/(delta*delta+p*(1-q))
    f1=(delta+p*h)/(1-q*x)
    f2=(delta*f1+p)/(1-q*q*x)
    f3=(delta*f2+p*f1)/(1-q**3*x)
    fm2=(1-x-delta*h)/p
    w1=(1-q*q*x)/(1+a*q*q*x)
    w2=w1*(1-q**3*x)/(1+a*q**3*x)
    # Normalized first two l summands of the central gap, t even >=2.
    G2=f1+w1*f2-b*(1+w1*f1)+b*b*(h+w1-b1*(fm2+w1*h))
    G3=f1+w1*f2+w2*f3-b*(1+w1*f1+w2*f2)+b*b*(h+w1+w2*f1-b1*(fm2+w1*h+w2))
    den0=(1-q)**3*(1+q)*(1-q*x)
    den1=(a-q)**2+a*q*(1-q)
    # The explicit denominators here are strictly positive in the box.
    # Verify symbolic cancellation and use only the expanded numerator.
    base2=sp.cancel(den0*(1+a*q*q*x)*G2)
    base3=sp.cancel(den0*(1+a*q*q*x)*(1+a*q**3*x)*G3)
    def linear_parts(base):
        P=sp.Poly(base,h)
        assert P.degree()==1
        return P.nth(0),P.nth(1)
    z2,y2=linear_parts(base2);z3,y3=linear_parts(base3)
    exprs=[('m2 lower bound',z2*den1+y2*(1-x)*delta,2),
           ('m3 h derivative',y3,2),
           ('m3 lower bound',z3*den1+y3*(1-x)*delta,4)]
    # Sparse homogeneous substitutions: a=(num0+num1*v)/(den0*(1+v)),
    # x=q^r*w/(1+w), q=u/(1+2*u). Keep exact integer coefficients.
    S,Q,V,X=ring('q,v,x',ZZ)
    num=Q*(10+21*Q)+(Q*(10+21*Q)-10*Q**3)*(1+Q)*V
    den=(1+Q)*(10+21*Q)*(1+V)
    for label,expr,r in exprs:
        P=sp.Poly(expr,q,a,x,domain=ZZ)
        na=P.degree(a)
        H=S.zero
        for j in range(na+1):
            c=S.from_dict({(i,0,k):int(c) for (i,l,k),c in P.terms() if l==j})
            if c:H+=c*num**j*den**(na-j)
        nx=max(k for i,j,k in H)
        J=defaultdict(int)
        for (i,j,k),c in H.items():
            for z in range(nx-k+1):J[i+r*k,j,k+z]+=int(c)*comb(nx-k,z)
        J={ijk:c for ijk,c in J.items() if c}
        nq=max(i for i,j,k in J)
        out=defaultdict(int)
        factors=[[comb(nq-i,z)*2**z for z in range(nq-i+1)] for i in range(nq+1)]
        for (i,j,k),c in J.items():
            for z,f in enumerate(factors[i]):out[i+z,j,k]+=c*f
        out={ijk:c for ijk,c in out.items() if c}
        n=max(i for i,j,k in out);m=max(j for i,j,k in out);l=max(k for i,j,k in out)
        assert all(c>0 for c in out.values())
        assert all(out.get((n,j,k),0)>0 for j in (0,m) for k in (0,l))
        print(label,'deg',n,m,l,'nonzero',len(out),'PASS',flush=True)


def rank1_formula():
    L,K=central_polys(3)
    # Exact rank1 minus rank3 center numerator after multiplication by K3.
    assert (1-a)*(1+a*q)*(1+a*q*q)-L[3][0]==2*a*(1-a)*(q+q*q-a*(1+q+q*q))


def diagnostics():
    from fractions import Fraction as F
    pairs={(F(i,20),F(j,20)) for i in range(1,11) for j in range(1,11)}
    for Q in (F(1,2),F(2,5),F(1,3),F(1,4),F(1,10),F(1,30)):
        pairs.add((Q,Q/(1+Q)));pairs.add((Q,Q*(1+Q)/(1+Q+Q*Q)))
        pairs.add((Q,Q-10*Q**3/(10+21*Q)))
    checks=0
    for Q,a in sorted(pairs):
        M=18
        p=[{0:F(1)}]
        for D in range(1,M+1):
            x=Q**(D-1);A=(1-a)/(1+a*x);B=a*x/(1+a*x);C=a*(1-x)/(1+a*x)
            f=p[-1];g=p[-2] if D>=2 else {}
            p.append({k:A*f.get(k,0)+B*(f.get(k-1,0)+f.get(k+1,0))+C*g.get(k,0) for k in range(-D,D+1)})
        astar=Q-10*Q**3/(10+21*Q)
        for m in range(1,11):
            criterion=p[m+1][0]<=p[1][0]
            for D in range(1,M-m+1):
                for k in range(1,D+1):
                    T=lambda j:sum(x for l,x in p[j].items() if abs(l)>=k)
                    gap=T(D+m)-T(D)
                    if criterion:assert gap>=0
                    if a<=Q and m>=2 and k>=2:assert gap>0
                    if a<=astar and D>=2 and m>=2:assert gap>0
                    checks+=1
            if a>=astar:assert not criterion
        if a<=Q:
            assert (p[3][0]<=p[1][0])==(a<=Q*(1+Q)/(1+Q+Q*Q))
    print('PASS',len(pairs),'pairs',checks,'exact lag/tail comparisons',flush=True)

if __name__=='__main__':
    t=perf_counter();rank1_formula();rank1_exclusion();limit_exclusion();rational_certificates();diagnostics();print('PASS seconds',perf_counter()-t)

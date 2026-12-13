"""All-order exclusion of cyclic degree-class complements up to a size limit.
Exact integer/rational arithmetic; factors asserted below 2**64 with deterministic primality test.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd,isqrt,prod
import sympy as S
p=S.symbols('p')

@lru_cache(None)
def scalars(X,b):
    u=X-3;q=b+1;a=p-1;Y=S.Rational(X,b)*a;s=X+Y
    t=1/s;w=1/(u+p);v=u/(q*(u+p));h=X/s;eta=1/(h/w+(1-h)/v)
    G=1/(1-t-w);Go=1/(1-t-v);c=1/(1-w-v);ci=1/(1-2*w);co=1/(1-2*v)
    A0=(1-2*t)*t/(1+eta)
    U=A0+(w-t)**2;D=(1-t-w)*(w+t-2*t*eta/(1+eta));Q=(1-t-w)*(h+(1-h)*w/(1-t))
    W=A0+(v-t)**2;Uio=A0+(w-t)*(v-t)
    return tuple(S.cancel(f) for f in (Go,c,co,ci,G,U,D,Q,W,Uio))

def numden(f):
    a,b=S.cancel(f).as_numer_denom()
    return S.Poly(a,p,domain=S.ZZ),S.Poly(b,p,domain=S.ZZ)

def bezout_const(J,f):
    a,b,g=S.gcdex(J.to_field(),f.to_field())
    assert g.degree()==0,(J,f,g)
    a,b=a.mul_ground(1/g.LC()),b.mul_ground(1/g.LC())
    C=int(S.ilcm(*[z.q for z in a.all_coeffs()+b.all_coeffs()]))
    ai,bi=S.Poly(a.mul_ground(C),p,domain=S.ZZ),S.Poly(b.mul_ground(C),p,domain=S.ZZ)
    assert ai*J+bi*f==S.Poly(C,p,domain=S.ZZ)
    return C

@lru_cache(None)
def factors(n):
    d={int(k):int(v) for k,v in S.factorint(int(n)).items()}
    assert prod(k**v for k,v in d.items())==n
    assert all(1<k<2**64 and S.isprime(k) for k in d)
    return d

def bound(X,b):
    Go,c,co,ci,G,U,D,Q,W,_=scalars(X,b)
    gn,J=numden(Go);cn,cd=numden(c);on,od=numden(co);cin,cid=numden(ci);gin,gid=numden(G)
    un,ud=numden(U);dn,dd=numden(D);qn,qd=numden(Q);wn,wd=numden(W)
    fs=[gn,cd,od,cin,cid,gid,ud,dd,qd,wn]
    cs=[bezout_const(J,f) for f in fs];fac=[factors(C) for C in cs]
    primes=set().union(*(set(f) for f in fac));powers={}
    for ell in sorted(primes):
        g,c,o,cin,cid,gid,ud,dd,qd,w=[f.get(ell,0) for f in fac]
        B=max(gid,cid,c);K=max(ud,dd,qd);R=max(c,o);j=K+B+cin
        cap=max(g,c,o,cin,cid,gid,ud,dd,qd,w,g+R,g+2*c+cin,g+(w+max(R,2*c+j))//2)
        if cap:powers[ell]=cap
    return J,powers

def feasible(X,b,k):
    u=X-3;q=b+1;a=k-1
    if k<2 or k*q%u or X*a%b:return False
    Y=X*a//b;v0=k*q//u;d=u+k;e=v0+q
    return (min(d,e)>=4 and a<Y and b<X and Y>=v0+3 and max(d,e)<X+Y and d!=e and X*u%2==0 and Y*v0%2==0)

def p_candidates(X,b,J,powers):
    A,B,C=map(int,J.all_coeffs());assert A>0 and B>0
    vals=[1]
    for ell,r in powers.items():vals=[v*ell**i for v in vals for i in range(r+1)]
    out=[];np=0
    for d in vals:
        if d<4*A+2*B+C:continue
        dis=B*B+4*A*(d-C)
        if dis<0:continue
        rt=isqrt(dis)
        if rt*rt!=dis or (rt-B)%(2*A):continue
        k=(rt-B)//(2*A);assert k>=2 and A*k*k+B*k+C==d;np+=1
        if feasible(X,b,k):out.append(k)
    return np,sorted(out)

def val(n,ell):
    if n==0:return float('inf')
    n=F(n);a,b=n.numerator,n.denominator;r=0
    while a%ell==0:a//=ell;r+=1
    while b%ell==0:b//=ell;r-=1
    return r

def evaluate(X,b,k):
    return tuple(F(f.subs(p,k)) for f in scalars(X,b))

def sparse_gate(X,b,k,vals,primes):
    Go,c,co,ci,G,U,D,Q,W,_=vals;v0=k*(b+1)//(X-3);a=k-1
    for ell in primes:
        z=val(Go,ell);r=min(val(b*c+v0*co,ell),val(co,ell));gam=val(c,ell);alpha=val(ci,ell)
        if z>=r or 2*gam-z<=alpha:continue
        m0=min(val(U,ell),val(D,ell),val(Q,ell));mB=min(val(G,ell),alpha,val(a*c,ell));j=m0+mB-alpha
        if -2*z+min(r,2*gam+j)>val(W,ell):return ell
    return None

def simultaneous_gate(X,b,k,vals,primes):
    Go,c,co,ci,G,U,D,Q,W,Uio=vals;a=k-1
    for ell in primes:
        m=-val(Go,ell)
        if m<=0 or val(c,ell)!=-m or min(val(G,ell),val(ci,ell),val(co,ell))<=-m:continue
        if min(val(U,ell),val(D,ell),val(Q,ell),val(Uio,ell))<m or val(W,ell)>=m:continue
        res=lambda x:(x.numerator*pow(x.denominator,-1,ell))%ell
        C=res(ell**m*c);H=(res(ell**m*Go)+b*C)%ell
        if not H:continue
        if X%2 and ell!=2:return ell
        rho=(a*H*pow(C,-1,ell))%ell
        if X%2:
            if (a-rho)%ell or a*(b-1)%ell:return ell
        elif (a*(b-1)-(X//2-1)*(a-rho))%ell:return ell
    return None

def real_gate(X,b,k,vals):
    Go,c,co,ci,G,U,D,Q,W,_=vals;A=Q-X*U;Z=D-U-A;L=G+X*ci+(k-1)*c
    assert A*L<1
    if Z<=0:return True
    return max(A*L,A*L+(Z*L/2-A*ci)*F(40,X*X))<1

def run(limit):
    counts=[0]*7;remaining=[]
    for X in range(5,limit+1):
        for b in range(2,X):
            u=X-3;q=b+1
            if b*q>=X*u or q==u or X>=7*b or gcd(b//gcd(b,X),u//gcd(u,q))>1:continue
            counts[0]+=1;J,powers=bound(X,b);counts[1]+=prod(r+1 for r in powers.values())
            np,pp=p_candidates(X,b,J,powers);counts[2]+=np;counts[3]+=len(pp)
            for k in pp:
                vals=evaluate(X,b,k);den=vals[0].denominator
                # The actual rational denominator divides J(k); enumerate only its certified prime divisors.
                primes=[ell for ell in powers if den%ell==0]
                for ell in primes:
                    while den%ell==0:den//=ell
                assert den==1
                ell=sparse_gate(X,b,k,vals,primes)
                if ell:counts[4]+=1;continue
                ell=simultaneous_gate(X,b,k,vals,primes)
                if ell:counts[5]+=1;print('simultaneous',X,b,k,ell,flush=True);continue
                if real_gate(X,b,k,vals):counts[6]+=1;continue
                remaining.append((X,b,k))
        print(X,counts,'remaining',remaining,flush=True)
    if limit==20:assert counts==[69,25241498,434,79,73,1,5] and not remaining
    return counts,remaining

if __name__=='__main__':
    import sys
    run(int(sys.argv[1]) if len(sys.argv)>1 else 20)

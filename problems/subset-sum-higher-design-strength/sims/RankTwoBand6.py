"""Exact rank-two expanded upper-edge band (s^2 <= 6d) exclusion. Python 3 + SymPy 1.14.
All polynomial/interval/candidate arithmetic is exact; no p cutoff.
Run: python RankTwoBand6.py [--high|--low] (default both).
"""
from bisect import bisect_left
from collections import defaultdict
from math import gcd, isqrt
import sys
import sympy as S


def generate():
    # Verify the rational radical approximation remainder in the proof.
    x,rho=S.symbols('x rho')
    A=2-2*rho*x*x+rho*rho*x**4;T=2-6*rho*x*x+4*rho*rho*x**4;L=4-3*rho*x*x
    D=2-rho*x*x;S0=rho*rho*x*x*(1-x)
    r=D-2*S0/D-2*S0**2/D**3
    W=T*(3-rho*x*x)*(2-x);negB=2-2*rho*x-rho*x*x+2*rho*rho*x**3
    V=W*(negB+r)/(2*A*A*rho*x**3)-(1-rho*x)*L*L/(A*rho*x**3)+3/x**2-4/x+(2/x+3)/(rho*x*x)
    E=8/x**2-(S.Rational(19,2)+S.Rational(3,2)*rho)/x+S.Rational(11,2)+S.Rational(21,4)*rho
    den=4*(rho*x*x-2)**3*A*A
    num=S.cancel((V-E)*den/x)
    P=S.Poly(num,x,rho,domain=S.QQ)
    bound=sum(abs(c)*S.Rational(1,256)**i*6**j for (i,j),c in P.terms())
    assert len(P.terms())==36
    assert bound/(4*S.Rational(199,100)**5)<173
    assert S.Rational(173,256)+384*6**5/(S.Rational(199,100)**5*256**3)<S.Rational(7,10)
    # Generate the three exact reduced coefficients of the integer-U quadratic.
    d,s,w=S.symbols('d s w');j=d-s
    A=2*d*d-2*d+1;L=4*d-3;T=A-L;R=(3*d-1)*(2*s-1)
    X=A-j*L;Y=A+s*L;W=T*R;t=T*X*Y;base=j*s*L*L
    B2=-2*d*j-d+2*j;B1=-2*d*d+2*d*j+3*d+2*j-2;B0=4*s-2
    C3=-j*s;C2=d*j+d-j*j-2*j;C1=-d+2*j+1
    q2=C3*R;q1=S.cancel((B2*X*Y+C2*A*R+L*q2)/A);q0=S.cancel((B1*X*Y+C1*A*R+L*q1)/A)
    result=[]
    for sig in (0,1):
        e=-3*s*s+(4+8*sig)*s-4*sig
        k=base+A*e+A*d*(-2*s-3+w);v=S.cancel((t-L*k)/A)
        P2=A*k*k+B2*W*k+C3*W*W;P1=2*A*k*v+B1*W*k+W*T*q1;P0=A*v*v+B0*W*k+W*T*q0
        N1=W*d*d;N0=v if sig else -v;K=W-k if sig else k
        numerators=[P2*N0*N0+P1*N0*K+P0*K*K,2*P2*N1*N0+P1*N1*K,P2*N1*N1]
        common=d*d*A*W*W
        ts=[]
        for numerator in numerators:
            poly=S.Poly(S.cancel(numerator/common),d,s,w,domain=S.ZZ)
            assert all(i<=8 and k<=3 for (i,j,k),c in poly.terms())
            assert S.expand(poly.as_expr()*common-numerator)==0
            ts.append([(powers,int(c)) for powers,c in poly.terms()])
        result.append(ts)
    print('exact expansion and reduced quadratic coefficient identities: PASS',flush=True)
    return result


def trim(p):
    while len(p)>1 and p[-1]==0:p.pop()
    return p


def mul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):r[i+j]+=x*y
    return trim(r)


def combine(a,b,ka=1,kb=1):
    r=[0]*max(len(a),len(b))
    for i,x in enumerate(a):r[i]+=ka*x
    for i,x in enumerate(b):r[i]+=kb*x
    return trim(r)


def ev(p,x):
    r=0
    for a in reversed(p):r=r*x+a
    return r


def at_u(Q,u):return combine(combine(Q[0],Q[1],1,u),Q[2],1,u*u)


def substitute(terms,dnum,den,g,m):
    dp=[[1]]
    for _ in range(8):dp.append(mul(dp[-1],dnum))
    dd=[den**(8-i) for i in range(9)];ww=[m**i*g**(3-i) for i in range(4)]
    result=[]
    for ts in terms:
        r=[0]*32
        for (i,j,k),c in ts:
            v=c*dd[i]*ww[k]
            for z,a in enumerate(dp[i]):r[z+j]+=v*a
        result.append(trim(r))
    return result


def signcert(p,sg,s):
    # Leading coefficient dominates all negative lower terms of sg*p.
    return sg*p[-1]*s**(len(p)-1)>sum(-sg*a*s**i for i,a in enumerate(p[:-1]) if sg*a<0)


def threshold(checks):
    assert all(p[-1]*sg>0 for p,sg in checks), 'asymptotic sign failure'
    def good(s):return all(signcert(p,sg,s) for p,sg in checks)
    if good(256):return 256
    hi=512
    while not good(hi):hi*=2
    lo=hi//2+1
    while lo<hi:
        m=(lo+hi)//2
        if good(m):hi=m
        else:lo=m+1
    return lo


def large_threshold(Q,sig,g,L):
    sg=1 if L>0 else -1
    assert L!=0 and sg*Q[2][-1]>0
    ck=[(Q[2],sg)];f1=at_u(Q,1);delta=combine(Q[2],Q[1],3,1)
    if sig or L<0 or L>4096*g*g:return threshold(ck+[(f1,sg),(delta,sg)])
    a,r=divmod(4096*g*g,L);b=a+1
    if not r:
        R=at_u(Q,a);assert R!=[0],'zero resonant polynomial'
        if R[-1]>0:b=a;a-=1
    if a<1:return threshold(ck+[(f1,1),(delta,1)])
    return threshold(ck+[(f1,-1),(at_u(Q,a),-1),(at_u(Q,b),1)])


def ceil(a,b):return -((-a)//b)


def families(g,sig,m):
    den=2048*g*m;M=10*den
    a=-16384*g*g;b=1024*g*g*(19+16*sig)+384*g*m
    c=9*m*m-(888-384*sig)*g*m-(11264+8192*sig)*g*g
    period=M//gcd(M,gcd(a,b));out=defaultdict(list)
    for s in range(period):
        n=(a*s*s+b*s+c)%M
        for dr in (1,3,7,9):
            if (dr%5==2)!=(g==5):continue
            z=(den*dr+n)%M
            for L in range(z+ceil(-4096*g*g-z,M)*M,8192*g*g+1,M):out[L].append(s)
    for L,rs in sorted(out.items()):yield L,rs,period,[L-c,-b,-a],den


def possible_prime(n):
    if n<2:return False
    for q in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n==q:return True
        if n%q==0:return False
    d=n-1;r=0
    while d%2==0:d//=2;r+=1
    for a in (2,3,5,7,11,13,17):
        if a>=n:continue
        x=pow(a,d,n)
        if x in (1,n-1):continue
        for _ in range(1,r):
            x=x*x%n
            if x==n-1:break
        else:return False # witness of compositeness; pseudoprimes retained
    return True


def roots(a,b,c):
    if a==0:
        if b==0:assert c!=0,'zero polynomial';return [],False
        return ([(-c)//b] if c%b==0 and (-c)//b>=1 else []),False
    D=b*b-4*a*c
    if D<0:return [],False
    h=isqrt(D)
    if h*h!=D:return [],False
    return sorted({n//(2*a) for n in (-b+h,-b-h) if n%(2*a)==0 and n//(2*a)>=1}),True


def high():
    coeff=generate();total=defaultdict(int);mx=0
    for sig in (0,1):
        for g in (1,5):
            stats=defaultdict(int)
            for m in range(1,48*g):
                for L,rs,period,dn,den in families(g,sig,m):
                    Q=substitute(coeff[sig],dn,den,g,m)
                    S0=large_threshold(Q,sig,g,L)
                    stats['families']+=1;stats['maxS']=max(stats['maxS'],S0);stats['sumS']+=S0;stats['residues']+=len(rs)
                    for r in rs:
                        first=r+ceil(256-r,period)*period
                        for s in range(first,S0,period):
                            stats['trials']+=1;n=ev(dn,s);assert n%den==0;d=n//den
                            if not ceil(s*s,6)<=d<=s*(s-1)+1 or d<=2048 or d<=s+1:continue
                            if not possible_prime(d):continue
                            stats['shapes']+=1
                            R,sq=roots(ev(Q[2],s),ev(Q[1],s),ev(Q[0],s));stats['squares']+=sq;stats['roots']+=len(R)
                            assert not R, ('positive integer U root',sig,g,m,L,s,d,R)
            print('high',sig,g,dict(stats),flush=True)
            mx=max(mx,stats['maxS'])
            for k,v in stats.items():
                if k!='maxS':total[k]+=v
    total['maxS']=mx;print('high total',dict(total),flush=True)


def divex(a,b):q,r=divmod(a,b);assert r==0;return q


def sieve(n):
    a=bytearray(b'\x01')*(n+1);a[:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if a[i]:a[i*i::i]=b'\0'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if a[i]]


def low():
    # d<=2048 and s<=21 use the pinned earlier all-p certificates.
    ps=sieve(255**2);stats=defaultdict(int)
    for s in range(22,256):
        lo=max(2049,ceil(s*s,6),s+2);hi=s*(s-1)+2
        for d in ps[bisect_left(ps,lo):bisect_left(ps,hi)]:
            stats['shapes']+=1;j=d-s;g=5 if d%5==2 else 1
            A=2*d*d-2*d+1;L=4*d-3;T=A-L;R=(3*d-1)*(2*s-1);W=T*R
            X=A-j*L;Y=A+s*L;t=T*X*Y;base=j*s*L*L
            B2=-2*d*j-d+2*j;B1=-2*d*d+2*d*j+3*d+2*j-2;B0=4*s-2
            C3=-j*s;C2=d*j+d-j*j-2*j;C1=-d+2*j+1
            q2=C3*R;q1=divex(B2*X*Y+C2*A*R+L*q2,A);q0=divex(B1*X*Y+C1*A*R+L*q1,A)
            pmin=d*d+2;step=divex(A,g)*d
            root=(-W*B2+isqrt(W*W*d*d*(8*d*j-4*j*j-4*j+1)))//(2*A)
            E=ceil(4*W,pmin)+ceil(W*L+abs(t),A*pmin-L)
            for sig in (0,1):
                c=base+A*(-3*s*s+(4+8*sig)*s-4*sig)
                for h in range(ceil(root-E-c,step),(root+1+E-c)//step+1):
                    stats['quotients']+=1;k=c+step*h;v=divex(t-L*k,A)
                    P2=A*k*k+B2*W*k+C3*W*W;P1=2*A*k*v+B1*W*k+W*T*q1;P0=A*v*v+B0*W*k+W*T*q0
                    if abs(P2)*pmin*pmin>abs(P1)*pmin+abs(P0):stats['large']+=1;continue
                    stats['linear' if P2==0 else 'discriminants']+=1
                    rr,sq=roots(P2,P1,P0);stats['squares']+=sq
                    rr=[p for p in rr if p>=pmin];stats['large_integer_roots']+=len(rr)
                    assert not rr, ('large integer p root',d,s,sig,rr)
    print('low',dict(stats),flush=True)


if __name__=='__main__':
    if '--low' not in sys.argv:high()
    if '--high' not in sys.argv:low()

"""Division-free finite self-fringe second moment in an arbitrary Z/mZ.

Binary forms and slack weights replace all ring divisions, including S inverse.
Polynomial multiplication uses carry-free Kronecker packing.  The prototype
uses Python big ints; the paper's soft-O bound uses fast integer arithmetic.
"""
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import gcd
import random

def padd(A,B,m):
    assert len(A)==len(B)
    return [(a+b)%m for a,b in zip(A,B)]

def pscale(A,s,m):
    return [a*s%m for a in A]

def pmul(A,B,m):
    """Fixed-length homogeneous coefficient arrays, no trimming or inverses."""
    assert m>1 and A and B
    n=len(A)+len(B)-1
    # Each output coefficient before reduction is < min(lenA,lenB)*m^2.
    bits=2*m.bit_length()+min(len(A),len(B)).bit_length()
    w=(bits+7)//8
    aa=int.from_bytes(b''.join((a%m).to_bytes(w,'little') for a in A),'little')
    bb=int.from_bytes(b''.join((b%m).to_bytes(w,'little') for b in B),'little')
    raw=(aa*bb).to_bytes(n*w,'little')
    return [int.from_bytes(raw[i*w:(i+1)*w],'little')%m for i in range(n)]

def ppow(A,n,m):
    assert n>=0
    out=[1]; a=A
    while n:
        if n&1: out=pmul(out,a,m)
        n>>=1
        if n: a=pmul(a,a,m)
    return out

def homogeneous_geometric(A,B,n,m):
    """A^n, B^n, sum_{i=0}^{n-1} A^i B^(n-1-i), same input degree."""
    assert n>=1 and len(A)==len(B)
    if n==1: return A,B,[1]
    a,b,h=homogeneous_geometric(A,B,n//2,m)
    aa,bb=pmul(a,a,m),pmul(b,b,m)
    hh=pmul(padd(a,b,m),h,m)
    if n&1:
        hh=padd(aa,pmul(B,hh,m),m)
        aa,bb=pmul(aa,A,m),pmul(bb,B,m)
    return aa,bb,hh

def linear_substitute(P,J,m):
    """P(X,Y) -> P(aX+bY,cX+dY), fixed degree len(P)-1."""
    a,b,c,d=J
    A=(a,b); B=(c,d)
    @lru_cache(None)
    def ap(n):
        if n==0: return [1]
        if n==1: return list(A)
        q=ap(n//2); q=pmul(q,q,m)
        return pmul(q,A,m) if n&1 else q
    @lru_cache(None)
    def bp(n):
        if n==0: return [1]
        if n==1: return list(B)
        q=bp(n//2); q=pmul(q,q,m)
        return pmul(q,B,m) if n&1 else q
    def rec(lo,hi):
        n=hi-lo
        if n==1: return [P[lo]%m]
        k=n//2
        left=rec(lo,lo+k)
        right=rec(lo+k,hi)
        return padd(pmul(ap(n-k),left,m),pmul(bp(k),right,m),m)
    return rec(0,len(P))

def mm2(A,B,m):
    a,b,c,d=A; e,f,g,h=B
    return ((a*e+b*g)%m,(a*f+b*h)%m,(c*e+d*g)%m,(c*f+d*h)%m)

def mp2(A,n,m):
    out=(1,0,0,1)
    while n:
        if n&1: out=mm2(out,A,m)
        n>>=1
        if n: A=mm2(A,A,m)
    return out

def weighted_transformed_geometric(P,L,w,n,m):
    """L^n, w^n, sum w^(n-1-r) P o L^r as a fixed-degree form."""
    if n==0: return (1,0,0,1),1,[0]*len(P)
    if n==1: return L,w%m,P[:]
    J,W,Q=weighted_transformed_geometric(P,L,w,n//2,m)
    JJ=mm2(J,J,m); WW=W*W%m
    QQ=padd(pscale(Q,W,m),linear_substitute(Q,J,m),m)
    if n&1:
        QQ=padd(pscale(QQ,w,m),linear_substitute(P,JJ,m),m)
        JJ=mm2(JJ,L,m); WW=WW*w%m
    return JJ,WW,QQ

def transformed_geometric(P,L,n,m):
    J,_,Q=weighted_transformed_geometric(P,L,1,n,m)
    return J,Q

def heval(P,x,y,m):
    out=P[0]%m; yp=1
    for p in P[1:]:
        yp=yp*y%m
        out=(out*x+p*yp)%m
    return out

def matmul(A,B,m):
    n=len(A)
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(n))%m
                       for j in range(n)) for i in range(n))

def matvec(A,v,m):
    return tuple(sum(a*b for a,b in zip(row,v))%m for row in A)

def matpow(A,n,m):
    d=len(A); out=tuple(tuple(int(i==j) for j in range(d)) for i in range(d))
    while n:
        if n&1: out=matmul(out,A,m)
        n>>=1
        if n: A=matmul(A,A,m)
    return out

def geom_power(w,n,m):
    if n==0: return 1,0
    p,s=geom_power(w,n//2,m)
    s=(s+p*s)%m
    p=p*p%m
    if n&1: s,p=(s+p)%m,p*w%m
    return p,s

def weighted_triangle(U,V,W,k,P,m):
    """Sum U^i V^j W^(P-(k+1)i-kj) with nonnegative slack."""
    if P<0: return 0
    L,H=P//(k+1),P//k
    VW=V*W%m
    M=((U,0,0),(U,VW,0),(U,VW,pow(W,k+1,m)))
    z=matvec(matpow(M,L,m),(1,1,1),m)[2]
    out=pow(W,P-(k+1)*L,m)*z
    D=H-L
    if D:
        t0=P-k*H; e0=(k+1)*(L+1)-P
        C=((U,0),(U,VW))
        u,f=matvec(matpow(C,t0,m),(1,1),m)
        J=matpow(C,k,m); V1=pow(V,k+1,m)
        M=((J[0][0],J[0][1],0),(J[1][0],J[1][1],0),(0,1,V1))
        z=matvec(matpow(M,D,m),(u,f,0),m)[2]
        out+=pow(V,e0,m)*z
    return out%m

def triangle(U,V,k,P,m):
    return weighted_triangle(U,V,1,k,P,m)

def choose_split(M):
    lo,hi=0,max(M,2)
    while hi-lo>1:
        md=(lo+hi)//2
        if md**3>=M*M: hi=md
        else: lo=md
    return max(2,hi)

def weighted_path(A,B,n,m):
    S=(A+B)%m; a=[1,S]
    for _ in range(2,n+1): a.append((B*a[-1]+A*B*a[-2])%m)
    return a[:n+1]

def path_values(p,q,n,m):
    return weighted_path(p,q,n,m)

def weighted_low_pairs(A,B,N,K,m):
    S=(A+B)%m; W=S*S%m; M=N+1
    mx=min(K-1,M)
    a=weighted_path(A,B,2*mx+2,m)
    out=0
    for k in range(1,mx+1):
        U,V=a[2*k+2],a[2*k]
        for e,f in product((0,1),repeat=2):
            i0=int(k==1 and e==0); j0=1-f
            h=(k+1)*(2*i0+e)+k*(2*j0+f)
            if h>M: continue
            P,eps=divmod(M-h,2)
            c=pow(B*a[k],e,m)*pow(B*a[k-1],f,m)
            c=c*pow(U,i0,m)*pow(V,j0,m)*pow(S,eps,m)%m
            out=(out+c*weighted_triangle(U,V,W,k,P,m))%m
    return out

def weighted_block(A,B,a,d,xlo,xhi,e,m):
    S=(A+B)%m; W=S*S%m
    f=(d-e)%2; r=(d-e-f)//2
    i0=(xlo+((e-xlo)%2)-e)//2
    i1=(xhi-((xhi-e)%2)-e)//2
    if i0>i1: return [],0
    assert 0<=i0<=i1<=r and 0<=xlo<=xhi<d
    U=[a[4],2*a[5]%m,a[6]]
    V=[a[2],2*a[3]%m,a[4]]
    _,_,H=homogeneous_geometric(U,pscale(V,W,m),i1-i0+1,m)
    P=pmul(pmul(ppow(U,i0,m),ppow(V,r-i1,m),m),H,m)
    if e: P=pmul(P,[S,a[2]],m)
    if f: P=pmul(P,[1,S],m)
    assert len(P)==d+1
    return pscale(P,pow(B,e+f,m),m),2*i1+e

def block_form(p,q,a,d,xlo,xhi,e,m):
    return weighted_block(p,q,a,d,xlo,xhi,e,m)[0]

def weighted_high_pairs(A,B,N,K,m):
    M=N+1; S=(A+B)%m
    a=weighted_path(A,B,6,m)
    L=(0,A*B%m,1,B%m)
    J=mp2(L,K-1,m)
    x,y=J[0],J[2]
    total=0
    for d in range(1,M//K+1):
        h,s=divmod(M,d)
        w=pow(S,d,m)
        for xlo,xhi,H in ((0,s,h),(s+1,d-1,h-1)):
            if xlo>xhi or H<K: continue
            for e in (0,1):
                P,xmax=weighted_block(A,B,a,d,xlo,xhi,e,m)
                if not P: continue
                _,_,Q=weighted_transformed_geometric(P,L,w,H-K+1,m)
                slack=M-H*d-xmax
                assert slack>=0
                total=(total+pow(S,slack,m)*heval(Q,x,y,m))%m
    return total

def scalar_homogeneous_geom(U,V,n,m):
    """U^n,V^n,sum U^i V^(n-1-i), including n=0."""
    if n==0: return 1,1,0
    if n==1: return U%m,V%m,1
    u,v,h=scalar_homogeneous_geom(U,V,n//2,m)
    uu,vv=u*u%m,v*v%m
    hh=(u+v)*h%m
    if n&1:
        hh=(uu+V*hh)%m
        uu,vv=uu*U%m,vv*V%m
    return uu,vv,hh

def numerator_mod(N,A,B,m,K=None):
    """Integer-weighted numerator in any Z/mZ, without any ring division."""
    assert N>=0 and m>1
    A%=m; B%=m; S=(A+B)%m; M=N+1
    K=choose_split(M) if K is None else K
    assert K>=2
    W=S*S%m; T=(W-A*A)%m
    E=N//2+1; O=(N+1)//2
    mean=B*pow(S,M-(2*E-1),m)*scalar_homogeneous_geom(T,W,E,m)[2]
    if O:
        mean+=T*pow(S,M-2*O,m)*scalar_homogeneous_geom(T,W,O,m)[2]
    return (mean+2*(weighted_low_pairs(A,B,N,K,m)+weighted_high_pairs(A,B,N,K,m)))%m

def moment_mod(N,p,m,K=None):
    return numerator_mod(N,p,1-p,m,K)

def scaled_mod_moment(N,A,B,m,K=None):
    return numerator_mod(N,A,B,m,K)

def exact(N,A,B,K=None):
    assert N>=0 and A>0 and B>0
    M=N+1; S=A+B; den=S**M
    m=1 << (M*M*den).bit_length()
    X=numerator_mod(N,A,B,m,K)
    return Fraction(X,den)

def weighted_reference(N,A,B,m):
    M=N+1; S=(A+B)%m
    a=weighted_path(A%m,B%m,2*M+2,m)
    T=(S*S-A*A)%m
    out=0
    for s in range(M):
        single=B*pow(T,s//2,m) if s%2==0 else pow(T,(s+1)//2,m)
        out+=single*pow(S,M-s-1,m)
        for n in range(s):
            d=s-n;k,x=divmod(s+1,d);y=d-x
            z=pow(a[2*k+2],x//2,m)*pow(B*a[k],x%2,m)
            z=z*pow(a[2*k],y//2,m)*pow(B*a[k-1],y%2,m)
            out+=2*z*pow(S,M-s-1,m)
    return out%m

def pair_reference(N,p,m):
    """Independent literal pair sum modulo m."""
    q=(1-p)%m; M=N+1
    a=path_values(p,q,2*M+2,m)
    t=(1-p*p)%m
    out=0
    for s in range(M):
        out+=q*pow(t,s//2,m) if s%2==0 else pow(t,(s+1)//2,m)
        for n in range(s):
            d=s-n;k,x=divmod(s+1,d);y=d-x
            z=pow(a[2*k+2],x//2,m)*pow(q*a[k],x%2,m)
            z=z*pow(a[2*k],y//2,m)*pow(q*a[k-1],y%2,m)
            out+=2*z
    return out%m

def brute(N,A,B):
    M=N+1; out=0
    for mask in range(1<<M):
        xs=[i for i in range(M) if mask>>i&1]
        sums={x+y for x in xs for y in xs if x+y<M}
        out+=(M-len(sums))**2*A**len(xs)*B**(M-len(xs))
    return out

def regression():
    rng=random.Random(93)
    conv=subst=geom=states=blocks=modular=exact_count=weighted=tri=0
    for m in (2,3,4,5,6,8,9,10,12,25,121,2**31+2):
        for _ in range(30):
            A=[rng.randrange(m) for _ in range(rng.randrange(1,16))]
            B=[rng.randrange(m) for _ in range(rng.randrange(1,16))]
            ref=[0]*(len(A)+len(B)-1)
            for i,a in enumerate(A):
                for j,b in enumerate(B): ref[i+j]=(ref[i+j]+a*b)%m
            assert pmul(A,B,m)==ref; conv+=1
            P=[rng.randrange(m) for _ in range(rng.randrange(1,15))]
            J=tuple(rng.randrange(m) for _ in range(4))
            Q=linear_substitute(P,J,m)
            h=rng.randrange(0,15); JH,R=transformed_geometric(P,J,h,m)
            for _ in range(5):
                x,y=rng.randrange(m),rng.randrange(m)
                xx=(J[0]*x+J[1]*y)%m; yy=(J[2]*x+J[3]*y)%m
                assert heval(Q,x,y,m)==heval(P,xx,yy,m);subst+=1
                s=0;xx,yy=x,y
                for _ in range(h):
                    s=(s+heval(P,xx,yy,m))%m
                    xx,yy=(J[0]*xx+J[1]*yy)%m,(J[2]*xx+J[3]*yy)%m
                assert heval(R,x,y,m)==s
                assert (xx,yy)==((JH[0]*x+JH[1]*y)%m,(JH[2]*x+JH[3]*y)%m)
                geom+=1
        # Weighted slack triangles, including nilpotent/nonunit slack bases.
        for _ in range(75):
            U,V,W=[rng.randrange(m) for _ in range(3)]
            k=rng.randrange(1,8); P=rng.randrange(0,25)
            ref=sum(pow(U,i,m)*pow(V,j,m)*pow(W,P-(k+1)*i-k*j,m)
                    for i in range(P//(k+1)+1)
                    for j in range((P-(k+1)*i)//k+1))%m
            assert weighted_triangle(U,V,W,k,P,m)==ref; tri+=1
            F=[rng.randrange(m) for _ in range(rng.randrange(1,10))]
            J=tuple(rng.randrange(m) for _ in range(4))
            w=rng.randrange(m); h=rng.randrange(0,12)
            _,W1,Q=weighted_transformed_geometric(F,J,w,h,m)
            x,y=rng.randrange(m),rng.randrange(m)
            xx,yy=x,y; ref=0
            for j in range(h):
                ref=(ref+pow(w,h-1-j,m)*heval(F,xx,yy,m))%m
                xx,yy=(J[0]*xx+J[1]*yy)%m,(J[2]*xx+J[3]*yy)%m
            assert W1==pow(w,h,m) and heval(Q,x,y,m)==ref;geom+=1
        for _ in range(15):
            A,B=rng.randrange(m),rng.randrange(m)
            S=(A+B)%m; a=weighted_path(A,B,40,m)
            L=(0,A*B%m,1,B)
            for k in range(1,12):
                J=mp2(L,k-1,m);x,y=J[0],J[2]
                assert (S*x+a[2]*y)%m==a[k] and (x+S*y)%m==a[k-1]
                assert heval([a[2],2*a[3]%m,a[4]],x,y,m)==a[2*k]
                assert heval([a[4],2*a[5]%m,a[6]],x,y,m)==a[2*k+2]
                states+=1
            for N in (0,1,2,3,7,12,19):
                ref=weighted_reference(N,A,B,m)
                for K in (2,choose_split(N+1),N+2):
                    assert numerator_mod(N,A,B,m,K)==ref; weighted+=1
                if N<=7: assert ref==brute(N,A,B)%m
        # Direct companion state identity, including singular matrices.
        for p in range(min(m,12)):
            q=(1-p)%m; a=path_values(p,q,80,m);L=(0,p*q%m,1,q)
            for k in range(1,30):
                J=mp2(L,k-1,m);x,y=J[0],J[2]
                assert (x+a[2]*y)%m==a[k] and (x+y)%m==a[k-1]
                assert heval([a[2],2*a[3]%m,a[4]],x,y,m)==a[2*k]
                assert heval([a[4],2*a[5]%m,a[6]],x,y,m)==a[2*k+2]
                states+=1
            # Explicit block values before summing in k.
            for d in range(1,9):
                for _ in range(3):
                    lo=rng.randrange(d);hi=rng.randrange(lo,d);k=rng.randrange(2,9)
                    J=mp2(L,k-1,m);x,y=J[0],J[2]
                    for e in (0,1):
                        P=block_form(p,q,a,d,lo,hi,e,m)
                        total=0
                        for z in range(lo,hi+1):
                            if z%2!=e: continue
                            w=d-z
                            total+=pow(a[2*k+2],z//2,m)*pow(q*a[k],z%2,m)*pow(a[2*k],w//2,m)*pow(q*a[k-1],w%2,m)
                        assert (heval(P,x,y,m) if P else 0)==total%m
                        blocks+=1
        for p in range(min(m,7)):
            for N in (0,1,2,3,4,7,10,16,24):
                ref=pair_reference(N,p,m)
                for K in (2,3,choose_split(N+1),N+2):
                    assert moment_mod(N,p,m,K)==ref
                    modular+=1
    for A,B in ((1,1),(1,2),(2,3),(4,1),(4,9),(3,7),(9,9)):
        S=A+B
        for N in range(9):
            ref=Fraction(brute(N,A,B),S**(N+1))
            for K in (2,choose_split(N+1),N+2):
                assert exact(N,A,B,K)==ref
                exact_count+=1
    # Modulus may share all recurrence constants, including S.
    for A,B,m in ((1,2,2),(1,1,2),(2,1,9),(3,2,10),(2,3,12),(0,0,8),(1,3,4),(2,2,8)):
        for N in range(8):
            assert scaled_mod_moment(N,A,B,m,2)==brute(N,A,B)%m
            exact_count+=1
    print(f"PASS: {conv} convolutions, {subst} substitutions, {geom} transformed sums, "
          f"{states} companion states, {blocks} blocks, {modular} modular moments, "
          f"{weighted} arbitrary-weight moments, {tri} slack triangles, "
          f"{exact_count} weighted subset checks")

if __name__=="__main__":
    regression()

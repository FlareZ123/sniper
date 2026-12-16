"""Exact companion checks for the arbitrary-deletion jet-rank theorem.
Source equations (2.18),(2.20),(2.22),(2.30),(4.33), (5.9)-(5.10).
All arithmetic Fraction; no guessed degree bounds or approximate roots.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import prod

Q = F(1,2)

def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    return z

def mul(a,b):
    z=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def scale(a,b): return [x*b for x in a]
def value(p,x): return sum(c*x**i for i,c in enumerate(p))
def pad(p,n): return (p+[F(0)]*n)[:n]
def trim(p):
    while len(p)>1 and not p[-1]: p.pop()
    return p

def det(M):
    A=[list(r) for r in M]; n=len(A); ans=F(1)
    for i in range(n):
        j=next((j for j in range(i,n) if A[j][i]),None)
        if j is None: return F(0)
        if j!=i: A[i],A[j]=A[j],A[i]; ans=-ans
        v=A[i][i]; ans*=v
        for j in range(i+1,n):
            c=A[j][i]/v
            if c:
                for k in range(i+1,n): A[j][k]-=c*A[i][k]
            A[j][i]=0
    return ans

def solve(M,B):
    n=len(M); A=[list(r)+list(s) for r,s in zip(M,B)]
    for i in range(n):
        j=next(j for j in range(i,n) if A[j][i]); A[i],A[j]=A[j],A[i]
        v=A[i][i]; A[i]=[x/v for x in A[i]]
        for j in range(n):
            if j!=i:
                v=A[j][i]
                A[j]=[x-v*y for x,y in zip(A[j],A[i])]
    return [r[n:] for r in A]

def poch(t,k): return prod((1-t*Q**i for i in range(k)),start=F(1))
def eta(d,x): return (Q**(-x)-1)*(1-d*Q**x)

def virtual(v,x,params):
    a,b,c,d=params
    a,b=d*Q/a,d*Q/b
    h=a*b*c/d/Q
    return sum((poch(Q**-v,k)*poch(h*Q**v,k)*poch(Q**-x,k)*poch(d*Q**x,k)*Q**k /
                (poch(a,k)*poch(b,k)*poch(c,k)*poch(Q,k)) for k in range(v+1)),start=F(0))

@lru_cache(None)
def xi_raw(x,D,params):
    m=len(D); d=params[3]
    mat=[[virtual(v,x+j,params) for v in D] for j in range(m)]
    phi=prod(((eta(d,x+j)-eta(d,x+i))/eta(d,j-i)
              for i in range(m) for j in range(i+1,m)),start=F(1))
    return det(mat)/phi

@lru_cache(None)
def xi(x,D,params): return xi_raw(x,D,params)/xi_raw(0,D,params)

def potentials(x,params):
    a,b,c,d=params; w=Q**x; h=a*b*c/d/Q
    B=-(1-a*w)*(1-b*w)*(1-c*w)*(1-d*w)/((1-d*w*w)*(1-d*Q*w*w))
    C=-h*(1-d*w/a)*(1-d*w/b)*(1-d*w/c)*(1-w)/((1-d*w*w/Q)*(1-d*w*w))
    return B,C

@lru_cache(None)
def H(x,D,params):
    a,b,c,d=params; m=len(D); shift=tuple(Q*v for v in params)
    B,C=potentials(x,(a,b,c*Q**m,d*Q**m))
    p=B*xi(x,D,params)/xi(x+1,D,params)
    r=C*xi(x+1,D,params)/xi(x,D,params)
    diag=p*xi(x+1,D,shift)/xi(x,D,shift)
    if r: diag+=r*xi(x-1,D,shift)/xi(x,D,shift)
    return -p,diag,-r

def Xvalues(D,params,j,N):
    m=len(D); d=params[3]; d0=d*Q**m; d1=d*Q**(m-1)
    x=[F(0)]
    for i in range(1,N+1):
        x.append(x[-1]+(eta(d0,i)-eta(d0,i-1))*xi(i,D,params)*eta(d1,i)**(j-1))
    return x

def polys(D,params,N):
    f=[[F(1)]]; Hs=[H(i,D,params) for i in range(N)]
    for j in range(N):
        a,b,c=Hs[j]; p=mul([-b,F(1)],f[-1])
        if j: p=add(p,scale(f[-2],-Hs[j-1][0]*c))
        f.append(p)
    return f,Hs

def gap(L,h):
    G=[[F(1)]]; D=[F(1)]
    t=[1+h,F(1)]
    for k in range(1,L+1):
        s=Q**k+Q**(-k)-2
        P=scale(add([(s+4)*h],scale(mul(t,t),-1)),s)
        S=scale(t,s)
        # (w-z)^2-S(z)(w-z)+P(z)
        factor=[add(add([F(0),F(0),F(1)],mul(S,[F(0),F(1)])),P),
                add([F(0),F(-2)],scale(S,-1)),[F(1)]]
        R=[[F(0)] for _ in range(len(G)+2)]
        for i,g in enumerate(G):
            for j,f in enumerate(factor): R[i+j]=add(R[i+j],mul(g,f))
        G=R; D=mul(D,P)
    return G,D

def transfer(G,f,Hs,X):
    # t^j in monic f_i, and its Lambda_z moment.
    res=[F(0)]; a=[F(1)]
    for j,g in enumerate(G):
        moment=[F(0)]
        for i,c in enumerate(a): moment=add(moment,scale(f[i],c*X[i]))
        res=add(res,mul(g,moment))
        if j+1<len(G):
            b=[F(0)]*(len(a)+1)
            for i,c in enumerate(a):
                b[i+1]+=c
                b[i]+=c*Hs[i][1]
                if i: b[i-1]+=c*Hs[i-1][0]*Hs[i][2]
            a=b
    return trim(res)

def jets(P,D,h,K,n):
    # Multiply P(E(y)), D(E(y)) by y^K, E(y)=(1-(1+h)y+h y^2)/y.
    E=[F(1),-1-h,h]
    def lift(P):
        v=[F(0)]*n; powE=[F(1)]
        for i,c in enumerate(P):
            if c and K-i<n:
                v=add(v,[F(0)]*(K-i)+scale(powE,c))[:n]
            powE=mul(powE,E)[:n]
        return pad(v,n)
    p,d=lift(P),lift(D); assert d[0]
    z=[]
    for i in range(n): z.append((p[i]-sum(d[k]*z[i-k] for k in range(1,i+1)))/d[0])
    return z

def check(D,J,eps,finite=True):
    m=len(D); ell=sum(D)-m*(m-1)//2; L=ell+J; N=2*L; K=2*L
    a=Q**(-N); b=eps*eps/a; c=d=eps; params=(a,b,c,d); h=a*b*c/d/Q
    assert 0<a*b<d*Q**(max(D,default=0)+1)<d<1 and Q*d<c<1
    assert h<Q**(2*L-1)
    f,Hs=polys(D,params,K); G,den=gap(L,h)
    X=[Xvalues(D,params,j,N) for j in range(1,J+1)]
    P=[transfer(G,f,Hs,x) for x in X]
    js=[jets(p,den,h,K,J) for p in P]
    mat=list(map(list,zip(*js)))
    assert det(mat) and det([r[:-1] for r in mat[:-1]])
    # Choose the jet target e_i; add the maximal-drop vector to ensure exact degree L.
    U=solve(mat,[[F(i==j) for j in range(J)] for i in range(J)])
    assert U[-1][-1]
    for k in range(J):
        u=[r[k] for r in U]
        if not u[-1]: u=[x+r[-1] for x,r in zip(u,U)]
        assert u[-1]
        comb=[F(0)]
        for z,p in zip(u,P): comb=add(comb,scale(p,z))
        assert len(trim(comb))==K-k+1
    if finite:
        E=[eta(h,n) for n in range(N+1)]; norm=F(1); S=[]
        for j in range(N+1):
            S.append([value(f[j],z)/norm for z in E])
            if j<N: norm*=Hs[j][0]
        for x,p in zip(X,P):
            R=solve(S,[[x[j]*s for s in r] for j,r in enumerate(S)])
            for n in range(N+1):
                assert value(p,E[n])==value(den,E[n])*R[n][n]
                for j in range(N+1):
                    if abs(j-n)>L: assert R[j][n]==0
    print('D',D,'J',J,'L',L,'epsilon',eps,'degrees',list(range(L+ell+1,2*L+1)),'PASS',flush=True)
    xi_raw.cache_clear();xi.cache_clear();H.cache_clear()

if __name__=='__main__':
    for D,J in [((),3),((1,),3),((2,),2),((1,2),3),((1,3),2),((2,4),2),((1,2,3),2)]:
        check(D,J,Q**max(max(D,default=0)+3,sum(D)+J+2))

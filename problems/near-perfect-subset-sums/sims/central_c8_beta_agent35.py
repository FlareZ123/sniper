#!/usr/bin/env python3
"""Exact bounded-imbalance C8 classification, for unbounded base counts.
Python 3 standard library only. No sampling or floating-point arithmetic enters the proof.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache, reduce
from itertools import product
from math import comb, factorial, gcd, isqrt
import argparse
import random

def add(a,b,sa=1,sb=1):
    return [sa*(a[i] if i<len(a) else 0)+sb*(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def cmul(a,b):
    return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])

@lru_cache(None)
def residual(D,E,eps):
    M=max(D-1,E); diff=1-D+E
    p=[0]*(2*abs(diff)+1)
    for j in range(abs(diff)+1):
        p[2*j]=comb(abs(diff),j)*(-1 if diff>0 and j%2 else 1)
    p=mul(p,[comb(2*D,j) for j in range(2*D+1)])
    q=[(0,0)]*(len(p)+2*E+1)
    for i,x in enumerate(p):
        for j in range(2*E+2):
            v=x*comb(2*E+1,j)*(eps if j%2 else 1)*(-1 if j//2%2 else 1)
            u=list(q[i+j]); u[j%2]+=v; q[i+j]=tuple(u)
    assert len(q)==4*M+4
    return M,q

@lru_cache(None)
def T(n):
    if n==0: return [1]
    if n==1: return [0,1]
    return add([0]+[2*x for x in T(n-1)],T(n-2),1,-1)

@lru_cache(None)
def U(n):
    if n==0: return [1]
    if n==1: return [0,2]
    return add([0]+[2*x for x in U(n-1)],U(n-2),1,-1)

@lru_cache(None)
def basis(S,odd,j):
    k=2*j-S
    if odd:
        if k==0: return [0]
        p=[x*(1 if k>0 else -1) for x in U(abs(k)-1)]
        par=(S-1)%2
    else:
        p=T(abs(k)); par=S%2
    assert all(x==0 for i,x in enumerate(p) if i%2!=par)
    return p[par::2] or [0]

def coeffs(D,E,F,H,eps,eta):
    """Four rational-coordinate polynomials of v=cos(x)^2."""
    M,p=residual(D,E,eps); N,q=residual(F,H,eta); S=M+N; odd=(1-M)%2
    t=[[0]*4 for _ in range(S+1)]
    for i,a in enumerate(p):
        if a==(0,0): continue
        for k in range((3-i)%4,len(q),4):
            b=q[k]
            if b==(0,0): continue
            j=(i+k-3)//4
            for l,x in enumerate(cmul(a,b)):
                z=(k+2*l)%8; t[j][z%4]+=x*(-1 if z>=4 else 1)
    out=[[0] for _ in range(4)]
    for j,row in enumerate(t):
        b=basis(S,odd,j)
        for i,x in enumerate(row):
            if x: out[i]=add(out[i],b,1,x)
    return out

def unique(rows):
    out=[]; seen=set()
    for f in rows:
        while len(f)>1 and f[-1]==0: f=f[:-1]
        if not any(f): continue
        g=reduce(gcd,f); a=tuple(x//g for x in f)
        if a[-1]<0: a=tuple(-x for x in a)
        if a not in seen: out.append(list(a)); seen.add(a)
    return out

def bernstein(f,n):
    # Coefficients of (1+t)^n f(t/(1+t)).
    return [sum(f[i]*comb(n-i,j-i) for i in range(min(j+1,len(f))))
            for j in range(n+1)]

def sign(f):
    return (1 if min(f)>=0 and any(f) else -1 if max(f)<=0 and any(f) else 0)

def sign_cert(out):
    n=max(len(f) for f in out)-1; b=[bernstein(f,n) for f in out]
    if any(sign(f) for f in b): return True
    for i in range(len(b)):
        for j in range(i):
            for k,l in [(1,1),(1,-1),(1,2),(1,-2),(2,1),(2,-1),
                        (1,3),(1,-3),(3,1),(3,-1),(2,3),(2,-3),(3,2),(3,-2)]:
                if sign(add(b[i],b[j],k,l)): return True
    return False

def v2(x): return (abs(x)&-abs(x)).bit_length()-1

def normrows(out):
    n=max(len(f) for f in out)-1; rows=[]
    for f in out:
        ds=[(j,c*(1<<(n-j))*factorial(n-j)) for j,c in enumerate(f) if c]
        if not ds: continue
        w=min(v2(c) for _,c in ds)
        rows.append([(j,c>>w) for j,c in ds])
    return n,rows

def lift_cert(out,K=16,cap=10000):
    """True exclusion only when *all* residue classes have been exhausted."""
    if not out: return None
    n,rows=normrows(out)
    if not rows: return None
    base=max(0,n.bit_length()-1)
    roots=[(1,z) for z in range(1<<(base+1))]
    for k in range(1,K+1):
        mod=1<<k; zm=1<<(k+base); ans=[]
        rr=[[(j,c%mod) for j,c in row if c%mod] for row in rows]
        ac={}; bc={}
        for x,z in roots:
            if x not in ac:
                a=[1]
                for j in range(n): a.append(a[-1]*(x+2*j)%mod)
                ac[x]=a
            if z not in bc:
                bc[z]=[1 if n-j==0 else comb(z+n-1,n-j)%mod
                       if z+n-1>=n-j else 0 for j in range(n+1)]
            a,b=ac[x],bc[z]
            if all(sum(c*a[j]*b[j] for j,c in row)%mod==0 for row in rr):
                ans.append((x,z))
        if not ans: return k
        if len(ans)>cap: return None
        roots=[(x+i*mod,z+j*zm) for x,z in ans for i in [0,1] for j in [0,1]]
    return None

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def trim(a):
    while a and not a[-1]: a.pop()
    return a
def rem(a,b,p):
    a=a[:]; n=len(b)-1; inv=pow(b[-1],-1,p)
    while len(a)>n:
        d=len(a)-1-n; q=a[-1]*inv%p
        for i,v in enumerate(b): a[d+i]=(a[d+i]-q*v)%p
        trim(a)
    return a

def res(a,b,p):
    v=1
    while len(b)>1:
        m,n=len(a)-1,len(b)-1
        r=rem(a,b,p)
        if not r: return 0
        v=v*pow(b[-1],m-(len(r)-1),p)%p
        if m*n%2: v=-v%p
        a,b=b,r
    return v*pow(b[0],len(a)-1,p)%p if b else 0

def polylinear(a,c,p):
    b=[0]*(len(a)+1)
    for i,v in enumerate(a): b[i]=(b[i]+c*v)%p; b[i+1]=(b[i+1]+v)%p
    return b

def interp(v,p):
    q=[0]*len(v); basis=[1]; a=v[:]; fact=1
    for k in range(len(v)):
        c=a[0]*pow(fact,-1,p)%p
        for i,b in enumerate(basis): q[i]=(q[i]+c*b)%p
        a=[(a[i+1]-a[i])%p for i in range(len(a)-1)]
        basis=polylinear(basis,-k,p); fact=fact*(k+1)%p
    return trim(q)

def divide_linear(a,c,p):
    # Exact division by X+c in F_p[X].
    b=[0]*(len(a)-1); b[-1]=a[-1]
    for i in range(len(b)-2,-1,-1): b[i]=(a[i+1]-c*b[i+1])%p
    assert (a[0]-c*b[0])%p==0
    return trim(b)

def evalp(a,x,p):
    r=0
    for c in reversed(a): r=(r*x+c)%p
    return r

def certpair(f,g,p):
    n=max(len(f),len(g))-1
    assert p>n*n and f[0]%p and g[0]%p
    bases=[None]*(n+1); bases[n]=[1]
    for j in range(n-1,-1,-1): bases[j]=polylinear(bases[j+1],2*j,p)
    f=f+[0]*(n+1-len(f)); g=g+[0]*(n+1-len(g)); vals=[]
    for x in range(n*n+1):
        P=[0]*(n+1); Q=[0]*(n+1); u=1
        for j,b in enumerate(bases):
            cf=f[j]*u%p; cg=g[j]*u%p
            for i,v in enumerate(b):
                P[i]=(P[i]+cf*v)%p; Q[i]=(Q[i]+cg*v)%p
            u=u*(x+2*j)%p
        vals.append(res(P,Q,p))
    R=interp(vals,p)
    if not R: return False,None
    for a in range(n):
        for _ in range(n-a): R=divide_linear(R,2*a,p)
    roots=[x for x in range(p) if evalp(R,x,p)==0]
    return not roots,len(roots)

RESULTANT_PRIMES = {
    (1, 1, 11, 2, 1, -1): 47,
    (1, 4, 15, 12, -1, -1): 67,
    (1, 6, 15, 13, 1, -1): 83,
    (2, 6, 13, 18, -1, -1): 139,
    (2, 6, 19, 13, -1, -1): 151,
    (3, 7, 13, 7, 1, -1): 83,
    (3, 11, 19, 16, 1, -1): 241,
    (4, 2, 8, 18, -1, 1): 101,
    (4, 14, 8, 9, 1, 1): 127,
    (5, 8, 19, 7, 1, -1): 173,
    (6, 8, 10, 12, 1, 1): 83,
    (7, 3, 7, 4, -1, -1): 29,
    (7, 6, 10, 13, 1, -1): 107,
    (8, 16, 15, 12, -1, 1): 223,
    (10, 12, 14, 16, 1, 1): 181,
    (11, 6, 15, 18, 1, -1): 263,
    (11, 15, 13, 7, 1, -1): 191,
    (11, 15, 13, 20, -1, -1): 311,
    (11, 16, 19, 16, 1, -1): 277,
    (12, 2, 16, 18, -1, 1): 199,
    (13, 3, 19, 16, -1, -1): 223,
    (13, 11, 19, 16, -1, -1): 197,
    (15, 17, 17, 6, 1, -1): 281,
}

def resultant_cert(t,out):
    if t not in RESULTANT_PRIMES or len(out)!=2: return False
    f,g=out; p=RESULTANT_PRIMES[t]; n=max(len(f),len(g))-1
    assert prime(p) and p>n*n and f[0]%p and g[0]%p
    return certpair(f,g,p)[0]

def moment_value(f,X,Y):
    ans=Fraction(0); u=Fraction(1)
    for j,c in enumerate(f):
        ans+=c*u; u*=Fraction(X+2*j,X+Y+2*j)
    return ans

def predicted(D,E,F,H,eps,eta,k,l):
    M=max(D-1,E); N=max(F-1,H); S=M+N
    A=2*k+1-M; B=2*l+1-N
    assert A>=0 and B>=0
    e=A%2; par=(S-e)%2; X=B+par+1; Y=A+e+1
    assert X%2==Y%2==1
    a=(X-1)//2; b=(Y-1)//2
    c=Fraction((-1)**(A//2)*2**(A+B)*factorial(2*a)*factorial(2*b),
               4**(a+b)*factorial(a)*factorial(b)*factorial(a+b))
    return tuple(c*moment_value(f,X,Y) for f in coeffs(D,E,F,H,eps,eta))

def direct(D,E,F,H,eps,eta,k,l):
    """Literal indexed product DP in Z[zeta], independent of residual formula."""
    e=(4*k+3+eps*(2*E+1))//2; o=(4*l+3+eta*(2*H+1))//2
    ns=[2*k+2+D,2*l+2+F,e,o,2*k+2-D,2*l+2-F,4*k+3-e,4*l+3-o]
    assert min(ns)>=0
    r=sum(ns)//2; v=[[0]*4 for _ in range(r+1)]; v[0][0]=1; j=0
    for t,n in enumerate(ns):
        for _ in range(n):
            j+=1
            for h in range(min(j,r),0,-1):
                for i,x in enumerate(v[h-1]):
                    q=(i+t)%8; v[h][q%4]+=x*(-1 if q>=4 else 1)
    return tuple(v[r])

def diagnostics():
    rng=random.Random(350812); n=0
    for _ in range(512):
        k,l=[rng.randrange(10) for _ in range(2)]
        D,F=rng.randrange(2*k+3),rng.randrange(2*l+3)
        E,H=rng.randrange(2*k+2),rng.randrange(2*l+2)
        eps,eta=rng.choice([1,-1]),rng.choice([1,-1])
        t=(D,E,F,H,eps,eta,k,l)
        assert predicted(*t)==direct(*t),t
        n+=1
    print('independent exact coefficient identities',n,flush=True)

def run(M):
    counts=Counter(); fails=[]; N=(M+1)**2
    for D in range(M+1):
        for E,F,H in product(range(M+1),repeat=3):
            if (D,E)>(F,H): continue
            for eps,eta in product([1,-1],repeat=2):
                t=(D,E,F,H,eps,eta); out=unique(coeffs(*t))
                if D<=1 and E==0 and F<=1 and H==0:
                    assert not out,t; counts['balanced']+=1; continue
                if out and sign_cert(out): counts['sign']+=1; continue
                k=lift_cert(out)
                if k: counts['mod'+str(k)]+=1; continue
                if out and resultant_cert(t,out):
                    counts['resultant']+=1; print('resultant',t,flush=True); continue
                fails.append(t)
        print('D',D,dict(counts),'unresolved',len(fails),flush=True)
    print('box',M,'counts',dict(counts),'fails',fails,flush=True)
    assert not fails
    assert sum(counts.values())==2*N*(N+1)
    if M>=1: assert counts['balanced']==12

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--box',type=int,default=20)
    ap.add_argument('--diagnostics-only',action='store_true')
    args=ap.parse_args(); diagnostics()
    for t,p in RESULTANT_PRIMES.items():
        assert resultant_cert(t,unique(coeffs(*t))),t
    print('modular resultant certificates',len(RESULTANT_PRIMES),flush=True)
    if not args.diagnostics_only: run(args.box)

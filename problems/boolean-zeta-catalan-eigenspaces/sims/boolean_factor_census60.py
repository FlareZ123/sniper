#!/usr/bin/env python3
"""Finite modular irreducibility certificates for Boolean symmetric powers.
Standard library only.  See companion proof for the characteristic and
exceptional factor formulas.  No probabilistic primality or factor tests.
"""
from math import comb, isqrt
import json, sys

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def parameters(m,s):
    D=m//2+1 if s==1 else (m+1)//2
    if m%2:
        q=(m+3)//6
        return D,[(0,q),(1,int(s==-1))]
    d=m//6+int(s==1)
    kappa=((-1)**(m//2)+s)//2
    a=(D-2*d-kappa)//2
    b=(D-2*d+kappa)//2
    assert a>=0 and b>=0 and a+b+2*d==D
    return D,[(1,a),(-1,b)]

def matrix(m,s,p):
    D,_=parameters(m,s)
    def H(i,j):
        return (comb(j,i) if i<=j else 0)+(comb(m-j,m-i) if i>=j else 0)
    return [[(H(i,j)+(s*H(i,m-j) if 2*j!=m else 0))%p
             for j in range(D)] for i in range(D)]

def trim(a):
    while a and a[-1]==0:a.pop()
    return a

def charpoly(A,p):
    """Similarity to upper Hessenberg, then leading-principal recurrence."""
    n=len(A)
    A=[row[:] for row in A]
    for k in range(n-2):
        j=next((i for i in range(k+1,n) if A[i][k]),None)
        if j is None:continue
        l=k+1
        if j!=l:
            A[j],A[l]=A[l],A[j]
            for i in range(n):A[i][j],A[i][l]=A[i][l],A[i][j]
        v=pow(A[l][k],-1,p)
        for i in range(l+1,n):
            c=A[i][k]*v%p
            if c:
                for j in range(k,n):A[i][j]=(A[i][j]-c*A[l][j])%p
                for j in range(n):A[j][l]=(A[j][l]+c*A[j][i])%p
    assert all(A[i][j]==0 for i in range(n) for j in range(i-1))
    P=[[1]]
    for j in range(n):
        z=[0]+P[j][:]
        for k,v in enumerate(P[j]):z[k]=(z[k]-A[j][j]*v)%p
        c=1
        for i in range(j-1,-1,-1):
            c=c*A[i+1][i]%p
            if not c:break
            u=c*A[i][j]%p
            if u:
                for k,v in enumerate(P[i]):z[k]=(z[k]-u*v)%p
        P.append(z)
    return P[-1]

def divrem(a,b,p):
    assert b and b[-1]
    a=a[:];q=[0]*max(0,len(a)-len(b)+1);v=pow(b[-1],-1,p)
    while a and len(a)>=len(b):
        i=len(a)-len(b);c=a[-1]*v%p;q[i]=c
        if c:
            for j,u in enumerate(b):a[i+j]=(a[i+j]-c*u)%p
        trim(a)
    return trim(q),a

def rem(a,b,p):return divrem(a,b,p)[1]

def gcd(a,b,p):
    while b:a,b=b,rem(a,b,p)
    if not a:return []
    v=pow(a[-1],-1,p)
    return [x*v%p for x in a]

def mulmod(a,b,f,p):
    if not a or not b:return []
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):z[i+j]+=x*y
    return rem(trim([v%p for v in z]),f,p)

def powmod(a,e,f,p):
    z=[1]
    while e:
        if e&1:z=mulmod(z,a,f,p)
        e//=2
        if e:a=mulmod(a,a,f,p)
    return z

def residual(m,s,p):
    D,ex=parameters(m,s)
    f=charpoly(matrix(m,s,p),p)
    assert len(f)==D+1 and f[-1]==1
    for a,e in ex:
        for _ in range(e):
            f,r=divrem(f,[(-a)%p,1],p)
            assert not r
    return f

def degrees(f,p):
    """Irreducible degrees via gcd(f, x^(p^i)-x), or None if nonsquarefree."""
    assert f and f[-1]==1
    if len(f)==1:return []
    diff=trim([i*f[i]%p for i in range(1,len(f))])
    if gcd(f,diff,p)!=[1]:return None
    D=len(f)-1; out=[]; h=rem([0,1],f,p);i=1
    while len(f)-1>=2*i:
        h=powmod(h,p,f,p)
        z=h[:]
        while len(z)<2:z.append(0)
        z[1]=(z[1]-1)%p
        g=gcd(f,trim(z),p)
        n=len(g)-1
        assert n%i==0
        if n:
            out.extend([i]*(n//i)); f,r=divrem(f,g,p);assert not r
            if len(f)==1:break
            h=rem(h,f,p)
        i+=1
    if len(f)>1:out.append(len(f)-1)
    assert sum(out)==D
    return out

def mask(ds):
    b=1
    for d in ds:b|=b<<d
    return b

def certify(m,s,primes):
    D,ex=parameters(m,s);d=D-sum(e for _,e in ex)
    assert d>=0
    if d<=1:return []
    target=1|(1<<d);b=(1<<(d+1))-1;w=[]
    for p in primes:
        ds=degrees(residual(m,s,p),p)
        if ds is None:continue
        bnew=b&mask(ds)
        if bnew!=b:
            w.append([p,ds]);b=bnew
        if b==target:return w
    return None

def census(N,pmax):
    primes=[p for p in range(2,pmax+1) if prime(p)]
    out=[];fail=[]
    for m in range(1,N+1):
        for s in [1,-1]:
            D,ex=parameters(m,s);d=D-sum(e for _,e in ex)
            if not d:continue
            w=certify(m,s,primes)
            if w is None:fail.append([m,s,d])
            else:out.append([m,s,d,w])
        if m%10==0:print('m',m,'certified',len(out),'failed',fail,file=sys.stderr,flush=True)
    return {'max_m':N,'prime_cap':pmax,'certificates':out,'uncertified':fail}

def verify(data):
    expected={(m,s) for m in range(1,data['max_m']+1) for s in [1,-1]
              if parameters(m,s)[0]>sum(e for _,e in parameters(m,s)[1])}
    seen=set()
    for m,s,d,w in data['certificates']:
        D,ex=parameters(m,s);assert d==D-sum(e for _,e in ex)>0
        assert (m,s) in expected and (m,s) not in seen;seen.add((m,s))
        b=(1<<(d+1))-1
        for p,ds in w:
            assert prime(p) and degrees(residual(m,s,p),p)==ds
            b&=mask(ds)
        assert b==1|(1<<d)
    for m,s,d in data['uncertified']:
        D,ex=parameters(m,s);assert d==D-sum(e for _,e in ex)>0
        assert (m,s) in expected and (m,s) not in seen;seen.add((m,s))
    assert seen==expected
    return len(data['certificates'])

if __name__=='__main__':
    if sys.argv[1]=='verify':
        with open(sys.argv[2]) as f:print('verified',verify(json.load(f)))
    else:
        data=census(int(sys.argv[1]),int(sys.argv[2]))
        print(json.dumps(data,separators=(',',':')))

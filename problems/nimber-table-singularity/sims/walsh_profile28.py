"""Exact binary Walsh rank profiles, pivot solves and first-block coranks.
Run with no dependencies for profile/pivot tests; --nim requires numpy and
the existing nim_first_block28.py for independent modular rank checks.
"""
from fractions import Fraction as F
from random import Random
from itertools import product
import sys

def bxor_rank(rows,d):
    p=[0]*d
    for a in rows:
        while a:
            j=a.bit_length()-1
            if p[j]:a^=p[j]
            else:p[j]=a;break
    return sum(bool(x) for x in p)

def matvec(rows,b):
    return sum(((row&b).bit_count()%2)<<j for j,row in enumerate(rows))

def drop_bit(b,j):
    return (b&((1<<j)-1))|((b>>(j+1))<<j)

def insert_bit(a,j,k=0):
    return (a&((1<<j)-1))|((a>>j)<<(j+1))|(k<<j)

def top_dual(rows):
    d=len(rows);a=[row|((i==d-1)<<d) for i,row in enumerate(rows)]
    for i in range(d):
        k=next(k for k in range(i,d) if a[k]>>i&1)
        a[i],a[k]=a[k],a[i]
        for k in range(d):
            if k!=i and a[k]>>i&1:a[k]^=a[i]
    return sum((row>>d&1)<<i for i,row in enumerate(a))

def pivot_perm(rows):
    if not rows:return []
    j=top_dual(rows).bit_length()-1
    sub=pivot_perm([drop_bit(row,j) for row in rows[:-1]])
    return [k+(k>=j) for k in sub]+[j]

def permute(a,pi):
    return sum(((a>>i)&1)<<j for i,j in enumerate(pi))

def profile_rank(s,t,pi):
    if not s or not t:return 0
    d=len(pi)
    if not d:return 1
    j=pi[-1];h=1<<(d-1);b=1<<j;u,r=divmod(t,2*b)
    o=u*b+min(r,b);z=u*b+max(0,r-b)
    sub=[k-(k>j) for k in pi[:-1]]
    if s<=h:return profile_rank(s,o,sub)
    return o+profile_rank(s-h,z,sub)

def wsign(a,y):return 1-2*((a&y).bit_count()%2)

def fwht(v):
    v=v[:];n=len(v);h=1
    while h<n:
        for j in range(0,n,2*h):
            for k in range(j,j+h):v[k],v[k+h]=v[k]+v[k+h],v[k]-v[k+h]
        h*=2
    return v

def solve(rows,s,t,values):
    """Solve W[P,Q] c=values exactly. Input/output dictionaries."""
    d=len(rows)
    if not s or not t:return {}
    if not d:return {0:values[0]}
    v=top_dual(rows);j=v.bit_length()-1;h=1<<(d-1);b=1<<j
    u,r=divmod(t,2*b);o=u*b+min(r,b);z=u*b+max(0,r-b)
    sub=[drop_bit(row,j) for row in rows[:-1]]
    c=solve(sub,min(s,h),o,{a:x for a,x in values.items() if a<h})
    result={insert_bit(a,j):x for a,x in c.items()}
    if s<=h or not z:return result
    w=[0]*h
    for a,x in c.items():w[matvec(sub,a)]=x*wsign(insert_bit(a,j),rows[-1])
    w=fwht(w);lowcol=sum(((row>>j)&1)<<i for i,row in enumerate(rows[:-1]))
    rhs={}
    for a,x in values.items():
        if a>=h:
            z0=(x-w[a-h])*wsign(a-h,lowcol)
            rhs[a-h]=z0//2 if isinstance(z0,int) and z0%2==0 else F(z0,2)
    e=solve(sub,s-h,z,rhs)
    for a,x in e.items():
        odd=insert_bit(a,j,1);even=odd^v
        zc=x*wsign(odd,rows[-1]);result[odd]=zc;result[even]-=zc
    return result

def null_basis(A,d):
    a=[[F(x) for x in row] for row in A];r=0;piv=[]
    for j in range(d):
        k=next((k for k in range(r,len(a)) if a[k][j]),None)
        if k is None:continue
        a[r],a[k]=a[k],a[r];p=a[r][j];a[r]=[v/p for v in a[r]]
        for k in range(len(a)):
            if k!=r and a[k][j]:
                p=a[k][j];a[k]=[x-p*y for x,y in zip(a[k],a[r])]
        piv.append(j);r+=1
        if r==len(a):break
    U=[]
    for j in range(d):
        if j in piv:continue
        v=[F(0)]*d;v[j]=F(1)
        for i,k in enumerate(piv):v[k]=-a[i][j]
        U.append(v)
    return U

def corank_lower(m,s):
    q=1<<m;assert 1<=s<=q//2
    if s==1:return 0
    t=(s+1)//2;d=m-2;N=1<<d
    rows=[sum(int(((i+1)|(j+1))==m-1)<<j for j in range(d)) for i in range(d)]
    pi=pivot_perm(rows);P=[a for a in range(t) if permute(a,pi)<t];R=len(P)
    X=lambda a:[1]+[(a>>j)&1 for j in range(d)]
    XP=[X(a) for a in P]
    weights=[2*(q+1)]+[1<<(j+3) for j in range(d)]
    coeff=[]
    for i in range(d+1):
        c=solve(rows,t,t,{a:2*x[i] for a,x in zip(P,XP)})
        assert all(F(z).denominator==1 for z in c.values())
        coeff.append([int(c[b]) for b in P])
    residual=[]
    for i,c in enumerate(coeff):
        v=[0]*N
        for b,z in zip(P,c):v[matvec(rows,b)]=z
        v=fwht(v)
        residual.append([2*X(a)[i]-v[a] for a in range(t)])
    V=list(set(zip(*residual)));U=null_basis(V,d+1);k=d+1-len(U)
    G=[[F(int(i==j),weights[i])-F(sum(x[i]*z for x,z in zip(XP,coeff[j])),2)
        for j in range(d+1)] for i in range(d+1)]
    GU=[[sum(u[i]*G[i][j]*v[j] for i in range(d+1) for j in range(d+1)) for v in U] for u in U]
    rG=len(U)-len(null_basis(GU,len(U)))
    return s-1-R-2*k-rG+(d+1)

def corank_first(m,s):
    q=1<<m;assert 1<=s<=q
    if s<=q//2:return corank_lower(m,s)
    r=q-s
    return 0 if r<2 else r-1-profile_rank(r,r,list(reversed(range(m))))

def rankmod(A,p):
    a=[list(row) for row in A];r=0
    for j in range(len(a[0]) if a else 0):
        k=next((k for k in range(r,len(a)) if a[k][j]%p),None)
        if k is None:continue
        a[r],a[k]=a[k],a[r];q=pow(int(a[r][j])%p,-1,p)
        a[r]=[(v*q)%p for v in a[r]]
        for k in range(r+1,len(a)):
            q=a[k][j]%p
            if q:a[k]=[(x-q*y)%p for x,y in zip(a[k],a[r])]
        r+=1
        if r==len(a):break
    return r

def check(rows,pairs):
    d=len(rows);N=1<<d;pi=pivot_perm(rows);y=[matvec(rows,b) for b in range(N)]
    W=[[wsign(a,c) for c in y] for a in range(N)]
    E=[[int((a&c)==a) for c in y] for a in range(N)]
    for s,t in pairs:
        ex=sum(permute(a,pi)<t for a in range(s));assert profile_rank(s,t,pi)==ex
        assert rankmod([row[:t] for row in W[:s]],65521)==ex
        assert rankmod([row[:t] for row in E[:s]],2)==ex
        assert rankmod([row[:t] for row in E[:s]],3)==ex

def test():
    count=0;rng=Random(20261210)
    for d in range(1,4):
        N=1<<d
        for rows in product(range(N),repeat=d):
            if bxor_rank(rows,d)!=d:continue
            check(rows,product(range(N+1),repeat=2));count+=1
    for d in [4,5,6]:
        N=1<<d
        for _ in range(15):
            while True:
                rows=[rng.randrange(N) for _ in range(d)]
                if bxor_rank(rows,d)==d:break
            check(rows,[(rng.randrange(N+1),rng.randrange(N+1)) for _ in range(12)]);count+=1
    print('PASS',count,'binary pairings')
    for d in range(1,8):
        N=1<<d
        for _ in range(25):
            while True:
                rows=[rng.randrange(N) for _ in range(d)]
                if bxor_rank(rows,d)==d:break
            pi=pivot_perm(rows);s=rng.randrange(1,N+1);t=rng.randrange(1,N+1)
            P=[a for a in range(s) if permute(a,pi)<t];Q=sorted(permute(a,pi) for a in P)
            rhs={a:rng.randrange(-10,11) for a in P};c=solve(rows,s,t,rhs)
            assert sorted(c)==Q;y=[0]*N
            for b,x in c.items():y[matvec(rows,b)]=x
            z=fwht(y);assert all(z[a]==rhs[a] for a in P)
            h=rng.randrange(N);cc=solve(rows,s,t,{a:wsign(a,h) for a in P})
            assert all(F(x).denominator==1 for x in cc.values())
    print('PASS 175 exact pivot solves and integral interpolation')

def test_nim():
    import numpy as np
    from nim_first_block28 import rankmod as nrank
    for m in (4,8):
        q=1<<m;d=m-2;Q=q//4;a=np.arange(Q);bits=(a[:,None]>>np.arange(d))&1
        B=np.array([[((i+1)|(j+1))==m-1 for j in range(d)] for i in range(d)])
        H=1-2*(bits@B@bits.T%2);X=np.column_stack([np.ones(Q,dtype=int),bits])
        weights=np.array([2*(q+1)]+[2**(j+3) for j in range(d)]);A=H-(X*weights)@X.T
        for s in range(2,q//2+1):
            t=(s+1)//2;assert corank_lower(m,s)==s-1-nrank(A[:t,:t])
        print('PASS all lower-half prefixes',q)
    for s,expected in [(4,1),(10,5),(1024,1002),(32767,16382),(32768,16383)]:
        assert corank_lower(16,s)==expected
        print('q=65536 s=',s,'corank=',expected,flush=True)

if __name__=='__main__':
    test()
    if '--nim' in sys.argv:test_nim()

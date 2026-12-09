#!/usr/bin/env python3
"""Exact replay of q=3 certificates and the abstract line-map rank (stdlib only)."""
from itertools import product,combinations
from pathlib import Path
import sys
P=3

def trim(a):
    while a and not a[-1]:a.pop()
    return a

def divmodpoly(a,b):
    a=trim(list(a));b=trim(list(b));q=[0]*max(0,len(a)-len(b)+1)
    iv=pow(b[-1],-1,3)
    while len(a)>=len(b):
        k=len(a)-len(b);c=a[-1]*iv%3;q[k]=c
        for i,v in enumerate(b):a[k+i]=(a[k+i]-c*v)%3
        trim(a)
    return trim(q),a

def gcd(a,b):
    a,b=trim(list(a)),trim(list(b))
    while b:a,b=b,divmodpoly(a,b)[1]
    return a

def submul(a,b,c):
    if not b or not c:return list(a)
    r=list(a)+[0]*max(0,len(b)+len(c)-1-len(a))
    for i,u in enumerate(b):
        for j,v in enumerate(c):r[i+j]=(r[i+j]-u*v)%3
    return trim(r)

class Field:
    def __init__(self,f):
        self.f=f;self.m=m=len(f)-1;self.Q=3**m
        self.sh=(18*m).bit_length();self.mask=(1<<self.sh)-1
        self.fp=[-a%3 for a in f[:-1]]
        assert f[-1]==1 and f[0]!=0
        x=self.decode(3);z=x
        for i in range(1,m+1):
            z=self.cube(z)
            if i<=m//2:assert len(gcd(self.sub(z,x),f))==1,(m,'reducible',i)
        assert z==x
        # Newton's power sums for the trace of the powers of a root.
        c=f[::-1];S=[m%3]
        for k in range(1,m):S.append((-sum(c[j]*S[k-j] for j in range(1,k))-k*c[k])%3)
        self.tr=tuple(S)
    def decode(self,n):
        assert 0<=n<self.Q
        a=[]
        for i in range(self.m):n,r=divmod(n,3);a.append(r)
        return tuple(a)
    def sub(self,a,b):return tuple((u-v)%3 for u,v in zip(a,b))
    def mul(self,a,b):
        m=self.m;s=self.sh
        x=sum(v<<(s*i) for i,v in enumerate(a));y=sum(v<<(s*i) for i,v in enumerate(b));z=x*y
        c=[(z>>(s*i)&self.mask)%3 for i in range(2*m-1)]
        for i in range(2*m-2,m-1,-1):
            if c[i]:
                for j,v in enumerate(self.fp):c[i-m+j]=(c[i-m+j]+c[i]*v)%3
        return tuple(c[:m])
    def cube(self,a):return self.mul(self.mul(a,a),a)
    def inv(self,a):
        A=list(self.f);B=trim(list(a));u=[];v=[1];assert B
        while B:
            q,r=divmodpoly(A,B);A,B=B,r;u,v=v,submul(u,q,v)
        assert len(A)==1
        k=pow(A[0],-1,3);b=tuple(x*k%3 for x in u)+(0,)*(self.m-len(u))
        assert self.mul(a,b)==self.decode(1)
        return b
    def trace(self,a):return sum(u*v for u,v in zip(a,self.tr))%3
    def lin(self,A,u):return tuple(sum(v*k for v,k in zip(t,u))%3 for t in zip(*A))

def points():
    for i in range(4):
        for tail in product(range(3),repeat=3-i):yield (0,)*i+(1,)+tail

def planes():
    for i,j in combinations(range(4),2):
        a=[k for k in range(i+1,4) if k!=j];b=list(range(j+1,4))
        for C in product(range(3),repeat=len(a)+len(b)):
            u=[0]*4;v=[0]*4;u[i]=1;v[j]=1
            for k,c in zip(a,C):u[k]=c
            for k,c in zip(b,C[len(a):]):v[k]=c
            yield tuple(u),tuple(v)

def norm(w):
    k=pow(next(x for x in w if x),-1,3)
    return tuple(k*x%3 for x in w)

def line_rank():
    # Variables are h_v(e_k) for k not equal to v's first nonzero coordinate,
    # and h_v(v)=0. Rows are evaluations of sum_{v in P} h_v on each RREF basis.
    P=list(points());assert len(P)==40
    idx={v:i for i,v in enumerate(P)};B={};nr=0
    for u,v in planes():
        line=[norm(tuple((a+t*b)%3 for a,b in zip(u,v))) for t in range(3)]+[v]
        assert len(set(line))==4
        for w in (u,v):
            r=[0]*120
            for x in line:
                i=idx[x];h=next(k for k,a in enumerate(x) if a)
                for j,k in enumerate(l for l in range(4) if l!=h):r[3*i+j]=(w[k]-w[h]*x[k])%3
            nr+=1
            for j in range(120):
                if r[j]:
                    if j in B:r=[(a-r[j]*b)%3 for a,b in zip(r,B[j])]
                    else:B[j]=[a*pow(r[j],-1,3)%3 for a in r];break
    assert nr==260 and len(B)==100,(nr,len(B))
    return len(B)

def verify(m,f,Y,L):
    F=Field(f);assert F.m==m
    Y=[F.decode(a) for a in Y];L=[F.decode(a) for a in L]
    val={u:F.lin(Y,u) for u in points()};assert all(any(z) for z in val.values())
    inv={u:F.inv(z) for u,z in val.items()}
    for u,v in planes():
        a=F.mul(val[v],inv[u]);aq=F.cube(a)
        b=F.mul(F.sub(F.mul(a,F.lin(L,u)),F.lin(L,v)),F.inv(F.sub(aq,a)))
        assert F.trace(b) or F.trace(F.mul(aq,b)),(m,u,v)

def main():
    assert line_rank()==100
    rows=Path(__file__).with_name('ternary_cert.txt').read_text().splitlines();ms=[]
    for l in rows:
        m,f,*a=l.split();m=int(m);a=list(map(int,a));assert len(a)==7
        ms.append(m);verify(m,list(map(int,f)),[1]+a[:3],a[3:]);print(m,'all 130 planes verified',flush=True)
    assert ms==list(range(7,104,2))
    print('All 49 witnesses and rank-100 abstract line map verified.')
if __name__=='__main__':main()

#!/usr/bin/env python3
"""Independent exact prime-field coefficient closure for exceptional derived squares.

This works on the formal (tagged) exterior algebra, not the untagged factors.
All rows have literal coordinates in every exceptional signature. No use of
any author rank/certificate code. F2/F3 bit-sliced field arithmetic; every
basis product is used and all elimination is exact.
"""
from itertools import product, combinations
from math import comb
import argparse, time

class Field:
    def __init__(self,q):
        assert q in (2,3)
        self.q=q
    def add(self,a,b):
        if self.q==2:return (a[0]^b[0],0)
        x,y=a; z,w=b
        return ((x&~(z|w))|(z&~(x|y))|(y&w),
                (y&~(z|w))|(w&~(x|y))|(x&z))
    def neg(self,a):return a if self.q==2 else (a[1],a[0])
    def mul(self,a,b):
        if self.q==2:return (a[0]&b[0],0)
        x,y=a; z,w=b
        return ((x&z)|(y&w),(x&w)|(y&z))
    def sub(self,a,b):return self.add(a,self.neg(b))
    def pack(self,coeffs):
        a=b=0
        for i,c in enumerate(coeffs):
            c%=self.q
            if c==1:a|=1<<i
            elif c==2:b|=1<<i
        return a,b

class Basis:
    def __init__(self,f):self.f=f;self.piv={};self.rows=[]
    def insert(self,v):
        a,b=v
        while a|b:
            h=(a|b).bit_length()-1
            if (b>>h)&1:a,b=b,a
            row=self.piv.get(h)
            if row is None:
                self.piv[h]=(a,b); self.rows.append((a,b)); return True
            a,b=self.f.sub((a,b),row)
        return False

class Formal:
    def __init__(self,n,q,sign,signatures):
        self.n=n; self.q=q; self.s=sign%q; self.f=Field(q)
        self.m=1<<n;self.N=n*self.m
        self.C=self.N+n;self.S=len(signatures);self.mask=(1<<self.S)-1
        self.sig=signatures
        self.eps=[self.f.pack([self.eps_val(c,a,t) for a,t in signatures]) for c in range(self.N)]
        self.wedges=[]
        for i in range(n):
            row=[]
            for k in range(self.N):
                mask=k%self.m
                if not(mask>>i)&1:
                    row.append((k,k+(1<<i),-1 if (mask&((1<<i)-1)).bit_count()%2 else 1))
            self.wedges.append(row)
        self.x=[((self.mask<<(self.S*(i*self.m)))|(self.mask<<(self.S*(self.N+i))),0) for i in range(n)]
        self.cache={}
        self.calls=0
    def eps_val(self,c,a,t):
        i=c//self.m;mask=c%self.m
        if mask==0:return a[i]
        if t is not None and mask.bit_count()==1:
            j=mask.bit_length()-1
            return (a[i]+t[i])*t[j]
        return 0
    def unpack(self,v):
        found=self.cache.get(v)
        if found is not None:return found
        a,b=v;s=self.S;M=self.mask
        u=[((a>>(s*i))&M,(b>>(s*i))&M) for i in range(self.C)]
        scalar=(0,0)
        for k,eps in enumerate(self.eps):
            if eps!=(0,0) and u[k]!=(0,0):scalar=self.f.add(scalar,self.f.mul(eps,u[k]))
        dual=u[self.N:]
        found=u,scalar,dual,any(x!=(0,0) for x in dual)
        self.cache[v]=found
        return found
    def pack(self,u):
        a=b=0
        for i,(x,y) in enumerate(u):
            a|=x<<(self.S*i);b|=y<<(self.S*i)
        return a,b
    def mult(self,p,q):
        self.calls+=1
        u,e,z,nz=self.unpack(p);v,f,t,nt=self.unpack(q)
        if not (nz or nt):return (0,0)
        F=self.f;w=[(0,0)]*self.C
        if nt:
            for j in range(self.n):
                if t[j]==(0,0):continue
                for src,dst,sgn in self.wedges[j]:
                    if u[src]==(0,0):continue
                    h=F.mul(t[j],u[src]);w[dst]=F.add(w[dst],h if sgn==1 else F.neg(h))
        if nz:
            for j in range(self.n):
                if z[j]==(0,0):continue
                for src,dst,sgn in self.wedges[j]:
                    if v[src]==(0,0):continue
                    h=F.mul(z[j],v[src]);w[dst]=F.add(w[dst],h if sgn*self.s%self.q==1 else F.neg(h))
        for i in range(self.n):
            x=F.mul(f,z[i]);y=F.mul(e,t[i]);w[self.N+i]=F.add(x,y if self.s==1 else F.neg(y))
        return self.pack(w)
    def pairs(self,rows):
        B=Basis(self.f)
        for i,p in enumerate(rows):
            # Skip both-pure-exterior products; all others exact.
            np=self.unpack(p)[3]
            for j in range(i+1):
                if self.s!=1 or self.q==2:
                    if i==j:continue
                q=rows[j]
                if not np and not self.unpack(q)[3]:continue
                B.insert(self.mult(p,q))
        return B
    def generated_square(self):
        B=self.pairs(self.x)
        k=0
        while k<len(B.rows):
            p=B.rows[k]
            for x in self.x:B.insert(self.mult(p,x))
            for j in range(k+1):
                if j==k and (self.s!=1 or self.q==2):continue
                q=B.rows[j]
                if not self.unpack(p)[3] and not self.unpack(q)[3]:continue
                B.insert(self.mult(p,q))
            k+=1
        return B
    def profile(self):
        B=self.generated_square();out=[]
        while B.rows:
            out.append(len(B.rows));B=self.pairs(B.rows)
        out.append(0)
        return out

def sigs(n,q,s,kind):
    V=list(product(range(q),repeat=n));zero=(0,)*n
    graph=[(a,None) for a in V]
    line=[(a,t) for a in V if a!=zero for t in V if not any(t==tuple(c*x%q for x in a) for c in range(q))]
    if q!=2 and s==1:line=[]
    if kind=='graph':return graph
    if kind=='one-graph':return [((1,)+(0,)*(n-1),None)]
    if kind=='line':return [((1,)+(0,)*(n-1),(0,1)+(0,)*(n-2))]
    return graph+line

def predicted(n,q,s,kind):
    m=1<<n;N=n*m;r=q**n;L=(r-1)*(r-q);d=1 if q!=2 else 0
    if q!=2 and s==1:
        g=(n-1)*m+1;h=(n-1)*(m-n-1)
        if kind=='one-graph':return [g,h,0]
        return [r*g,(r-1)*h,0]
    g=(n-1)*(m-1)+d*(m-2*n)
    g0=g-d*(n-1)*(n-2)//2
    h=(n-1)*(m-n-1)+d*(m-2*n-comb(n-1,2))
    hline=n*(m-n-1)+n-1
    jline=n*(m-n-1-comb(n,2))
    if kind=='one-graph':return [g+n-1,h,0]
    if kind=='line':return [N-1,hline,jline,0]
    if kind=='graph':return [(r-1)*g+g0,(r-1)*h,0]
    return [L*(N-n-1)+(r-1)*g+g0,L*hline+(r-1)*h,L*jline,0]

def trim(p):
    while len(p)>1 and p[-1]==0 and p[-2]==0:p.pop()
    return p

def check(n,q,s,kind):
    t=time.monotonic();A=Formal(n,q,s,sigs(n,q,s,kind));p=A.profile();ex=trim(predicted(n,q,s,kind))
    print(n,q,s,kind,len(A.sig),p,ex,A.calls,round(time.monotonic()-t,3),flush=True)
    assert p==ex,(n,q,s,kind,p,ex)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--full',action='store_true');ap.add_argument('--local-max',type=int,default=5);a=ap.parse_args()
    for q,s in [(2,-1),(3,-1),(3,1)]:
        for n in range(2,a.local_max+1):
            check(n,q,s,'one-graph')
            if q==2 or s==-1:check(n,q,s,'line')
        for n in range(2,4):check(n,q,s,'graph')
        check(2,q,s,'all')
    if a.full:check(3,2,-1,'all')
    print('PASS exact derived layer profiles')

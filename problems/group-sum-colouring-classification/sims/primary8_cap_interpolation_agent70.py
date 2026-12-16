"""Exact primary-8 planar cap interpolation. Python 3, C++17, numpy, sympy."""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import product
from functools import lru_cache
from math import gcd,isqrt
from pathlib import Path
import subprocess,tempfile,sys,json,time
import numpy as np
from sympy.polys.rings import ring
from sympy import ZZ
P=1000000007; SAMPLE=1009
R,a=ring('a',ZZ);zero=R.zero

class Model:
 def __init__(self,mode,lines):
    self.mode=mode
    if mode==8:
        self.add=lambda x,y:(x+y)%8
        self.sub=lambda x,y:(x-y)%8
        auto=[tuple(x*c%8 for x in range(8))for c in (1,3,5,7)]
    else:
        self.add=lambda x,y:((x+y)%4)+4*((x//4+y//4)%2)
        self.sub=lambda x,y:((x-y)%4)+4*((x//4-y//4)%2)
        auto=[]
        for u in (1,3,5,7):
            for v in (0,2,4,6):
                f=tuple(self.add(self.mul(x%4,u),self.mul(x//4,v))for x in range(8))
                if len(set(f))==8:auto.append(f)
        assert len(auto)==8
    self.auto=auto
    canon=lambda x,y:min((f[x],f[y])for f in auto)
    self.T=sorted({canon(x,y)for x,y in product(range(8),repeat=2)})
    self.TYPE={v:i for i,v in enumerate(self.T)}
    self.typ=lambda x,y:self.TYPE[canon(x,y)]
    self.terms=[];full=[]
    for l in lines:
        if l.startswith('CAP'):
            assert int(l.split()[1])==len(full);full.append({})
        else:
            k,c,d,x,b,n,v=map(int,l.split());full[-1][k,c,d,x,b,n]=v
    for D in full:
        # Every polynomial coefficient is constant on an automorphism orbit.
        for (k,c,d,x,b,n),v in D.items():
            for f in auto:assert D.get((k,c,d,f[x],f[b],n),0)==v
        self.terms.append([(k,c,d,self.typ(x,b),n,v)for (k,c,d,x,b,n),v in D.items()if (x,b)==canon(x,b)])
    self.attach_weights=[Counter(self.typ(e,x)for x in range(8))for _,e in self.T]
    self.pair_weights=[Counter((self.typ(u,x),self.typ(u,self.sub(b,x)))for x in range(8))for u,b in self.T]
    self.exterior_weights=[Counter(self.typ(self.add(e,b),b)for b in range(8))for _,e in self.T]
    self.subtypes=[self.typ(u,self.sub(u,e))for u,e in self.T]
 def mul(self,n,x):
    z=0
    for _ in range(n):z=self.add(z,x)
    return z
 def load(self,a,p):
    caps=[]
    for terms in self.terms:
        W=defaultdict(int)
        for k,c,d,i,n,v in terms:W[k,c,d,i]+=v*(pow(a,n,p)if p else a**n)
        caps.append(W)
    return caps
 def clamp(self,v,p):
    for i,(_,x) in enumerate(self.T):
        if x==0:
            v[i,'f',0]=-v.get((i,'g',0),0);v[i,'v',0]=-v.get((i,'z',0),0)
    return {k:red(x,p)for k,x in v.items()if red(x,p)}
 def attach(self,W,a,p):
    out=defaultdict(int)
    for i,(u,e) in enumerate(self.T):
        b=self.sub(u,e);s0=s1=0;weights=self.attach_weights[i]
        for (k,c,d,t),v in W.items():
            w=v*weights[t]
            if k==0:s0+=a*w
            elif k==1:
                if d:s0+=w
                else:s1+=a*w
            else:s1+=w
            if t!=self.typ(e,b):continue
            if k==0:out[i,'g',0]-=v;out[i,'z',0]-=v
            elif k==1:
                if c==d:out[i,'z',0]-=v
                else:
                    j=Fraction(2*d,d-c);assert j.denominator==1
                    out[i,'f',int(j)]-=v;out[i,'v',0]-=v
            else:out[i,'v',0]-=v
        out[i,'g',0]+=s0;out[i,'z',0]+=s0;out[i,'f',0]+=s1;out[i,'v',0]+=s1
    return self.clamp(out,p)
 def unpack(self,v):
    V=[(v.get((i,'g',0),0),v.get((i,'z',0),0),v.get((i,'v',0),0),{})for i in range(len(self.T))]
    for (i,k,j),x in v.items():
        if k=='f':V[i][3][j]=x
    return [(*w,sum(w[3].values()))for w in V]
 def join(self,A,B,a,p):
    V=self.unpack(A);W=self.unpack(B);C={}
    for i,(u,b) in enumerate(self.T):
        t=t0=c0=0;c=defaultdict(int)
        for (i1,i2),mult in self.pair_weights[i].items():
            g,z,v,f,s=V[i1];G,Z,V0,F,S=W[i2]
            t+=mult*(a*g*G+g*S+G*s);t0+=mult*(a*z*Z+z*V0+Z*v);c0+=mult*v*V0
            for j,w in f.items():
                for k,W0 in F.items():c[j+k]+=mult*w*W0
        C[i]=(red(t,p),red(t0,p),red(c0,p),{j:red(v,p)for j,v in c.items()if red(v,p)})
    out=defaultdict(int)
    for i,(u,e) in enumerate(self.T):
        s0=s1=0
        for r,m in self.exterior_weights[i].items():
            t,t0,c0,c=C[r];sumc=sum(v for j,v in c.items()if j!=2)
            s0+=m*(t0+(a-1)*t+sumc);s1+=m*(c0+(a-1)*c.get(2,0)-sumc)
        t,t0,c0,c=C[self.subtypes[i]]
        out[i,'g',0]=s0-t;out[i,'z',0]=s0-t0;out[i,'v',0]=s1-c0
        for j,v in c.items():out[i,'f',2-j]-=v
        out[i,'f',0]+=s1
    return self.clamp(out,p)
 def independent(self,v):
    return {k:x for k,x in v.items()if not(self.T[k[0]][1]==0 and k[1]in['v','f']and k[2]==0)}
 def target(self,p):
    v={}
    for i,(u,e) in enumerate(self.T):
        if e==u:v[i,'f',2]=1
        if u==0:
            v[i,'z',0]=1
            if e==0:v[i,'v',0]=-1
        elif e==u:v[i,'v',0]=1
    return {('out',*k):v for k,v in self.independent(self.clamp(v,p)).items()}
 def profiles(self,a,p):
    base=[self.attach(w,a,p)for w in self.load(a,p)]
    @lru_cache(None)
    def v(r):return base[r]if isinstance(r,int)else self.join(v(r[0]),v(r[1]),a,p)
    return v
 def cols(self,a,p,reps=None,limit=30):
    v=self.profiles(a,p)
    if reps is None:reps=[r for L in range(1,6)for r in recipes(L)if all(k[1]!='f'or abs(k[2])<=limit for k in v(r))]
    out=[]
    for r in reps:
        for t in subs(r)[1:]:
            if len(subs(t))<=3:assert not any(bad(k)for k in v(t)),(a,r,t)
        w={('out',*k):x for k,x in self.independent(v(r)).items()}
        for c,t in ctxs(r):
            for k,x in self.independent(v(t)).items():
                if bad(k):w['safe',repr(c),*k]=x
        out.append((r,w))
    return out

def red(x,p):return x%p if p else x
@lru_cache(None)
def recipes(L):
    if L==1:return tuple(range(4))
    out=[]
    for i in range(1,L//2+1):
        j=L-i
        for ii,r in enumerate(recipes(i)):
            for jj,s in enumerate(recipes(j)):
                if i==j and jj<ii:continue
                out.append((r,s))
    return tuple(out)
@lru_cache(None)
def size(r):return [5,7,7,7][r]if isinstance(r,int)else 1+size(r[0])+size(r[1])
@lru_cache(None)
def subs(r):return(r,)if isinstance(r,int)else(r,)+subs(r[0])+subs(r[1])
def smooth(n):
    n=abs(n)
    if n==0:return True
    while (d:=gcd(n,210))!=1:n//=d
    return n==1
def bad(k):return k[1]=='f'and not smooth(k[2])
def ctxs(r):
    if isinstance(r,int):return []
    l,s=r;out=[]
    for x,y in [(l,s),(s,l)]:
        if len(subs(x))>=5:out.append(((y,),x))
        for c,t in ctxs(x):out.append(((y,)+c,t))
    return out

def matrix(cols,keys):return np.array([[w.get(k,0)for r,w in cols]for k in keys],dtype=np.int64)
def independent_rows(A,p):
    B=A.copy();order=np.arange(len(B));nr,nc=B.shape;j=0;piv=[]
    for k in range(nc):
        if j==nr:break
        nz=np.flatnonzero(B[j:,k])
        if not len(nz):continue
        i=j+int(nz[0]);B[[j,i]]=B[[i,j]];order[[j,i]]=order[[i,j]]
        B[j,k:]=B[j,k:]*pow(int(B[j,k]),-1,p)%p
        B[j+1:,k:]=(B[j+1:,k:]-B[j+1:,k,None]*B[j,k:])%p
        piv.append(k);j+=1
    return list(map(int,order[:j])),piv

def inverse(A,p):
    n,m=A.shape;assert n==m
    B=np.concatenate([A.copy(),np.eye(n,dtype=np.int64)],axis=1)
    for k in range(n):
        nz=np.flatnonzero(B[k:,k]);assert len(nz)
        i=k+int(nz[0]);B[[k,i]]=B[[i,k]];B[k,k:]=B[k,k:]*pow(int(B[k,k]),-1,p)%p
        v=B[:,k].copy();v[k]=0;B[:,k:]=(B[:,k:]-v[:,None]*B[k,k:])%p
    assert np.array_equal(B[:,:n],np.eye(n,dtype=np.int64));return B[:,n:]

def matmul(A,B,p):
    # Chunk to avoid int64 overflow: 4 products per modular block.
    C=np.zeros((A.shape[0],B.shape[1]),dtype=np.int64)
    for i in range(0,A.shape[1],4):C=(C+A[:,i:i+4]@B[i:i+4,:])%p
    return C

def evaluate(poly,x,p):return sum(int(c)%p*pow(x,t[0],p)for t,c in R(poly).items())%p

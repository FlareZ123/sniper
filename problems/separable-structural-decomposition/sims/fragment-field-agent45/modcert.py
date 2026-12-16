"""Finite-field obstruction to rationality; see the proof manuscript."""
from frag import Grammar
from functools import lru_cache

class Field:
    def __init__(self,p,degree=8):
        assert p%8==1 and degree in (1,2,4,8,16,32,64)
        self.p=p;self.d=degree;self.q=p**degree
        self.g=next(g for g in range(2,p) if len({pow(g,i,p) for i in range(p-1)})==p-1)
        self.zero=0;self.one=1
        self.s=self.q-1;self.h=0
        while self.s%2==0:self.s//=2;self.h+=1
        self.nz=None
        self.roots_cache={}
    def norm(self,v):
        v=list(v)
        while v and v[-1]==0:v.pop()
        return tuple(v) if len(v)>1 else (v[0] if v else 0)
    def add(self,a,b):
        p=self.p
        if isinstance(a,int) and isinstance(b,int):return (a+b)%p
        if isinstance(a,int):a=(a,)
        if isinstance(b,int):b=(b,)
        c=list(a)+[0]*max(0,len(b)-len(a))
        for i,v in enumerate(b):c[i]=(c[i]+v)%p
        return self.norm(c)
    def neg(self,a):
        p=self.p
        if isinstance(a,int):return -a%p
        return tuple(-v%p for v in a)
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):
        p=self.p
        if isinstance(a,int) and isinstance(b,int):return a*b%p
        if not a or not b:return 0
        if isinstance(a,int):return tuple(a*v%p for v in b)
        if isinstance(b,int):return tuple(b*v%p for v in a)
        c=[0]*self.d;g=self.g;d=self.d
        for i,v in enumerate(a):
            if not v:continue
            for j,w in enumerate(b):
                if not w:continue
                if i+j<d:c[i+j]+=v*w
                else:c[i+j-d]+=g*v*w
        return self.norm(v%p for v in c)
    def pow(self,a,n):
        if isinstance(a,int):return pow(a,n,self.p)
        r=1
        while n:
            if n&1:r=self.mul(r,a)
            n//=2
            if n:a=self.mul(a,a)
        return r
    def div(self,a,b):
        assert b
        return self.mul(a,self.pow(b,self.q-2))
    def sum(self,values):
        r=0
        for v in values:r=self.add(r,v)
        return r
    def sqrt(self,a):
        if a in self.roots_cache:return self.roots_cache[a]
        if not a:return 0
        if isinstance(a,int):
            for k in range(self.p):
                if k*k%self.p==a:self.roots_cache[a]=k;return k
        if self.pow(a,(self.q-1)//2)!=1:raise AssertionError(('not a square in field',a,self.p,self.d))
        if self.nz is None:
            for z in [(0,1)]+[(a,1) for a in range(1,self.p)]:
                if self.pow(z,(self.q-1)//2)!=1:self.nz=z;break
            assert self.nz is not None
        m=self.h;c=self.pow(self.nz,self.s);t=self.pow(a,self.s);r=self.pow(a,(self.s+1)//2)
        while t!=1:
            i=0;v=t
            while v!=1:v=self.mul(v,v);i+=1
            assert i<m
            b=self.pow(c,1<<(m-i-1));m=i;c=self.mul(b,b);t=self.mul(t,c);r=self.mul(r,b)
        assert self.mul(r,r)==a
        self.roots_cache[a]=r
        return r

class BadPlace(Exception):pass

def evaluate(G,F,x):
    add,sub,mul,div=F.add,F.sub,F.mul,F.div
    branches=[[]]
    for k in range(G.K):
        nxt=[]
        h=x if k==0 else 0
        for states in branches:
            params=[]
            for s in range(2):
                a=u=v=0;d=0
                for i,j in G.bypar[s][k]:
                    if i==k and j==k:d=1
                    elif i==k:v=add(v,states[j][0])
                    elif j==k:u=add(u,sub(states[i][0],states[i][1+s]))
                    else:a=add(a,mul(sub(states[i][0],states[i][1+s]),states[j][0]))
                params.append((a,u,v,d))
            swap=params[1][3]
            if swap:params.reverse()
            (a,u,v,d),(b,w,z,e)=params
            assert not e
            H=add(1,z);V=add(1,v);W=add(w,z)
            if not H:raise BadPlace
            q0=F.neg(add(mul(H,add(a,mul(V,h))),mul(V,b)))
            q1=sub(sub(mul(H,sub(sub(1,u),mul(d,h))),mul(V,W)),mul(d,b))
            q2=F.neg(mul(d,W))
            if k in G.nonlinear:
                if not q2:raise BadPlace
                disc=sub(mul(q1,q1),mul(4%F.p,mul(q2,q0)))
                s=F.sqrt(disc)
                roots={div(add(F.neg(q1),s),mul(2,q2)),div(sub(F.neg(q1),s),mul(2,q2))}
            else:
                assert not q2
                if not q1:raise BadPlace
                roots={div(F.neg(q0),q1)}
            for T in roots:
                B=div(add(b,mul(W,T)),H);A=sub(sub(T,h),B)
                assert A==add(add(a,mul(u,T)),mul(add(v,mul(d,T)),sub(T,A)))
                assert B==add(add(b,mul(w,T)),mul(add(z,mul(e,T)),sub(T,B)))
                if swap:A,B=B,A
                nxt.append(states+[(T,A,B)])
        branches=nxt
    totals={F.sum(row[0] for row in states) for states in branches}
    return totals,len(branches)

def find_cert(B,primes=(17,)):
    G=Grammar(B)
    d=2**len(G.nonlinear)
    if d>64:return None
    for p in primes:
        F=Field(p,d)
        for x in range(1,p):
            try:t,n=evaluate(G,F,x)
            except BadPlace:continue
            if all(not isinstance(v,int) for v in t):return p,x,d,n,len(t)
    return None

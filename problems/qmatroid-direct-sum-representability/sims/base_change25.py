"""Literal cubic-extension failure certificates for three specified m=11 witnesses.
Also checks a nonzero triple product dependence for each base tuple.
All coefficient coding little endian, no external libraries."""
from itertools import permutations
class F:
    def __init__(self,p,k,mod):
        self.p,self.k,self.q=p,k,p**k
        self.mod=self.digits(mod,k)
    def digits(self,a,n):
        out=[]
        for _ in range(n):out.append(a%self.p);a//=self.p
        assert a==0
        return out
    def code(self,a):return sum((x%self.p)*self.p**i for i,x in enumerate(a))
    def add(self,a,b):return self.code([x+y for x,y in zip(self.digits(a,self.k),self.digits(b,self.k))])
    def neg(self,a):return self.code([-x for x in self.digits(a,self.k)])
    def mul(self,a,b):
        x,y=self.digits(a,self.k),self.digits(b,self.k);z=[0]*(2*self.k-1)
        for i,u in enumerate(x):
            for j,v in enumerate(y):z[i+j]+=u*v
        for i in range(len(z)-1,self.k-1,-1):
            c=z[i]%self.p
            for j,d in enumerate(self.mod):z[i-self.k+j]-=c*d
        return self.code(z[:self.k])
    def inv(self,a):return next(b for b in range(1,self.q) if self.mul(a,b)==1)
    def sub(self,a,b):return self.add(a,self.neg(b))
    def sum(self,a):
        z=0
        for x in a:z=self.add(z,x)
        return z

def digs(a,q,n):
    r=[]
    for _ in range(n):r.append(a%q);a//=q
    assert not a
    return r

def cols(F,f,rs):
    f=digs(f,F.q,11)
    def mul(a,b):
        z=[0]*21
        for i,u in enumerate(a):
            for j,v in enumerate(b):z[i+j]=F.add(z[i+j],F.mul(u,v))
        for i in range(20,10,-1):
            for j,d in enumerate(f):z[i-11+j]=F.sub(z[i-11+j],F.mul(z[i],d))
        return z[:11]
    r=[digs(a,F.q,11) for a in rs];out=[]
    for i in range(16):
        z=[1]+[0]*10
        for j in range(4):
            if i>>j&1:z=mul(z,r[j])
        out.append(z)
    return out

def verify(q,f,rs,kernel3,E,T,M):
    B=F(q,1,0) if q!=4 else F(2,2,3)
    assert B.q==q and E.q==q**3
    for a in range(1,E.q):assert E.mul(a,E.inv(a))==1
    w=next((x for x in range(2,E.q) if E.add(E.add(E.mul(x,x),x),1)==0),None) if q==4 else None
    emb=[0,1,w,E.add(w,1)] if q==4 else list(range(q))
    C=cols(B,f,rs)
    assert any(kernel3) and all(B.sum(B.mul(kernel3[i],C[i][j]) for i in range(8))==0 for j in range(11))
    assert any(T) and all(E.sum(E.mul(T[i],emb[C[i][j]]) for i in range(16))==0 for j in range(11))
    k=next(i for i,t in enumerate(T) if t)
    d=[E.mul(T[i^(15^k)],E.inv(T[k])) for i in range(16)]
    for i in range(4):
        bit=1<<i;a=d[15^bit]
        for j in range(16):
            if not j&bit:d[j]=E.sub(d[j],E.mul(a,d[j|bit]))
    def det(S):
        z=0
        for p in permutations(S):
            a=1
            for i,j in zip(S,p):a=E.mul(a,M[4*i+j])
            if sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))%2:a=E.neg(a)
            z=E.add(z,a)
        return z
    assert all(d[15^s]==det([i for i in range(4) if s>>i&1]) for s in range(16))
    print('PASS base',q,'extension',E.q,'tensor and all 16 principal minors')
verify(3,16,[2065,174944,30651,38818],[0,2,2,0,2,0,0,1],F(3,3,7),[8,16,9,0,14,5,1,26,8,5,6,3,3,1,0,0],[0,1,1,1,9,0,3,5,6,20,0,14,18,14,23,0])
verify(4,6,[35321,3219825,3695524,3174675],[3,0,0,3,0,3,1,1],F(2,6,3),[31,32,41,51,62,43,13,31,56,16,15,10,4,2,1,0],[0,1,1,1,22,0,11,2,53,1,0,27,46,21,5,0])
verify(5,27914974,[5,25,12991405,30769766],[1,4,4,0,1,0,2,1],F(5,3,6),[18,19,19,2,2,16,12,9,17,0,11,15,1,4,1,0],[0,1,1,1,40,0,70,48,18,20,0,51,112,64,33,0])

# Exact finite field arithmetic and rank checks for arbitrary middle weights.
import numpy as np
from math import gcd
from itertools import product
class Field:
    def __init__(self,p,n):
        self.p=p;self.n=n;self.size=p**n;self.order=self.size-1
        self.basis=[p**i for i in range(n)]
        def step(x,pol):
            t=x//self.basis[-1]
            x=(x%self.basis[-1])*p
            return self.sub(x,self.scale(pol,t))
        for pol in range(1,self.size):
            if pol%p==0:continue
            ex=[1]; x=1
            for i in range(1,self.order):
                x=step(x,pol)
                if x==1: break
                if x==0: break
                ex.append(x)
            if len(ex)==self.order and step(x,pol)==1:
                assert len(set(ex))==self.order
                self.ex=ex;self.log=[-1]*self.size
                for i,x in enumerate(ex):self.log[x]=i
                self.pol=pol+self.size
                break
        else:raise ValueError((p,n))
    def add(self,a,b):
        if self.p==2:return a^b
        x=0;t=1
        while a or b:
            x+=((a+b)%self.p)*t
            a//=self.p;b//=self.p;t*=self.p
        return x
    def scale(self,a,k):
        if self.p==2:return a if k%2 else 0
        x=0;t=1
        while a:
            x+=((a%self.p)*k%self.p)*t;a//=self.p;t*=self.p
        return x
    def sub(self,a,b):return self.add(a,self.scale(b,-1))
    def mul(self,a,b):return self.ex[(self.log[a]+self.log[b])%self.order] if a and b else 0
    def div(self,a,b):
        assert b
        return self.ex[(self.log[a]-self.log[b])%self.order] if a else 0
    def pow(self,a,k):return self.ex[(self.log[a]*k)%self.order] if a else int(k==0)
    def tr(self,a,d):
        t=0
        for _ in range(self.n//d):t=self.add(t,a);a=self.pow(a,self.p**d)
        return t
    def digits(self,a):return [a//v%self.p for v in self.basis]
    def det(self,M):a,b,c,d=M;return self.sub(self.mul(a,d),self.mul(b,c))
    def normalize(self,M):
        t=next(x for x in M if x)
        return tuple(self.div(x,t) for x in M)
def rankmod(cols,p):
    A=np.array(cols,dtype=np.int64)
    r=0
    for j in range(A.shape[1]):
        hits=np.nonzero(A[r:,j])[0]
        if not len(hits):continue
        i=r+hits[0];A[[i,r]]=A[[r,i]]
        A[r,:]=A[r,:]*pow(int(A[r,j]),-1,p)%p
        A[r+1:,:]=(A[r+1:,:]-A[r+1:,j:j+1]*A[r:r+1,:])%p
        r+=1
        if r==A.shape[0]:break
    return r
def verify_weighted(p,f,b):
    q=p**f;Q=q*q;n=2*f*b;F=Field(p,n)
    add,sub,mul,div,powr=F.add,F.sub,F.mul,F.div,F.pow
    s=lambda i:i%p
    J=[0]+F.ex[::F.order//(Q-1)]
    reps={}
    for c in J[1:]:reps.setdefault(powr(c,q+1),c)
    checked=0; types={}
    for C,c in reps.items():
      for E,d in reps.items():
       for eta in [1,-1]:
        fc=lambda x:add(mul(c,powr(x,Q)),powr(F.tr(x,2*f),q))
        fd=lambda x:add(mul(d,powr(x,Q if eta==1 else Q**(b-1))),powr(F.tr(x,2*f),q))
        cols=[]
        for j,t in product(range(4),F.basis):
            col=[]
            for x in F.basis:
                y=fc(x)
                z=[lambda:fd(mul(t,x)),lambda:fd(mul(t,y)),lambda:sub(0,mul(t,x)),lambda:sub(0,mul(t,y))][j]()
                col+=F.digits(z)
            cols.append(col)
        nullity=4*n-rankmod(cols,p)
        solutions=set()
        cd=mul(c,d)
        if eta==1:
            for A,k in product(J,J if b==3 else [0]):
                if sub(mul(c,powr(A,q)),mul(d,A))!=mul(s(3),k):continue
                if add(k,div(mul(s(3),powr(k,q)),powr(cd,q))):continue
                solutions.add((add(A,div(k,d)),sub(0,div(k,cd)),k,sub(powr(A,q),div(k,c))))
        else:
            for z in J:
                k=mul(s(b),powr(z,q))
                if b!=3 and k:continue
                a=sub(0,div(k,d));delta=div(k,c)
                A=add(a,mul(c,z))
                if sub(delta,mul(d,z))!=powr(A,q):continue
                solutions.add((a,z,add(mul(cd,z),k),delta))
        assert len(solutions)==p**nullity,(p,f,b,C,E,eta,nullity,len(solutions))
        for a,z,g,h in solutions:
            for x in F.basis:
                assert fd(add(mul(a,x),mul(z,fc(x))))==add(mul(g,x),mul(h,fc(x)))
        mats={F.normalize((a,mul(z,c),div(g,d),div(mul(h,c),d))) for a,z,g,h in solutions if F.det((a,z,g,h))}
        Pc=add(sub(mul(C,C),mul(s(3),C)),s(9))
        special=(b==3 and C==E==s(3) and p!=3)
        horder=q+(1 if q%3==1 else -1)
        if b!=3:
            expected=1 if C==E and (eta==1 or b%p==0) else 0
        elif special:expected=horder
        elif eta==1:expected=int(C==E or (p!=3 and mul(C,E)==s(9) and Pc!=0))
        else:expected=int((C==E and Pc!=0) or (p!=3 and C!=E and mul(C,E)==s(9)))
        assert len(mats)==expected,(q,b,C,E,eta,len(mats),expected)
        if expected==1:
            if eta==1 and C==E:M=(1,0,0,1)
            elif eta==1:
                den=add(C,s(3))
                M=(div(sub(C,s(6)),den),s(-1),1,div(sub(mul(s(2),C),s(3)),den))
            else:
                t=1 if C!=E else div(s(-3),C) if b==3 else 0
                M=(sub(0,t),1,add(1,t),t)
            assert mats=={F.normalize(M)},(q,b,C,E,eta,mats,M)
        if special and eta==1:
            expected_mats=set()
            for A in J:
                k=div(sub(powr(A,q),A),s(3))
                M=(add(A,k),sub(0,k),k,add(A,mul(s(2),k)))
                if F.det(M):expected_mats.add(F.normalize(M))
            assert mats==expected_mats
        checked+=1
        types[(eta,len(mats))]=types.get((eta,len(mats)),0)+1
    print(f"q={q} b={b} modulus={F.pol} norm-pair/sign checks={checked} projective matrix cardinalities={sorted(types.items())} PASS")
for p,f,b in [(2,1,3),(2,2,3),(3,1,3),(5,1,3),(7,1,3),(2,1,5),(3,1,5)]:
    verify_weighted(p,f,b)

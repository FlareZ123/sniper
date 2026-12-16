#!/usr/bin/env python3
"""Literal independent replay of q=7 and q=9 (5,5) carriers; no dependencies.
Field codes are base-p coefficient digits, constant first."""
from itertools import product

class Field:
    def __init__(self,p,mod):
        self.p=p;self.mod=mod;self.n=len(mod)-1;self.Q=p**self.n
        self.ds=[self.decode(x) for x in range(self.Q)]
        for d in range(1,self.n//2+1):
            for low in product(range(p),repeat=d):
                f=list(low)+[1];r=mod[:]
                for i in range(self.n,d-1,-1):
                    c=r[i]
                    for j in range(d+1):r[i-d+j]=(r[i-d+j]-c*f[j])%p
                assert any(r[:d]),('reducible modulus',mod,f)
        for g in range(2,self.Q):
            xs=[1];x=self.rawmul(1,g)
            while x!=1:
                assert x and len(xs)<self.Q
                xs.append(x);x=self.rawmul(x,g)
            if len(xs)==self.Q-1:break
        assert len(xs)==self.Q-1 and len(set(xs))==self.Q-1
        self.exp=xs*2;self.log={x:i for i,x in enumerate(xs)}
    def decode(self,x):return [x//self.p**i%self.p for i in range(self.n)]
    def enc(self,cs):return sum(c*self.p**i for i,c in enumerate(cs))
    def add(self,x,y):return self.enc([(a+b)%self.p for a,b in zip(self.ds[x],self.ds[y])])
    def neg(self,x):return self.enc([(-a)%self.p for a in self.ds[x]])
    def sub(self,x,y):return self.add(x,self.neg(y))
    def rawmul(self,x,y):
        p=self.p;n=self.n;r=[0]*(2*n-1)
        for i,a in enumerate(self.ds[x]):
            for j,b in enumerate(self.ds[y]):r[i+j]=(r[i+j]+a*b)%p
        for i in range(2*n-2,n-1,-1):
            c=r[i]
            for j in range(n):r[i-n+j]=(r[i-n+j]-c*self.mod[j])%p
        return self.enc(r[:n])
    def mul(self,x,y):return self.exp[self.log[x]+self.log[y]] if x and y else 0
    def pow(self,x,e):return self.exp[self.log[x]*e%(self.Q-1)] if x else int(e==0)
    def div(self,x,y):
        assert y
        return self.exp[(self.log[x]-self.log[y])%(self.Q-1)] if x else 0
    def trim(self,a):
        a=list(a)
        while a and not a[-1]:a.pop()
        return a
    def pa(self,a,b):return self.trim([self.add(a[i] if i<len(a) else 0,b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
    def scale(self,a,s):return self.trim([self.mul(x,s) for x in a])
    def pm(self,a,b):
        if not a or not b:return []
        r=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):r[i+j]=self.add(r[i+j],self.mul(x,y))
        return self.trim(r)
    def prod(self,*fs):
        r=[1]
        for f in fs:r=self.pm(r,f)
        return r
    def pd(self,a):return self.trim([self.mul(i%self.p,x) for i,x in enumerate(a) if i])
    def rem(self,a,b):
        a=self.trim(a);b=self.trim(b);assert b
        while len(a)>=len(b):
            k=len(a)-len(b);c=self.div(a[-1],b[-1])
            for j,v in enumerate(b):a[k+j]=self.sub(a[k+j],self.mul(c,v))
            a=self.trim(a)
        return a
    def gcd(self,a,b):
        while b:a,b=b,self.rem(a,b)
        return self.scale(a,self.div(1,a[-1])) if a else []
    def total(self,terms):
        z=0
        for t in terms:z=self.add(z,t)
        return z

def check7():
    L=Field(7,[5,0,3,0,1]);alpha=7;beta=L.pow(alpha,7)
    assert L.pow(alpha,49)==L.neg(alpha) and L.pow(beta,7)==L.neg(alpha)
    E=[x for x in range(L.Q) if L.pow(x,49)==x];assert len(E)==49 and alpha not in E
    U={L.div(L.sub(x,alpha),L.add(x,alpha)) for x in E}|{1}
    V={L.div(L.sub(y,beta),L.add(y,beta)) for y in E}|{1}
    assert U==V=={x for x in range(1,L.Q) if L.pow(x,50)==1} and len(U)==50
    a,b=49,621
    T={}
    for i,j,c in [(0,0,a),(3,1,b)]:
        for k in range(4):
            T[i,j]=c;i,j,c=5-j,i,L.pow(c,7)
    assert len(T)==8 and all(T[5-j,i]==L.pow(c,7) for (i,j),c in T.items())
    assert all(T[i,j] for i,j in [(0,0),(0,5),(5,0),(5,5)])
    powers={u:[L.pow(u,i) for i in range(6)] for u in U}
    assert all(L.total(L.mul(c,L.mul(powers[u][i],powers[v][j])) for (i,j),c in T.items()) for u in U for v in U)
    A=[0]*5+[L.pow(a,49)];B=[0,0,0,L.pow(b,7),L.pow(b,49),L.pow(a,343)]
    C=[L.pow(a,7),b,L.pow(b,343)];D=[a]
    disc=[]
    for k,fs in [(1,[B,B,C,C]),(-4,[A,C,C,C]),(-4,[B,B,B,D]),(-27,[A,A,D,D]),(18,[A,B,C,D])]:
        disc=L.pa(disc,L.scale(L.prod(*fs),k%7))
    assert disc[:5]==[0]*5 and disc[5] and len(disc)==16
    reduced=disc[5:];assert reduced==[151,1676,1803,1479,627,6,2321,1171,753,1368,151]
    assert L.gcd(reduced,L.pd(reduced))==[1]
    print('q7: 2500 literal point checks PASS; reduced discriminant',reduced,'squarefree PASS')

def check9():
    E=Field(3,[2,1,0,0,1]);d=42;c=[3,31,53,68,61,39]
    assert d and E.pow(d,9)==d and c[0] and c[5]
    assert all(E.pow(c[i],9)==c[5-i] for i in range(6))
    T={(0,0):1,(5,5):d};T.update({(i,5-i):c[i] for i in range(6)})
    pw={x:[E.pow(x,i) for i in range(6)] for x in range(E.Q)};pw[E.Q]=[0]*5+[1]
    assert all(E.total(E.mul(z,E.mul(pw[x][i],pw[y][j])) for (i,j),z in T.items()) for x in pw for y in pw)
    disc=E.pm(c,c);disc[5]=E.sub(disc[5],E.mul(4%3,d))
    assert disc==[9,20,62,47,68,43,53,26,32,59,33]
    assert len(disc)==11 and disc[0] and E.gcd(disc,E.pd(disc))==[1]
    print('q9: 6724 literal projective point checks PASS; discriminant',disc,'squarefree PASS')

def check11():
    E=Field(11,[1,0,1]);d=10;c=[11,0,3,0,110]
    assert d and E.pow(d,11)==d and c[0] and c[4]
    assert all(E.pow(c[i],11)==c[4-i] for i in range(5))
    T={(0,0):1,(4,4):d};T.update({(i,4-i):c[i] for i in range(5)})
    pw={x:[E.pow(x,i) for i in range(5)] for x in range(E.Q)};pw[E.Q]=[0]*4+[1]
    assert all(E.total(E.mul(z,E.mul(pw[x][i],pw[y][j])) for (i,j),z in T.items()) for x in pw for y in pw)
    disc=E.pm(c,c);disc[4]=E.sub(disc[4],E.mul(4,d))
    assert disc==[10,0,66,0,4,0,55,0,10] and E.gcd(disc,E.pd(disc))==[1]
    assert E.pa(E.pm(disc,[10,0,66,0,1]),E.pm(E.pd(disc),[0,1,0,88,0,4]))==[1]
    print('q11: 14884 literal projective point checks PASS; discriminant',disc,'squarefree PASS')
if __name__=='__main__':
    check7();check9();check11()

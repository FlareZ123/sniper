#!/usr/bin/env python3
"""Independent PGL2 closed-point permutation census, including wild characteristic.
Directly substitutes every projective 2x2 matrix in every irreducible binary
form of bounded degree, then compares actual cycle products to the quotient formula.
"""
from itertools import product
from pencil_count71 import fixed_series, geometric, classes

class Field:
    def __init__(self,q):
        self.q=q
        self.add=lambda a,b:a^b if q==4 else (a+b)%q
        self.neg=lambda a:a if q==4 else (-a)%q
        def mul(a,b):
            if q!=4:return a*b%q
            c=0
            while b:
                if b&1:c^=a
                b>>=1;a<<=1
                if a&4:a^=7
            return c
        self.mul=mul
        self.inv={a:next(b for b in range(1,q) if mul(a,b)==1) for a in range(1,q)}
    def norm(self,v):
        a=next(x for x in reversed(v) if x)
        return tuple(self.mul(x,self.inv[a]) for x in v)
    def pmul(self,a,b):
        v=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):v[i+j]=self.add(v[i+j],self.mul(x,y))
        return v
    def divisible(self,a,b):
        r=list(a)
        for i in range(len(a)-len(b),-1,-1):
            x=r[i+len(b)-1]
            for j,y in enumerate(b):r[i+j]=self.add(r[i+j],self.neg(self.mul(x,y)))
        return not any(r)
    def irreducibles(self,D):
        L={}
        for d in range(1,D+1):
            L[d]=[a+(1,) for a in product(range(self.q),repeat=d)
                  if all(not self.divisible(a+(1,),b) for j in range(1,d//2+1) for b in L[j])]
        L[1].append((1,0))  # infinity
        return L
    def matrices(self):
        return sorted({self.norm((a,b,c,d)) for a,b,c,d in product(range(self.q),repeat=4)
                       if self.mul(a,d)!=self.mul(b,c)})
    def mmul(self,M,N):
        a,b,c,d=M;e,f,g,h=N
        return self.norm((self.add(self.mul(a,e),self.mul(b,g)),self.add(self.mul(a,f),self.mul(b,h)),
                          self.add(self.mul(c,e),self.mul(d,g)),self.add(self.mul(c,f),self.mul(d,h))))
    def order(self,M):
        I=(1,0,0,1);N=M;m=1
        while N!=I:N=self.mmul(M,N);m+=1
        return m
    def substitution(self,M,d):
        a,b,c,e=M; A=[1];B=[1]; AP=[A];BP=[B]
        for j in range(d):
            A=self.pmul(A,(b,a));B=self.pmul(B,(e,c));AP.append(A);BP.append(B)
        return [self.pmul(AP[j],BP[d-j]) for j in range(d+1)]
    def act(self,v,T):
        w=[0]*len(v)
        for x,V in zip(v,T):
            for j,y in enumerate(V):w[j]=self.add(w[j],self.mul(x,y))
        return self.norm(w)

def check(q,D):
    f=Field(q);L=f.irreducibles(D);G=f.matrices();assert len(G)==q*(q*q-1)
    weights={}
    for M in G:
        m=f.order(M); fixed=sum(f.act(v,f.substitution(M,1))==v for v in L[1]);
        B=() if m==1 else (1,) if fixed==1 else (1,1) if fixed==2 else (2,)
        weights[m,B]=weights.get((m,B),0)+1
        a=[1]+[0]*(2*D)
        for d,points in L.items():
            T=f.substitution(M,d);unseen=set(points)
            while unseen:
                v=unseen.pop();w=f.act(v,T);l=1
                while w!=v:
                    assert w in unseen;unseen.remove(w);w=f.act(w,T);l+=1
                for j in range(1,D//(d*l)+1):geometric(a,2*d*l*j)
        assert a==fixed_series(q,m,B,2*D,regular_only=True),(q,M,m,B,a)
    assert weights=={(m,B):w for w,m,B in classes(q)}
    print(q,D,'group elements',len(G),'closed points',sum(map(len,L.values())),'all quotient cycle products passed')

if __name__=='__main__':
    for q,D in [(2,8),(3,6),(4,5),(5,5),(7,4)]:check(q,D)

"""Exact rational positive-completion extension for binary rank-two scaling.
S(n,p,r) enforces r=n*p with observations 1 and 2 only.
Independently checks every observation, positivity, and algebraic identities.
"""
from fractions import Fraction as F
from random import Random
from collections import Counter

def dot(p,q):return p[0]*q[0]+p[1]*q[1]
def smul(n,p):return tuple(n*x for x in p)
def add(p,q):return tuple(x+y for x,y in zip(p,q))
def det(p,q):return p[0]*q[1]-p[1]*q[0]
def solve(q1,q2,a,b):
    d=det(q1,q2);assert d
    p=((a*q2[1]-b*q1[1])/d,(b*q1[0]-a*q2[0])/d)
    assert min(p)>0 and dot(p,q1)==a and dot(p,q2)==b
    return p

class Matrix:
    def __init__(self):self.R={};self.C={};self.O={};self.n=0;self.gates=0
    def row(self,p):self.n+=1;self.R[self.n]=tuple(map(F,p));assert min(p)>0;return self.n
    def col(self,q):self.n+=1;self.C[self.n]=tuple(map(F,q));assert min(q)>0;return self.n
    def obs(self,i,j,v):
        assert v in (1,2) and dot(self.R[i],self.C[j])==v,(i,j,v)
        assert (i,j) not in self.O or self.O[i,j]==v
        self.O[i,j]=v
    def qnorm(self,p,t):return (t/p[0],(1-t)/p[1])
    def two(self,p,r,k):
        assert k in (1,2)
        P=self.R[p];q1=self.qnorm(P,F(1,8));q2=self.qnorm(P,F(7,8))
        i,j=self.col(q1),self.col(q2);h=self.row(solve(q1,q2,1,2))
        self.obs(p,i,1);self.obs(p,j,1);self.obs(h,i,1);self.obs(h,j,2)
        self.obs(r,i,k);self.obs(r,j,k)
    def three(self,p,r):
        P=self.R[p];e=F(1,12)
        Q=[self.qnorm(P,t) for t in (e,1-e*e,1-e)]
        J=[self.col(q) for q in Q]
        for j in J:self.obs(p,j,1)
        h=self.row(solve(Q[1],Q[2],1,2));self.obs(h,J[1],1);self.obs(h,J[2],2)
        K=[]
        for idx in (1,2):
            h1=self.row(solve(Q[0],Q[idx],2,1));h2=self.row(solve(Q[0],Q[idx],1,2))
            self.obs(h1,J[0],2);self.obs(h1,J[idx],1)
            self.obs(h2,J[0],1);self.obs(h2,J[idx],2)
            q=smul(F(1,3),add(Q[0],Q[idx]));k=self.col(q);K.append(k)
            self.obs(h1,k,1);self.obs(h2,k,1);self.obs(r,k,2)
            assert dot(P,q)==F(2,3) and det(self.R[h1],self.R[h2])
        assert det(self.C[K[0]],self.C[K[1]])
    def vector_add(self,u,v,w):
        U,V=self.R[u],self.R[v]
        assert self.R[w]==add(U,V)
        rho=[V[i]/U[i] for i in (0,1)]
        assert min(rho)<1 and max(rho)>2
        cols=[]
        for a in (1,2):
            t=(F(a)-rho[1])/(rho[0]-rho[1]);assert 0<t<1
            q=self.qnorm(U,t);j=self.col(q);cols.append(j)
            self.obs(u,j,1);self.obs(v,j,a)
        self.obs(w,cols[0],2)
        s=self.row(smul(F(1,3),self.R[w]));self.three(s,w);self.obs(s,cols[1],1)
    def collinear_add(self,p,ap,bp,r,a,b):
        assert 0<a<b and self.R[ap]==smul(a,self.R[p]) and self.R[bp]==smul(b,self.R[p])
        assert self.R[r]==smul(a+b,self.R[p])
        P=self.R[p];e=min(F(a),F(b-a))/2
        h=self.row((4*(a+b)*P[0],e*P[1]));t=self.row(add(self.R[ap],self.R[h]))
        w=self.row(add(self.R[bp],self.R[t]))
        self.vector_add(ap,h,t);self.vector_add(bp,t,w);self.vector_add(r,h,w)
    def scale(self,n,p,r):
        assert n>=1 and self.R[r]==smul(n,self.R[p])
        self.gates+=1
        if n<=2:self.two(p,r,n);return
        if n==3:self.three(p,r);return
        if n%2==0:
            mid=self.row(smul(n//2,self.R[p]));self.scale(n//2,p,mid);self.two(mid,r,2);return
        b=n-1;mid=self.row(smul(b,self.R[p]));self.scale(b,p,mid)
        self.collinear_add(p,p,mid,r,1,b)
    def replace(self,i,j,v):
        v=F(v);assert v>0 and dot(self.R[i],self.C[j])==v
        if v in (1,2):self.obs(i,j,int(v));return
        a,b=v.numerator,v.denominator
        h=self.row(smul(b,self.R[i]));p=self.row(smul(F(b,a),self.R[i]))
        self.scale(b,i,h);self.scale(a,p,h);self.obs(p,j,1)
    def verify(self):
        assert all(min(p)>0 for p in self.R.values())
        assert all(min(q)>0 for q in self.C.values())
        assert all(dot(self.R[i],self.C[j])==v and v in (1,2) for (i,j),v in self.O.items())
        return len(self.R),len(self.C),len(self.O),self.gates

def split(M):
    """Split every observation endpoint; equality chains yield degree <=5."""
    N=Matrix();R={i:[] for i in M.R};C={j:[] for j in M.C}
    for (i,j),v in M.O.items():
        ii=N.row(M.R[i]);jj=N.col(M.C[j]);R[i].append(ii);C[j].append(jj);N.obs(ii,jj,v)
    for L in R.values():
        for i,k in zip(L,L[1:]):N.two(i,k,1)
    for L in C.values():
        for j,k in zip(L,L[1:]):
            Q=N.C[j];p1=N.qnorm(Q,F(1,8));p2=N.qnorm(Q,F(7,8))
            i,l=N.row(p1),N.row(p2);h=N.col(solve(p1,p2,1,2))
            N.obs(i,j,1);N.obs(l,j,1);N.obs(i,k,1);N.obs(l,k,1);N.obs(i,h,1);N.obs(l,h,2)
    dr=Counter(i for i,j in N.O);dc=Counter(j for i,j in N.O)
    assert max(dr.values(),default=0)<=5 and max(dc.values(),default=0)<=5
    return N

def run():
    rng=Random(20261204);sums=[0]*4
    for n in list(range(1,34))+[47,63,64,127,16305,16306,10**18+3,2**128-1]:
        M=Matrix();p=M.row((F(rng.randint(1,13),rng.randint(1,7)),F(rng.randint(1,13),rng.randint(1,7))))
        r=M.row(smul(n,M.R[p]));M.scale(n,p,r)
        z=M.verify();sums=[x+y for x,y in zip(sums,z)]
    print('integer scalings:',41,'rows, columns, observations, recursive gates:',sums)
    sums=[0]*4;ss=[0]*4
    for _ in range(40):
        M=Matrix();p=M.row((F(rng.randint(1,7),rng.randint(1,7)),F(rng.randint(1,7),rng.randint(1,7))))
        v=F(rng.randint(1,30),rng.randint(1,30));q=M.col(smul(v,M.qnorm(M.R[p],F(1,3))))
        M.replace(p,q,v);z=M.verify();sums=[x+y for x,y in zip(sums,z)]
        N=split(M);z=N.verify();ss=[x+y for x,y in zip(ss,z)]
    print('rational observation replacements:',40,'rows, columns, observations, gates:',sums)
    print('split bounded-degree instances:',40,'rows, columns, observations, gates:',ss)
if __name__=='__main__':run()

#!/usr/bin/env python3
"""Exact bounded-degree wild-ramification lift search (Agent 95).
For the constant-h affine scalar template, normalize h=1. A primitive
threshold a/e has 3|e, 1<=a<e, gcd(a,e)=1. See analytic manuscript for
the residue filter and proof that each digit layer is a linear system.
All arithmetic exact; a cap is UNKNOWN, never an exclusion.
"""
from itertools import product
from math import gcd
from collections import Counter
import argparse

def norm(a):
    a=[x%3 for x in a]
    while a and not a[-1]: a.pop()
    return tuple(a)
def add(*ps):
    d=max(map(len,ps),default=0); a=[0]*d
    for p in ps:
        for i,x in enumerate(p): a[i]+=x
    return norm(a)
def neg(p):return norm(-x for x in p)
def sc(p,c):return norm(c*x for x in p)
def mul(*ps):
    a=(1,)
    for p in ps:
        if not a or not p:return ()
        c=[0]*(len(a)+len(p)-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(p):c[i+j]+=x*y
        a=norm(c)
    return a
def sq(p):return mul(p,p)
def shift(p,k):return (0,)*k+p if p else ()
def co(p,i):return p[i] if i<len(p) else 0
def deg(p):return len(p)-1
ONE=(1,)

def residue(R,S,Z):
    rr,ss,zz=sq(R),sq(S),sq(Z)
    G=add(ONE,ss,neg(rr))
    return add(mul(G,add(zz,ss,neg(mul(rr,ss)))),sq(add(rr,ONE)))

def solve_linear(cols,rhs):
    # columns as vectors, return particular solution and kernel basis, or None
    n=len(cols); m=len(rhs)
    a=[[cols[j][i]%3 for j in range(n)]+[rhs[i]%3] for i in range(m)]
    piv=[];k=0
    for j in range(n):
        i=next((i for i in range(k,m) if a[i][j]),None)
        if i is None:continue
        a[i],a[k]=a[k],a[i]
        if a[k][j]==2:a[k]=[(2*x)%3 for x in a[k]]
        for i in range(m):
            if i!=k and a[i][j]:
                c=a[i][j];a[i]=[(x-c*y)%3 for x,y in zip(a[i],a[k])]
        piv.append(j);k+=1
    if any(row[-1] and not any(row[:-1]) for row in a):return None
    sol=[0]*n
    for i,j in enumerate(piv):sol[j]=a[i][-1]
    basis=[]
    for j in range(n):
        if j in piv:continue
        v=[0]*n;v[j]=1
        for i,p in enumerate(piv):v[p]=-a[i][j]%3
        basis.append(v)
    return sol,basis

def all_solutions(sol):
    x,bs=sol
    for coefs in product(range(3),repeat=len(bs)):
        yield [(a+sum(c*b[i] for c,b in zip(coefs,bs)))%3 for i,a in enumerate(x)]

class Search:
    def __init__(self,d,e,a,K,cap=1000000):
        self.bounds=(d,)*4 if isinstance(d,int) else tuple(d)
        d=max(self.bounds)
        self.d=d;self.e=e;self.a=a;self.K=K;self.cap=cap
        self.ks=[(-a*i)%e for i in range(6*d+1)]
        self.carry=[[3 if self.ks[i]+self.ks[j]>=e else 1 for j in range(6*d+1-i)] for i in range(6*d+1)]
        self.nodes=Counter();self.cons=Counter();self.solutions=Counter();self.witness=None
    def m(self,k):return min(3*k,self.e+k)
    def pmod(self,p,P):return [x%P for x in p]
    def mul(self,p,q,P):
        if not p or not q:return []
        c=[0]*(len(p)+len(q)-1)
        for i,x in enumerate(p):
            if x:
                cr=self.carry[i]
                for j,y in enumerate(q):
                    if y:c[i+j]+=x*y*cr[j]
        return self.pmod(c,P)
    def plus(self,*ps,P):
        c=[0]*max(map(len,ps),default=0)
        for p in ps:
            for i,x in enumerate(p):c[i]+=x
        return self.pmod(c,P)
    def scale(self,p,c,P):return [x*c%P for x in p]
    def powers(self,p,P):
        p2=self.mul(p,p,P);p3=self.mul(p2,p,P);p5=self.mul(p3,p2,P);p6=self.mul(p3,p3,P)
        return p3,p5,p6
    def eval(self,ps,P):
        r,s,g,z=ps
        r3,r5,r6=self.powers(r,P);s3,s5,s6=self.powers(s,P)
        g2=self.mul(g,g,P);z2=self.mul(z,z,P);g3=self.mul(g2,g,P);gz=self.mul(g,z,P);gz2=self.mul(g,z2,P)
        F=self.plus(self.scale(s6,8,P),self.scale(r6,-8,P),g3,self.scale(gz2,3,P),P=P)
        deriv=(self.scale(r5,-48,P),self.scale(s5,48,P),self.scale(self.plus(g2,z2,P=P),3,P),self.scale(gz,6,P))
        cube=(self.scale(r3,-160,P),self.scale(s3,160,P),[1],[])
        return F,deriv,cube
    def coeff_shift(self,p,i,q,j,P):
        # coefficient j in p * (q times monomial at i)
        b=j-i
        return p[b]*q*self.carry[b][i]%P if 0<=b<len(p) else 0
    def rec(self,ps,k):
        self.nodes[k]+=1
        if sum(self.nodes.values())>self.cap:raise RuntimeError('node cap')
        e=self.e;d=self.d;lo=self.m(k);hi=self.m(k+1);P=3**((hi+e-1)//e)
        F,deriv,cube=self.eval(ps,P)
        # all nonlinear coefficients of F must vanish mod pi^lo
        rows=[];rhs=[]
        for i in range(2,6*d+1):
            val0=self.ks[i];n=max(0,(lo-val0+e-1)//e);den=3**n
            v=F[i] if i<len(F) else 0
            if v%den:return False
            if val0+e*n<hi:
                rows.append((i,den));rhs.append(-v//den%3)
        # one digit for each variable/exponent in layer k
        q=3**(k//e)
        cols=[];keys=[]
        for u in range(4):
            for i in range(self.bounds[u]+1):
                if self.ks[i]!=k%e:continue
                keys.append((u,i))
                # cube delta^3 has extra pi carry from 3*ks[i]
                qc=q**3*3**((3*self.ks[i])//e)
                col=[]
                for j,den in rows:
                    v=(self.coeff_shift(deriv[u],i,q,j,P)+self.coeff_shift(cube[u],3*i,qc,j,P))%P
                    if v%den:raise AssertionError((k,u,i,j,v,den))
                    col.append(v//den%3)
                cols.append(col)
        sol=solve_linear(cols,rhs)
        if sol is None:return False
        self.cons[k]+=1;self.solutions[k]+=3**len(sol[1])
        for soln in all_solutions(sol):
            new=[p.copy() for p in ps]
            for (u,i),digit in zip(keys,soln):new[u][i]+=q*digit
            if k>=self.K:
                self.witness=new;return True
            if self.rec(new,k+1):return True
        return False
    def run(self):
        d,e,a=self.d,self.e,self.a;j=(-pow(a,-1,3))%3
        cnt=0;tails=[list(product(range(3),repeat=b//e)) for b in self.bounds]
        for rt,st in product(tails[0],tails[1]):
            R=norm((0,)+rt);S=norm((1,)+st);G=add(ONE,sq(S),neg(sq(R)))
            if deg(G)>self.bounds[2]//e:continue
            # r sign symmetry
            if R and next(x for x in R if x)!=1:continue
            for zt in tails[3]:
                Z=norm((0,)+zt)
                if Z and next(x for x in Z if x)!=1:continue
                if not(R or S!=ONE or Z):continue
                M=residue(R,S,Z)
                if not M:raise AssertionError('zero M')
                if any(c and i%3!=j for i,c in enumerate(M)):continue
                cnt+=1
                ps=[]
                for p in (R,S,G,Z):
                    p0=[0]*(d+1)
                    for i,x in enumerate(p):p0[i*e]=x
                    ps.append(p0)
                if self.rec(ps,1):
                    print('SURVIVES',self.bounds,e,a,'K',self.K,'base',R,S,G,Z,'nodes',dict(self.nodes),flush=True)
                    return True
        print('EXCLUDED',self.bounds,e,a,'K',self.K,'bases',cnt,'nodes',dict(self.nodes),'consistent',dict(self.cons),'solutions',dict(self.solutions),flush=True)
        return False

if __name__ == '__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('n',type=int,nargs='?',default=3,help='max degree of r,s')
    ap.add_argument('--depth',type=int,default=6,help='last input digit layer')
    ap.add_argument('--cap',type=int,default=1000000,help='node cap per case')
    args=ap.parse_args()
    n=args.n
    assert n>=1 and args.depth>=1 and args.cap>=1
    status=Counter()
    for m in range(2*n,3*n+1):
        bounds=(n,n,min(m,6*n-2*m),m)
        for e in range(3,max(bounds)+1,3):
            for a in range(1,e):
                if gcd(a,e)!=1:continue
                search=Search(bounds,e,a,args.depth,args.cap)
                try:
                    surviving=search.run()
                    status['survives' if surviving else 'excluded']+=1
                    if surviving:print('digit witness',search.witness,flush=True)
                except RuntimeError as err:
                    status['unknown']+=1
                    print('UNKNOWN',bounds,e,a,err,dict(search.nodes),flush=True)
    print('CASE TOTALS',dict(status),flush=True)

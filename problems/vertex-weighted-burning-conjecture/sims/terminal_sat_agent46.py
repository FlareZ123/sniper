#!/usr/bin/env python3
import argparse, functools, itertools, time
from pathlib import Path
class CNF:
    def __init__(self):
        self.n=1; self.clauses=[(1,)]; self.gates={}
    def var(self):
        self.n+=1; return self.n
    def clause(self,*a):
        s=set(a)
        if 1 in s or any(-x in s for x in s): return
        s.discard(-1)
        self.clauses.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
    def And(self,*a):
        s=set(a)
        if -1 in s or any(-x in s for x in s):return -1
        s.discard(1)
        if not s:return 1
        if len(s)==1:return next(iter(s))
        key=tuple(sorted(s,key=lambda x:(abs(x),x)))
        if key in self.gates:return self.gates[key]
        v=self.var();self.gates[key]=v
        for x in key:self.clause(-v,x)
        self.clause(v,*(-x for x in key))
        return v
    def Or(self,*a):return -self.And(*(-x for x in a))
    def ite(self,c,a,b):
        if c==1:return a
        if c==-1:return b
        if a==b:return a
        if a==1:return self.Or(c,b)
        if a==-1:return self.And(-c,b)
        if b==1:return self.Or(-c,a)
        if b==-1:return self.And(c,a)
        return self.Or(self.And(c,a),self.And(-c,b))
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.clauses),file=f)
            for c in self.clauses:print(*c,0,file=f)
class Solver:
    def __init__(self,k,known):
        self.k=k;self.M=k*k-1;self.S=self.M+k;self.N=1<<k;self.known=known;self.cnf=CNF()
        cut=[-1]*(self.S+1);cut[0]=cut[self.M]=cut[self.S]=1
        for i in range(1,self.M):cut[i]=self.cnf.var()
        self.cut=[cut,cut[::-1]]
        self.cap=[0]*self.N
        for z in range(1,self.N):
            m=z.bit_count()
            self.cap[z]=max([m*m if m<=known else 0]+[self.cap[z^(1<<r)]+r+1 for r in range(k) if z>>r&1])
    @functools.lru_cache(None)
    def prev(self,z,r,x,rev):
        if x<=1:return -1
        c=self.cut[rev];p=x-1;v=c[p];g=self.cnf
        if v==-1:return self.prev(z,r,p,rev)
        f=self.A(z,max(0,p-r-1),rev);terms=[]
        for i in range(p-1,max(0,p-r)-1,-1):
            if i<p-1:f=g.ite(c[i+1],self.A(z,max(0,i-r),rev),f)
            terms.append(g.And(c[i],f))
        out=g.Or(*terms)
        return out if v==1 else g.ite(v,out,self.prev(z,r,p,rev))
    @functools.lru_cache(None)
    def A(self,z,x,rev=0):
        if x<=self.cap[z]:return 1
        c=self.cut[rev];v=c[x];g=self.cnf
        if v==-1:return self.A(z,x-1,rev)
        if z==0:return g.And(-v,self.A(0,x-1,rev))
        terms=[]
        for r in range(self.k-1,-1,-1):
            if z>>r&1:
                zz=z^(1<<r);terms.append(self.A(zz,max(0,x-r-1),rev));terms.append(self.prev(zz,r,x,rev))
        out=g.Or(*terms)
        if v==1:return out
        return g.ite(v,out,self.A(z,x-1,rev))
    def peel(self):
        g=self.cnf;before=len(g.clauses)
        for t in range(1,self.k):
            j=self.k-t
            if j>self.known:continue
            top=(self.N-1)^((1<<j)-1);th=self.S-j*j+1
            A=top
            while True:
                C=top^A
                for x in range(self.S+1):
                    if self.cut[0][x]==-1:continue
                    l=g.And(self.cut[0][x],self.A(A,x,0))
                    if l==-1:continue
                    for u in range(max(1,th-x),self.S+1):
                        if self.cut[1][u]==-1:continue
                        g.clause(-l,-self.cut[1][u],-self.A(C,u-1,1))
                if A==0:break
                A=(A-1)&top
        print('peeling added',len(g.clauses)-before,'clauses including gates',flush=True)
    def solvefile(self,path,peel=False):
        g=self.cnf
        out=self.A(self.N-1,self.S,0);g.clause(-out)
        if peel:self.peel()
        print('states',self.A.cache_info(),'prev',self.prev.cache_info(),flush=True)
        print('variables',g.n,'clauses',len(g.clauses),'goal',out,flush=True)
        g.write(path)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('known',type=int);p.add_argument('output');p.add_argument('--peel',action='store_true');a=p.parse_args()
    Solver(a.k,a.known).solvefile(a.output,a.peel)

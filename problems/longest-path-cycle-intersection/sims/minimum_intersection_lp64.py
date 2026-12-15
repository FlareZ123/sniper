#!/usr/bin/env python3
"""Minimum-intersection / endpoint constraints and exact LP certificates.
SciPy only discovers dual multipliers. Each infeasibility and finite integer
bound is checked exactly; no floating verdict can prune a branch.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import lcm
from functools import lru_cache
from itertools import product,combinations
from multiprocessing import Pool
import json,sys,time
import numpy as np
from scipy.optimize import linprog
from uniform_connector101 import setup,ed,orbits,solve
from window_separator_agent64 import allpaths

class LP:
    def __init__(self,n,rows=()):self.n=n;self.rows=list(rows);self.cert=[]
    def add(self,a,b):
        a=tuple(int(x) for x in a);assert len(a)==self.n
        self.rows.append((a,int(b)))
    def copy(self,extra=0):return LP(self.n+extra,((a+(0,)*extra,b) for a,b in self.rows))
    def matrix(self):
        self.rows=list(dict.fromkeys(self.rows));return np.array([a for a,b in self.rows],dtype=float),np.array([b for a,b in self.rows],dtype=float)
    def validate(self,dual,target,strict):
        for limit in (100,10000,1000000,100000000):
            y=[(i,Fraction(float(v)).limit_denominator(limit)) for i,v in enumerate(dual) if abs(v)>1e-10]
            if any(v<0 for i,v in y):continue
            if tuple(sum(v*self.rows[i][0][j] for i,v in y) for j in range(self.n))!=tuple(target):continue
            bound=sum(v*self.rows[i][1] for i,v in y)
            if strict and not bound<0:continue
            den=lcm(*(v.denominator for i,v in y));nums=[(i,int(den*v)) for i,v in y]
            assert all(v>=0 for i,v in nums)
            assert tuple(sum(v*self.rows[i][0][j] for i,v in nums) for j in range(self.n))==tuple(den*x for x in target)
            assert sum(v*self.rows[i][1] for i,v in nums)==bound*den
            return bound, (den,nums)
        return None
    def impossible(self):
        A,b=self.matrix();res=linprog(np.zeros(self.n),A_ub=A,b_ub=b,bounds=(None,None),method='highs')
        if res.status!=2:return False
        A1=np.column_stack([A,-np.ones(len(A))]);c=np.zeros(self.n+1);c[-1]=1
        r=linprog(c,A_ub=A1,b_ub=b,bounds=[(None,None)]*self.n+[(0,None)],method='highs')
        if not r.success or r.fun<=1e-9:return False
        result=self.validate(-r.ineqlin.marginals,(0,)*self.n,True)
        if result is None:return False
        self.cert.append(('infeasible',result[1]));return True
    def upper(self,target):
        A,b=self.matrix();r=linprog(-np.array(target,dtype=float),A_ub=A,b_ub=b,bounds=(None,None),method='highs')
        if not r.success:return None
        result=self.validate(-r.ineqlin.marginals,target,False)
        if result is None:return None
        val,cert=result;self.cert.append(('upper',tuple(target),cert));return val.numerator//val.denominator

class Model:
    def __init__(self,q):
        self.q=tuple(q);self.n=len(q);self.k=self.n+1
        self.es,self.r,self.b,self.rm,self.bm,self.dm,self.hm,_,self.cy,self.allowed=setup(self.q)
        self.m=len(self.es);self.N=self.m+2;self.paths=allpaths(self.n,self.es)
        self.rs=self.rm&~self.dm;self.bs=self.bm&~self.dm
        self.stats=Counter();self.log=[]
    def mask(self,mask,N=None):return tuple((mask>>i)&1 for i in range(self.m))+(0,)*((self.N if N is None else N)-self.m)
    @staticmethod
    def addvec(*args):return tuple(map(sum,zip(*args)))
    @staticmethod
    def scale(a,k):return tuple(k*x for x in a)
    def unit(self,i,N=None):return tuple(int(j==i) for j in range(self.N if N is None else N))
    def base(self,F,C,gates=True,endpoints=True):
        m,N,n,k=self.m,self.N,self.n,self.k
        LP0=LP(N);R=self.mask(self.rm);A=self.unit(m);B=self.unit(m+1);W=self.unit(F);S=self.addvec(A,B)
        plus=self.addvec;neg=lambda a:self.scale(a,-1)
        for cyc in sorted(self.cy):
            v=plus(self.mask(cyc),neg(R));LP0.add(v,0)
            d=n-cyc.bit_count()
            if gates and d>0:
                for color in ([self.rs] if not cyc>>F&1 else ([self.rs,self.bs] if self.dm>>F&1 else [self.bs])):
                    I=self.mask(cyc&color);s=(cyc&color).bit_count()
                    LP0.add(plus(self.scale(v,d),neg(I)),-d-s)
        for h in self.hm:LP0.add(plus(R,neg(self.mask(h))),0)
        LP0.add(neg(R),-2*k)
        for i in range(m):
            if i!=F or self.dm>>F&1:LP0.add(neg(self.unit(i)),-1)
            if i not in C and i!=F:LP0.add(self.unit(i),1)
            if self.dm>>i&1:LP0.add(plus(self.scale(self.unit(i),2),neg(R)),0)
        LP0.add(neg(A),0);LP0.add(neg(B),0)
        LP0.add(plus(W,neg(S)),0)
        if F not in C:LP0.add(S,0)
        for color in (self.rs,self.bs):
            if color>>F&1:
                mask=color^(1<<F);LP0.add(neg(plus(self.mask(mask),S)),-(k-n)-mask.bit_count())
            else:LP0.add(neg(self.mask(color)),-(k-n)-color.bit_count())
        if endpoints:
            mandatory=(1<<m)-1
            for h in self.hm:
                if h>>F&1:mandatory &= h
            mandatory &= ~self.dm & ~(1<<F)
            M=self.mask(mandatory);count=mandatory.bit_count()
            for i,T in enumerate((A,B)):
                LP0.add(neg(plus(T,M)),-(k-n+1)-count)
                LP0.add(plus(W,neg(T)),1)
                a=self.es[F][i]
                for j,e in enumerate(self.es):
                    if self.bm>>j&1 and a in e:
                        LP0.add(plus(self.unit(j),neg(T)),1)
        return LP0
    def coordinate(self,L,F,ij,side,gate=True):
        N=L.n+len(ij);X=L.copy(len(ij));R=self.mask(self.rm,N)
        plus=self.addvec;neg=lambda a:self.scale(a,-1)
        frag={};art={}
        for k,i in enumerate(ij):
            h=self.unit(L.n+k,N);w=self.unit(i,N)
            X.add(neg(h),-1)
            if i==F:
                assert side in (0,1);X.add(plus(h,neg(self.unit(self.m+side,N))),0)
                frag[i]=(h,plus(w,neg(h))) if side==0 else (plus(w,neg(h)),h)
                art[i]=(side!=0,side!=1)
            else:
                X.add(plus(h,neg(w)),-1);frag[i]=(h,plus(w,neg(h)));art[i]=(False,False)
        return X,frag,art,R
    def add_connector_row(self,L,F,ij,ab,p,frag,art,R,gate=True):
        N=L.n;plus=self.addvec;neg=lambda a:self.scale(a,-1)
        V=plus(self.mask(p,N),*(frag[i][a] for i,a in zip(ij,ab)),neg(R))
        L.add(V,-1)
        d=self.n-p.bit_count()-1
        if not gate or d<=0:return
        useF=any(art[i][a] for i,a in zip(ij,ab)) or bool(p>>F&1 and not self.dm>>F&1)
        unknown=bool(p>>F&1 and self.dm>>F&1)
        mask=p&self.dm
        mask|=p&((self.rs|self.bs) if unknown else (self.bs if useF else self.rs))
        mask &= ~((1<<F)&~self.dm)
        s=self.mask(mask,N);cnt=mask.bit_count()
        for i,a in zip(ij,ab):
            if i==F:
                if not art[i][a] and (unknown or not useF):s=plus(s,frag[i][a])
            elif unknown or ((self.bs if useF else self.rs)>>i&1):s=plus(s,frag[i][a])
        L.add(plus(self.scale(V,d),neg(s)),-2*d-cnt)
    def chain(self,L,F,i,j,side,gate=True):
        assert i!=j and not self.dm>>i&1 and not self.dm>>j&1
        X,frag,art,R=self.coordinate(L,F,(i,j),side,gate)
        forb=(1<<i)|(1<<j)
        for a,b in product((0,1),repeat=2):
            u,v=self.es[i][a],self.es[j][b]
            for p in ([0] if u==v else sorted(self.paths[ed(u,v)])):
                if p&forb:continue
                self.add_connector_row(X,F,(i,j),(a,b),p,frag,art,R,gate)
        return X
    def branch(self,F,C,mode=0):
        self.stats['branches']+=1
        L=self.base(F,C,gates=mode>=1,endpoints=mode>=2)
        if L.impossible():self.stats['base_reject']+=1;self.log.append((F,C,'base',L.cert));return True
        if mode<3:return False
        left=[i for i in C if self.rs>>i&1];right=[j for j in C if self.bs>>j&1]
        certs=[]
        for i,j in product(left,right):
            for side in ((0,1) if F in (i,j) else (-1,)):
                X=self.chain(L,F,i,j,side,gate=mode>=4)
                self.stats['chain_tests']+=1
                if not X.impossible():return False
                self.stats['chain_rejected']+=1;certs.append((i,j,side,X.cert))
        self.stats['chain_branch_reject']+=1;self.log.append((F,C,'chains',certs));return True

def run_record(rec,mode=2):
    q,old,res=rec;M=Model(q);by=defaultdict(list)
    for F,C in res:by[F].append(M.branch(F,C,mode))
    extra=sum(all(x) for x in by.values());return q,old,extra,dict(M.stats),M.log,[(F,x) for F,x in by.items() if not all(x)]

def work(args):return run_record(*args)
if __name__=='__main__':
    path=sys.argv[1] if len(sys.argv)>1 else 'residuals9.jsonl';mode=int(sys.argv[2]) if len(sys.argv)>2 else 2
    if path=='all':
        records=[]
        for q in orbits(9):
            out,stats,res=solve(q,return_residual=True)
            if res:records.append((q,sum(out.values()),res))
        assert len(records)==161
    else:records=[json.loads(line) for line in open(path)]
    if len(sys.argv)>3:records=records[:int(sys.argv[3])]
    t0=time.time();tot=closed=0;stats=Counter()
    with Pool(3) as pool,open(f'lp64_mode{mode}.jsonl','w',buffering=1) as f:
        for i,(q,old,extra,ss,log,res) in enumerate(pool.imap(work,[(rec,mode) for rec in records]),1):
            tot+=extra;closed+=old+extra==len(q);stats.update(ss);f.write(json.dumps([q,old,extra,ss,log,res])+'\n')
            if i%10==0 or extra:print(i,''.join(map(str,q)),old,extra,'cumulative',tot,closed,round(time.time()-t0,1),flush=True)
    print('additional placements',tot,'additional complete types',closed,'stats',dict(stats),'seconds',round(time.time()-t0,1),flush=True)

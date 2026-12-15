#!/usr/bin/env python3
import argparse, math, os, subprocess, time, collections, json, pathlib
import numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog

def choose(n,k):return math.comb(n,k) if 0<=k<=n else 0

def pref_allowed(e,k):
    p=0
    for i in range(k):
        p+=(e>>i)&1
        if 3*p>i+3:return True
    return False

def fmask(a,k,stars):
    # Earliest E with 2 p_E + p_s <= t. E avoids 1,2.
    p=stars;old=0;out=0
    for i in range(k):
        p+=(a>>i)&1
        cap=(i+3-p)//2
        if cap>old:out|=1<<i;old=cap
    return out

def gmask(a,k,m,r):
    # Earliest E with p_E + 2 p_s <= t, s in lane 2.
    p=1; qs=[0]
    for i in range(k):
        p+=(a>>i)&1
        qs.append(i+3-2*p)
    if min(qs)<0 or m<0:return -1
    last=min(m,r);out=0
    for i in range(k,-1,-1):
        cap=min(last,qs[i]);
        if cap<last and i<k:out|=1<<i
        last=cap
    # m is the min including q(k), so last initial <= q(k).
    assert last==0
    return out

def min_distribution(k,a_count,l,h):
    start=k-2*a_count
    D={(0,start):1}
    for i in range(l):
        E=collections.defaultdict(int)
        for (used,m),w in D.items():
            if used<=h and h-used<=l-i-1:
                q=start+i+1-2*used;E[used,min(m,q)]+=w
            if used<h:
                q=start+i+1-2*(used+1);E[used+1,min(m,q)]+=w
        D=E
    return {m:w for (u,m),w in D.items() if u==h}

def precedes(a,b,k):
    d=0
    for i in range(k):
        d+=((a>>i)&1)-((b>>i)&1)
        if d<0:return False
    return True

class Model:
    def __init__(self,r,k):
        self.r=r;self.k=k;self.n=1<<k;self.all=self.n-1;self.l=3*r-1-k
        assert self.l>=0
        self.wS=np.array([choose(self.l,r-1-a.bit_count()) for a in range(self.n)],dtype=np.int64)
        self.wY=np.array([choose(self.l,r-e.bit_count()) if pref_allowed(e,k) else 0 for e in range(self.n)],dtype=np.int64)
        self.d1=np.full(self.n,-1,np.int32);self.d2=self.d1.copy();self.y=self.d1.copy()
        self.c=[];self.margin=[];self.varnames=[]
        self.ind=[];self.val=[];self.ptr=[0];self.rows=[];self.match=set()
        for m in range(self.n):
            if self.wS[m]:
                self.d1[m]=self.var(('d1',m),int(self.wS[m]));self.d2[m]=self.var(('d2',m),int(self.wS[m]))
            if self.wY[m]:self.y[m]=self.var(('y',m),-int(self.wY[m]))
        for a in range(self.n):
            w=choose(self.l,r-2-a.bit_count())
            if not w:continue
            f=fmask(a,k,2)&self.all
            if self.y[f]>=0:self.c[self.y[f]]+=w
        dist={a:min_distribution(k,a,self.l,r-1-a) for a in range(r) if choose(self.l,r-1-a)}
        for a in range(self.n):
            if not self.wS[a]:continue
            f=fmask(a,k,1)&self.all;fy=self.y[f]
            if fy>=0:self.row([(fy,1),(self.d1[a],-1)],('P1',a,f))
            coef=collections.Counter();sw=0
            for m,w in dist[a.bit_count()].items():
                g=gmask(a,k,m,r);gy=self.y[g] if g>=0 else -1;sw+=w
                if fy<0:
                    if gy>=0:coef[gy]+=w
                elif gy<0 or precedes(f,g,k):coef[fy]+=w
                elif precedes(g,f,k):coef[gy]+=w
                else:
                    # exact expected max, with epigraph auxiliary for incomparable types
                    p=self.var(('p',a,m),0,w)
                    self.row([(fy,1),(p,-1)],('PF',a,m,f));self.row([(gy,1),(p,-1)],('PG',a,m,g));coef[p]+=w
            assert sw==self.wS[a]
            if coef:
                # exact integer coefficients; divide by gcd for conditioning and dual rounding
                g=math.gcd(sw,*coef.values())
                self.row([(j,c//g) for j,c in coef.items()]+[(self.d2[a],-sw//g)],('P2',a))
            self.row([(self.d1[a],1),(self.d2[a],-1)],('cross',a))
        for a in range(self.n):
            nxt=[];v=a&~(a>>1)&(self.all>>1)
            while v:
                b=v&-v;v-=b;nxt.append(a^(b|b<<1))
            if a>>(k-1)&1:nxt.append(a^(1<<(k-1)))
            for b in nxt:
                if self.d1[a]>=0 and self.d1[b]>=0:
                    self.row([(self.d1[a],1),(self.d1[b],-1)],('S1',a,b));self.row([(self.d2[a],1),(self.d2[b],-1)],('S2',a,b))
                if self.y[b]>=0:
                    if self.y[a]>=0:self.row([(self.y[b],1),(self.y[a],-1)],('SY',a,b))
        print('MODEL',r,k,'suffix',self.l,'var',len(self.c),'rows',len(self.rows),'outside mass',sum(self.wY),'star lane',sum(self.wS),'aux',sum(v[0]=='p' for v in self.varnames),flush=True)
    def var(self,name,c,margin=None):
        i=len(self.c);self.varnames.append(name);self.c.append(c);self.margin.append(abs(c) if margin is None else margin);return i
    def row(self,terms,name):
        self.rows.append(name)
        for j,c in terms:
            assert j>=0 and c
            self.ind.append(int(j));self.val.append(int(c))
        self.ptr.append(len(self.ind))
    def addmatches(self,triples):
        n=0
        for e,a,b in triples:
            e,a,b=map(int,(e,a,b))
            key=e,a,b
            if key in self.match:continue
            assert self.y[e]>=0 and self.d1[a]>=0 and self.d2[b]>=0 and not (e&a or e&b or a&b)
            assert (e|a|b).bit_count()>=self.k-1
            self.row([(self.y[e],1),(self.d1[a],-1),(self.d2[b],-1)],('M',e,a,b));self.match.add(key);n+=1
        return n
    def A(self):return sp.csr_matrix((np.array(self.val,dtype=np.float64),np.array(self.ind,dtype=np.int32),np.array(self.ptr,dtype=np.int32)),shape=(len(self.rows),len(self.c)))
    def separate(self,x,top,tol,sep,tmp):
        def arr(ids,fill):
            a=np.full(self.n,fill,dtype=np.float64);m=ids>=0;a[m]=x[ids[m]];return a
        with open(tmp,'wb') as f:
            for a in (arr(self.d1,1e9),arr(self.d2,1e9),arr(self.y,-1.0)):a.tofile(f)
        p=subprocess.run([sep,str(self.r),str(self.k),str(top),str(tol),tmp],capture_output=True,check=True)
        return np.frombuffer(p.stdout,dtype=np.int32).reshape(-1,3),p.stderr.decode().strip()
    def cert(self,res,D,out):
        # Multipliers are for Ax<=0, hence lambda=-marginal>=0.
        lam=np.maximum(0,np.rint(-np.array(res.ineqlin.marginals)*D)).astype(np.int64)
        coeff=np.array(self.c,dtype=np.int64)*D
        # All coefficients are integers and fit in int64 for selected scales.
        A=sp.csr_matrix((np.array(self.val,dtype=np.int64),np.array(self.ind,dtype=np.int32),np.array(self.ptr,dtype=np.int32)),shape=(len(self.rows),len(self.c)))
        coeff+=A.T@lam
        print('CERT',D,'negative',int((coeff<0).sum()),'min',int(coeff.min()),'nonzero',int((lam>0).sum()),flush=True)
        if (coeff<0).any():return False
        data={'r':self.r,'k':self.k,'scale':D,'rows':[[*row,int(v)] for row,v in zip(self.rows,lam) if v]}
        pathlib.Path(out).write_text(json.dumps(data,separators=(',',':'))+'\n')
        print('EXACT PREFIX RESTRICTED UPPER CERT',out,flush=True);return True

def solve(r,k,args):
    m=Model(r,k);c=np.array(m.c,dtype=float);margin=np.array(m.margin,dtype=float)
    cp=c-args.eps*margin
    # Initialize with a few arbitrary cheapest splits using zero d, y=1.
    x=np.zeros(len(c));x[m.y[m.y>=0]]=1
    triples,stats=m.separate(x,args.top,0.5,args.sep,args.tmp)
    print('INIT',m.addmatches(triples),stats,flush=True)
    for it in range(args.iters):
        now=time.monotonic();A=m.A()
        res=linprog(cp,A_ub=A,b_ub=np.zeros(A.shape[0]),bounds=(0,1),method='highs-ipm',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
        if not res.success:raise RuntimeError(res.message)
        print('ITER',it,'rows',A.shape[0],'obj',res.fun,'true',float(c@res.x),'time',time.monotonic()-now,flush=True)
        if res.fun>=-1e-6:
            for D in (100000,10000000,1000000000):
                if m.cert(res,D,args.out):return
            print('ZERO FLOAT BUT NO EXACT CERT',flush=True);return
        triples,stats=m.separate(res.x,args.top,args.tol,args.sep,args.tmp);new=m.addmatches(triples);print('SEPARATE',new,stats,flush=True)
        if not new:
            print('RELAXATION GAP',res.fun,'true',float(c@res.x),flush=True)
            np.savez(args.out+'.npz',x=res.x,c=c,names=np.array([str(t) for t in m.varnames]));return
    print('ITER LIMIT',flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('r',type=int);p.add_argument('k',type=int);p.add_argument('--eps',type=float,default=1e-5);p.add_argument('--iters',type=int,default=40);p.add_argument('--top',type=int,default=8);p.add_argument('--tol',type=float,default=1e-8);p.add_argument('--sep',default='./prefix_sep36');p.add_argument('--tmp',default='sep.bin');p.add_argument('--out',default='cert.json');args=p.parse_args();solve(args.r,args.k,args)

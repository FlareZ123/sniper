#!/usr/bin/env python3
"""Exact necessary triple-state LP for C_2 x F_p. Infeasibility only with checked integer Farkas certificate.
Input rows: b c s d b0 b1 c0 c1 s0 s1 fB fC m fU (as in disjoint18-out.txt).
Requires numpy, scipy. No numerical status alone is used to reject a row.
"""
import argparse, itertools, json, math, sys, time
from functools import lru_cache
from collections import Counter
import numpy as np
from scipy.sparse import csr_matrix, hstack, vstack
from scipy.optimize import linprog
# States of a projected A fiber: (B-mask,C-mask). Masks 1,2 are parity 0,1.
ST=((0,0),(1,0),(2,0),(0,1),(0,2),(3,0),(0,3),(1,2),(2,1))

@lru_cache(None)
def G(p,a,b,u):
    """Pollard upper bound on #pairs from sets of sizes a,b landing in u labels."""
    return min(a*b,min(a,b)*u,a*b-max(k*(min(p,a+b-k)-u) for k in range(min(a,b)+1)))

def sizes(row,p,m0):
    b,c,s,d,b0,b1,c0,c1,s0,s1,fb,fc,m,fu=row
    m1=m-m0
    n=(p-(b+c-fb-fc-m),b0-fb-m0,b1-fb-m1,c0-fc-m1,c1-fc-m0,fb,fc,m0,m1)
    u0=p-s0;u1=p-s1
    u=(p-u0-u1+fu,u0-fu,u1-fu,fu)
    if min(n+u)<0 or sum(n)!=p or sum(u)!=p: return None
    if sum(n[i]*ST[i][0].bit_count() for i in range(9))!=b or sum(n[i]*ST[i][1].bit_count() for i in range(9))!=c: return None
    return n,u,d

def prodmask(x,y):
    return sum(1<<e for e in range(2) if any(x&(1<<i) and y&(1<<(i^e)) for i in range(2)))

def allowed(i,j,k):
    bi,ci=ST[i];bj,cj=ST[j]
    return not k&(prodmask(bi,bj|cj)|prodmask(bj,bi|ci))

def good(e,j,k):
    return (ST[j][1] & (k if not e else ((k&1)<<1)|((k&2)>>1))).bit_count()

class Model:
    def __init__(self,p,n,u,d,mode=1):
        self.p,self.n,self.u,self.d,self.mode=p,n,u,d,mode
        self.vars=[];self.col={};self.eq=[];self.eb=[];self.ineq=[];self.ib=[];self.names=[];self.cover=[]
        self.live=[i for i in range(9) if n[i]]; self.ulive=[k for k in range(4) if u[k]]
        for i in self.live:
            for j in self.live:
                if j<i:continue
                for k in self.ulive:
                    if allowed(i,j,k): self.addvar(('T',i,j,k))
            for k in self.ulive:
                if allowed(i,i,k):self.addvar(('D',i,i,k))
        for i in self.live:
            for j in self.live:
                if i>j:continue
                self.cover.append(len(self.eq))
                self.addeq({self.col['T',i,j,k]:1 for k in self.ulive if ('T',i,j,k) in self.col},n[i]*n[j],f'xy {i} {j}')
        for i in self.live:
            for k in self.ulive:
                self.addeq({self.col['T',min(i,j),max(i,j),k]:1 for j in self.live if ('T',min(i,j),max(i,j),k) in self.col},n[i]*u[k],f'xz {i} {k}')
        for i in self.live:
            self.cover.append(len(self.eq))
            self.addeq({self.col['D',i,i,k]:1 for k in self.ulive if ('D',i,i,k) in self.col},n[i],f'diag-x {i}')
        for k in self.ulive:
            self.addeq({self.col['D',i,i,k]:1 for i in self.live if ('D',i,i,k) in self.col},u[k],f'diag-z {k}')
        for i in self.live:
            for k in self.ulive:
                if ('D',i,i,k) in self.col:
                    self.addle({self.col['D',i,i,k]:1,self.col['T',i,i,k]:-1},0,f'diag<=T {i} {k}')
            for e in range(2):
                if not ST[i][1]&(1<<e):continue
                r={}
                for j in self.live:
                    for k in self.ulive:
                        col=self.col.get(('T',min(i,j),max(i,j),k))
                        g=good(e,j,k)
                        if col is not None and g:r[col]=-g
                for k in self.ulive:
                    col=self.col.get(('D',i,i,k))
                    if col is not None and k&1:r[col]=1
                self.addle(r,-d*n[i],f'degree {i} {e}')
        # For all x+y triples, a singleton subset pair or natural union pair obeys Pollard.
        # All 14 nontrivial U unions considered; repeated marginal implications omitted.
        if mode:
            self.add_pollard(mode)
    def addvar(self,v):self.col[v]=len(self.vars);self.vars.append(v)
    def addeq(self,r,b,name):self.eq.append(r);self.eb.append(b);self.names.append(('eq',name))
    def addle(self,r,b,name):self.ineq.append(r);self.ib.append(b);self.names.append(('le',name))
    def unions(self,mode):
        live=self.live; L=set(live); groups=set()
        def add(a):
            a=frozenset(a)&L
            if a and a!=L:groups.add(tuple(sorted(a)));groups.add(tuple(sorted(L-a)))
        for i in live:add([i])
        if mode>=1:
            for ix in (0,1):
                for e in range(2):add([i for i in live if ST[i][ix]&(1<<e)])
                for v in (1,2,3):add([i for i in live if ST[i][ix]==v])
                add([i for i in live if ST[i][ix]])
            for e in range(2):add([i for i in live if (ST[i][0]|ST[i][1])&(1<<e)])
            add([i for i in live if (ST[i][0]|ST[i][1])==3]);add([i for i in live if (ST[i][0]|ST[i][1]).bit_count()==1]);add([7,8]);add([5,6])
        if mode>=2:
            for i,j in itertools.combinations(live,2):add([i,j])
        if mode>=3:
            for r in range(1,len(live)):
                for I in itertools.combinations(live,r):groups.add(I)
        return sorted(groups,key=lambda x:(len(x),x))
    def add_pollard(self,mode):
        p,n,u=self.p,self.n,self.u
        # First use singletons and their complement, plus the natural unions.
        groups=self.unions(mode)
        masks=[tuple(k for k in self.ulive if mask&(1<<k)) for mask in range(1,16)]
        masks=sorted(set(k for k in masks if k and len(k)<len(self.ulive)))
        # Bound triple count on I,J,K (and by permuting the roles, same G).
        seen=set()
        for ii,I in enumerate(groups):
            a=sum(n[i] for i in I)
            if not a:continue
            for J in groups[ii:]:
                b=sum(n[j] for j in J)
                if not b:continue
                for K in masks:
                    z=sum(u[k] for k in K)
                    cap=min(G(p,a,b,z),G(p,a,z,b),G(p,b,z,a))
                    if cap>=min(a*b,a*z,b*z):continue
                    r={}
                    for i in I:
                        for j in J:
                            for k in K:
                                col=self.col.get(('T',min(i,j),max(i,j),k))
                                if col is not None:r[col]=r.get(col,0)+1
                    # A cheap upper bound from individual xy cells; skip redundant inequalities.
                    if not r:continue
                    maxxy=sum(n[i]*n[j] for i in I for j in J if any(('T',min(i,j),max(i,j),k) in self.col for k in K))
                    if cap>=maxxy:continue
                    key=(tuple(sorted(r.items())),cap)
                    if key in seen:continue
                    seen.add(key)
                    self.addle(r,cap,f'Pollard {I} {J} {K}')
    def matrices(self):
        def mat(rows):
            ind=[];data=[];ptr=[0]
            for r in rows:
                for j,v in sorted(r.items()):ind.append(j);data.append(v)
                ptr.append(len(ind))
            return csr_matrix((np.array(data,dtype=np.int64),np.array(ind,dtype=np.int32),np.array(ptr,dtype=np.int32)),shape=(len(rows),len(self.vars)))
        return mat(self.eq),np.array(self.eb,dtype=np.int64),mat(self.ineq),np.array(self.ib,dtype=np.int64)
    def verify(self,cert):
        y,z=cert
        if len(y)!=len(self.eq) or len(z)!=len(self.ineq) or any(t<0 for t in z):return False
        coef=[0]*len(self.vars)
        for v,r in itertools.chain(zip(y,self.eq),zip(z,self.ineq)):
            if v:
                for j,a in r.items():coef[j]+=v*a
        return min(coef,default=0)>=0 and sum(x*b for x,b in zip(y,self.eb))+sum(x*b for x,b in zip(z,self.ib))<0
    def solve(self,timeout=8):
        E,b,A,h=self.matrices()
        # Immediate zero-variable contradiction is handled by the same dual LP.
        if not len(self.vars):
            y=[0]*len(self.eq);z=[0]*len(self.ineq)
            for i,v in enumerate(b):
                if v:y[i]=-1 if v>0 else 1;return ('excluded',(y,z)) if self.verify((y,z)) else ('unknown',None)
            return 'feasible',None
        opt={'time_limit':timeout,'presolve':True}
        r=linprog(np.zeros(len(self.vars)),A_ub=A,b_ub=h,A_eq=E,b_eq=b,bounds=(0,None),method='highs',options=opt)
        if r.status==0:return 'feasible',None
        if r.status!=2:return 'unknown',None
        # Minimize objective of separating Farkas multiplier with bounded coordinates.
        q=linprog(np.concatenate((b,h)).astype(float),A_ub=-hstack((E.T,A.T),format='csr'),b_ub=np.zeros(len(self.vars)),bounds=[(-1,1)]*len(b)+[(0,1)]*len(h),method='highs',options=opt)
        if q.status!=0 or q.fun>=-1e-8:return 'unknown',None
        for scale in (10**5,10**7,10**9,10**11):
            y=[int(round(scale*t)) for t in q.x[:len(b)]];z=[max(0,int(round(scale*t))) for t in q.x[len(b):]]
            coef=[0]*len(self.vars)
            for v,rr in itertools.chain(zip(y,self.eq),zip(z,self.ineq)):
                if v:
                    for j,a in rr.items():coef[j]+=v*a
            repair=max(0,-min(coef,default=0))
            # Every variable has exactly one positive coefficient in a cover equality.
            if repair:
                for i in self.cover:y[i]+=repair
            if self.verify((y,z)):return 'excluded',(y,z)
        return 'unknown',None

def sparse(a):return [[i,v] for i,v in enumerate(a) if v]

def expand(a,n):
    out=[0]*n
    for i,v in a:
        if not isinstance(i,int) or not isinstance(v,int) or i<0 or i>=n or out[i]:raise ValueError('bad sparse certificate')
        out[i]=v
    return out

def run(args):
    ct=Counter();groups=set();old=set();t0=time.time();memo={};certf=open(args.certs,'w') if args.certs else None
    for idx,line in enumerate(open(args.input)):
        if idx%args.shards!=args.shard:continue
        if args.limit and ct['input']>=args.limit:break
        row=tuple(map(int,line.split()));ct['input']+=1;old.add(row[:4]);m=row[-2];sub=[];alive=False
        for m0 in range(m+1):
            data=sizes(row,args.p,m0)
            if data is None:continue
            key=(*data,args.mode)
            if key not in memo:
                for mode in sorted({0,args.mode}):
                    model=Model(args.p,*data,mode)
                    status,cert=model.solve(args.timeout);ct['solves']+=1;ct[f'mode{mode}_'+status]+=1
                    if status=='excluded':break
                memo[key]=(status,mode,None if cert is None else [sparse(x) for x in cert]);ct['sub_'+status]+=1
            status,mode,cert=memo[key]
            if status!='excluded':alive=True;break
            sub.append([m0,mode,cert])
        if alive:print(*row);groups.add(row[:4]);ct['retained']+=1
        else:
            ct['excluded']+=1
            if certf:certf.write(json.dumps([idx,row,sub],separators=(',',':'))+'\n')
        if ct['input']%100==0:print('progress',dict(ct),'elapsed',round(time.time()-t0,1),file=sys.stderr,flush=True)
    if certf:certf.close()
    print('FINAL',dict(ct),'groups',len(groups),'input_groups',len(old),'elapsed',round(time.time()-t0,1),file=sys.stderr,flush=True)

def verify_file(args):
    count=0
    for line in open(args.verify):
        idx,row,sub=json.loads(line);allsub={i for i in range(row[-2]+1) if sizes(row,args.p,i) is not None}
        assert len(sub)==len(allsub) and {i for i,_,_ in sub}==allsub
        for m0,mode,cert in sub:
            assert mode in (0,args.mode)
            model=Model(args.p,*sizes(row,args.p,m0),mode)
            assert model.verify((expand(cert[0],len(model.eq)),expand(cert[1],len(model.ineq)))),(idx,m0)
        count+=1
    print('VERIFIED',count,file=sys.stderr)

def regression():
    import random
    random.seed(97)
    # Construct actual triple table from random A and exact S, check all inequalities.
    checked=positive=0
    for p in (7,11,17,31,61):
        for trial in range(60):
            density=random.choice((.1,.2,.3,.5,.9))
            st=[random.randrange(1,9) if random.random()<density else 0 for _ in range(p)]
            B={(e,x) for x,i in enumerate(st) for e in range(2) if ST[i][0]&(1<<e)}
            C={(e,x) for x,i in enumerate(st) for e in range(2) if ST[i][1]&(1<<e)}
            if not B or not C:continue
            S={(e^f,(x+y)%p) for e,x in B for f,y in B|C};U={(e,x) for e in range(2) for x in range(p)}-S
            d=min(sum((e^f,(x+y)%p) in U for f,y in C if (e,x)!=(f,y)) for e,x in C)
            us=[sum(1<<e for e in range(2) if (e,x) in U) for x in range(p)]
            n=tuple(st.count(i) for i in range(9));u=tuple(us.count(k) for k in range(4))
            M=Model(p,n,u,d,1);actual=[0]*len(M.vars)
            for x,i in enumerate(st):
                actual[M.col['D',i,i,us[2*x%p]]]+=1
                for y,j in enumerate(st):
                    if i>j:continue
                    actual[M.col['T',i,j,us[(x+y)%p]]]+=1
            for r,b in zip(M.eq,M.eb):assert sum(actual[j]*a for j,a in r.items())==b
            for r,b in zip(M.ineq,M.ib):assert sum(actual[j]*a for j,a in r.items())<=b
            checked+=1;positive+=d>0
    print('REGRESSION',checked,'actual triple histograms PASS;',positive,'positive degree')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('input',nargs='?');ap.add_argument('--p',type=int,default=61);ap.add_argument('--mode',type=int,default=1);ap.add_argument('--shards',type=int,default=1);ap.add_argument('--shard',type=int,default=0);ap.add_argument('--limit',type=int,default=0);ap.add_argument('--timeout',type=float,default=8);ap.add_argument('--certs');ap.add_argument('--verify');ap.add_argument('--regression',action='store_true');args=ap.parse_args()
    if args.regression:regression()
    elif args.verify:verify_file(args)
    elif args.input:run(args)
    else:ap.error('need input or --verify or --regression')

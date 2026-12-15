#!/usr/bin/env python3
"""Fan obstruction using exact same-weight site-to-singleton connector LPs."""
from collections import Counter,defaultdict
from itertools import product
import json,sys,time
from multiprocessing import Pool
from minimum_intersection_lp64 import Model as Base
from rotation64 import load_remaining
from uniform_connector101 import ed

class Model(Base):
    def site(self,L,F,i,v,side,gate=True):
        X,frag,art,R=self.coordinate(L,F,(i,),side,gate)
        forb=1<<i
        for a,u in enumerate(self.es[i]):
            for p in ([0] if u==v else sorted(self.paths[ed(u,v)])):
                if p&forb:continue
                self.add_connector_row(X,F,(i,),(a,),p,frag,art,R,gate)
        return X,frag[i]
    def sitecut(self,L,F,C):
        budget=self.k-self.n
        singles=[i for i in C if not self.dm>>i&1]
        for v in range(self.n):
            cap=0;certs=[]
            for i in singles:
                for side in ((0,1) if i==F else (-1,)):
                    X,fr=self.site(L,F,i,v,side)
                    self.stats['site_tests']+=1
                    if X.impossible():
                        certs.append((i,side,0,X.cert));continue
                    h=X.upper(fr[side] if i==F else fr[0])
                    if i!=F and (h is None or h>budget-cap):
                        h2=X.upper(fr[1]);h=h2 if h is None else (h if h2 is None else min(h,h2))
                    if h is None or cap+h>budget:cap=budget+1;break
                    assert h>=1;cap+=h;certs.append((i,side,h,X.cert))
                if cap>budget:break
            if cap<=budget:
                self.stats['sitecuts']+=1
                return (v,cap,certs)
        return None
    def branch(self,F,C,mode=0):
        self.stats['branches']+=1;L=self.base(F,C,True,True)
        if L.impossible():self.log.append((F,C,'base',L.cert));return True
        cert=self.sitecut(L,F,C)
        if cert is not None:self.log.append((F,C,'sitecut',cert));return True
        if mode==0:return False
        left=[i for i in C if self.rs>>i&1];right=[j for j in C if self.bs>>j&1]
        certs=[]
        for i,j in product(left,right):
            for side in ((0,1) if F in (i,j) else (-1,)):
                X=self.chain(L,F,i,j,side,gate=True);self.stats['chain_tests']+=1
                if X.impossible():certs.append((i,j,side,'lp',X.cert));continue
                cert=self.sitecut(X,F,C)
                if cert is None:return False
                certs.append((i,j,side,'sitecut',cert))
        self.stats['chain_branch_reject']+=1;self.log.append((F,C,'chains',certs));return True

def work(args):
    q,old,res,mode=args;M=Model(q);by=defaultdict(list);remaining=[]
    for F,C in res:by[F].append((C,M.branch(F,C,mode)))
    extra=sum(all(x[1] for x in vs) for vs in by.values())
    for F,vs in by.items():
        for C,result in vs:
            if not result:remaining.append((F,C))
    return q,old,extra,dict(M.stats),M.log,remaining
if __name__=='__main__':
    records=load_remaining(sys.argv[1] if len(sys.argv)>1 else 'lp64_mode4.jsonl');mode=int(sys.argv[2]) if len(sys.argv)>2 else 1
    t0=time.time();tot=closed=0;stats=Counter()
    with Pool(3) as pool,open(f'sitecut64_mode{mode}.jsonl','w',buffering=1) as f:
        for j,(q,old,nx,ss,log,rem) in enumerate(pool.imap(work,[(q,old,res,mode) for q,old,res in records]),1):
            stats.update(ss);tot+=nx;closed+=old+nx==len(q)
            f.write(json.dumps([q,old,nx,ss,log,rem])+'\n')
            if j%10==0 or nx:print(j,''.join(map(str,q)),old,nx,tot,closed,round(time.time()-t0,1),flush=True)
    print('SITECUT additional placements',tot,'additional complete types',closed,dict(stats),'seconds',round(time.time()-t0,1),flush=True)

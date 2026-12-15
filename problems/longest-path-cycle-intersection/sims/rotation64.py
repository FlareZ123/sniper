#!/usr/bin/env python3
"""Closure under longest-path endpoint rotations and same-weight connector LPs."""
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import product
import json,sys,time
from multiprocessing import Pool
from minimum_intersection_lp64 import Model as Base
from uniform_connector101 import orbits,solve,edges

@lru_cache(None)
def canon(q,F):
    n=len(q);out=[]
    for s,t in product((-1,1),range(n)):
        x=tuple((s*v+t)%n for v in q);i=x.index(0);x=x[i:]+x[:i]
        if x[1]>x[-1]:x=(0,)+x[:0:-1]
        out.append((x,tuple(sorted((s*v+t)%n for v in F))))
    return min(out)

class Model(Base):
    def __init__(self,q,openpairs):
        super().__init__(q);self.openpairs=openpairs
    def rotation_rows(self,L,F,C):
        n,m=self.n,self.m;ends=self.es[F];log=[];cm=sum(1<<i for i in C)
        mandatory=(1<<m)-1
        for h in self.hm:
            if h>>F&1:mandatory &= h
        mandatory &= ~self.dm & ~(1<<F)
        for side,a in enumerate(ends):
            b=ends[1-side];V=set(range(n));E={i for i in range(m) if mandatory>>i&1}
            for h in self.hm:
                if not h>>F&1 or h&self.bs&cm:continue
                adj=[[] for _ in range(n)]
                for i,(u,v) in enumerate(self.es):
                    if i!=F and h>>i&1:adj[u].append((v,i));adj[v].append((u,i))
                order=[a];tracks=[]
                while order[-1]!=b:
                    w,i=next((v,i) for v,i in adj[order[-1]] if len(order)==1 or v!=order[-2])
                    order.append(w);tracks.append(i)
                assert len(order)==n
                for j,v in enumerate(order):
                    rot=order[:j][::-1]+order[j:];pos={u:i for i,u in enumerate(rot)}
                    target=canon(tuple(pos[u] for u in self.q),(0,n-1))
                    if target not in self.openpairs:
                        V.discard(v)
                        if j:E.discard(tracks[j-1])
            if a not in V:return None
            mask=sum(1<<i for i in E);row=self.addvec(self.unit(m+side),self.mask(mask))
            rhs=self.k+1-len(V)+len(E)
            L.add(self.scale(row,-1),-rhs)
            if len(V)<n or E!={i for i in range(m) if mandatory>>i&1}:
                self.stats['rotation_rows']+=1
            log.append((side,sorted(V),sorted(E),rhs))
        return log
    def branch(self,F,C,mode=4):
        self.stats['branches']+=1;L=self.base(F,C,True,True)
        rot=self.rotation_rows(L,F,C)
        if rot is None:self.stats['switch_reject']+=1;self.log.append((F,C,'switch'));return True
        if L.impossible():self.stats['base_reject']+=1;self.log.append((F,C,'base',rot,L.cert));return True
        left=[i for i in C if self.rs>>i&1];right=[j for j in C if self.bs>>j&1]
        certs=[]
        for i,j in product(left,right):
            for side in ((0,1) if F in (i,j) else (-1,)):
                X=self.chain(L,F,i,j,side,gate=True);self.stats['chain_tests']+=1
                if not X.impossible():return False
                self.stats['chain_rejected']+=1;certs.append((i,j,side,X.cert))
        self.stats['chain_branch_reject']+=1;self.log.append((F,C,'chains',rot,certs));return True

def work(args):
    q,old,res,op=args;M=Model(q,op);by=defaultdict(list);remaining=[]
    for F,C in res:by[F].append((C,M.branch(F,C)))
    extra=sum(all(x[1] for x in vs) for vs in by.values())
    for F,vs in by.items():
        for C,result in vs:
            if not result:remaining.append((F,C))
    return q,old,extra,dict(M.stats),M.log,remaining

def load_remaining(path):
    records=[json.loads(line) for line in open(path)]
    out=[]
    for q,old,extra,ss,log,res in records:
        closed={(F,tuple(C)) for F,C,*_ in log}
        _,_,orig=solve(tuple(q),return_residual=True)
        rem=[(F,C) for F,C in orig if (F,tuple(C)) not in closed]
        assert len(set(F for F,C in rem))==len(res)
        if rem:out.append((q,old+extra,rem))
    return out

def main(path):
    records=load_remaining(path);t0=time.time();total=closed=0
    for roundno in range(1,20):
        op=frozenset(canon(tuple(q),tuple(sorted(edges(tuple(range(len(q))))|edges(tuple(q))))[F]) for q,old,res in records for F in set(F for F,C in res))
        stats=Counter();new=[];extra=types=0
        with Pool(3) as pool,open(f'rotation64_round{roundno}.jsonl','w',buffering=1) as f:
            for j,(q,old,nx,ss,log,rem) in enumerate(pool.imap(work,[(q,old,res,op) for q,old,res in records]),1):
                stats.update(ss);extra+=nx;types+=old+nx==len(q)
                if rem:new.append((q,old+nx,rem))
                f.write(json.dumps([q,old,nx,ss,log,rem])+'\n')
                if j%20==0 or nx:print(roundno,j,''.join(map(str,q)),old,nx,extra,types,round(time.time()-t0,1),flush=True)
        total+=extra;closed+=types
        print('ROUND',roundno,'extra',extra,'types',types,'total',total,closed,'remaining',len(new),dict(stats),'seconds',round(time.time()-t0,1),flush=True)
        if not extra:break
        records=new
    print('ROTATION additional placements',total,'additional complete types',closed,flush=True)
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else 'lp64_mode4.jsonl')

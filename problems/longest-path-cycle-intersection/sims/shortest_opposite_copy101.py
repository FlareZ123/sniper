#!/usr/bin/env python3
"""Exhaustive globally shortest opposite-copy quotient-path expansion.

Contract each occupied ordinary track interior and each occupied real F
tail separately in H=G-S. Among all occupied opposite-copy pairs, a shortest
quotient path visits singleton bins of both colors and avoids at least one
actual copy of every other double. Distinct visits have disjoint connector
interiors. Enumerate the singleton-bin subsequence, plus all three orders of
entry/exit in every middle bin (coincident, increasing, decreasing).
Each prefix has the same simultaneous avoidance property. A prefix is
pruned only by a rational Farkas certificate of literal cycle inequalities.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from pathlib import Path
import argparse, gzip, json
import uniform_connector101 as core
from projected_frontier101 import Model, Proof, compress

FRONTIER='012786453 012786534 012867453 013246587 013247856 013247865 013248756 013256487'.split()

@lru_cache(maxsize=64)
def expanded_chain(M,seq,orders,source_same=False,cap=100000):
    n=M.n;F=M.F;z=M.z;rv=M.rv;s=M.s;L=len(seq);assert len(orders)==L-2
    loc=[];K=0
    for i in range(L):
        if i==0:loc.append((None,K));K+=1
        elif i==L-1:loc.append((K,None));K+=1
        elif orders[i-1]==0:loc.append((K,K));K+=1
        else:loc.append((K,K+1));K+=2
    zero=(0,)*K;E=[];R=[]
    def coord(k,sgn=1):return tuple(sgn if j==k else 0 for j in range(K))
    def add(a,b,A=z,B=zero,c=0):E.append((a,b,A,B,c))
    # Assign special vertices to actual-copy instances. F singleton tails
    # are joined by their signed central segment, not treated as two copies.
    instances=defaultdict(list);f_single=[]
    for i,(g,side) in enumerate(seq):
        a,b=loc[i];order=orders[i-1] if 0<i<L-1 else 0
        ks=[k for k in (a,b) if k is not None]
        if len(ks)==2 and ks[0]==ks[1]:ks=ks[:1]
        if order==2:ks=ks[::-1]
        for k in ks:R.append((z+coord(k,-1),-1))
        for u,v in zip(ks,ks[1:]):R.append((z+core.add(coord(u),coord(v,-1)),-1))
        # For a doubled F source, start at a red tail, end at blue ordinary.
        signed=g==F and not (source_same and i==L-1)
        if not signed:
            for k in ks:R.append((core.mul(-1,s[g])+coord(k),0))
        if signed and g not in M.doub:f_single.append((side,ks))
        else:instances[g].append((signed,side,ks))
    if f_single:
        left=[];right=[]
        for side,ks in f_single:
            if side==0:left.extend(ks)
            else:right.extend(ks)
        assert len({side for side,ks in f_single})==len(f_single)
        instances[F].append(('both',0,(left,right)))
    for g,(a,b) in enumerate(M.es):
        I=instances.get(g,[]);count=2 if M.dm>>g&1 else 1
        assert len(I)<=count
        # A nonvisited double admits one avoiding actual copy. If only one
        # source copy is split in a prefix, the other is still available.
        if len(I)<count:add(a,b,s[g],zero,1)
        for signed,side,ks in I:
            if signed=='both':
                left,right=ks;u=a;v=b
                for k in left:
                    B=coord(k) if u==a else core.add(coord(k),coord(u-n,-1))
                    add(u,n+k,z,B,0);u=n+k
                for k in right:
                    B=coord(k) if v==b else core.add(coord(k),coord(v-n,-1))
                    add(v,n+k,z,B,0);v=n+k
                B=zero
                if u!=a:B=core.add(B,coord(u-n,-1))
                if v!=b:B=core.add(B,coord(v-n,-1))
                add(u,v,s[g],B,1)
            else:
                u,v=(b,a) if signed and side==1 else (a,b);start=u
                for k in ks:
                    B=coord(k) if u==start else core.add(coord(k),coord(u-n,-1))
                    add(u,n+k,z,B,0);u=n+k
                add(u,v,s[g],coord(u-n,-1),1)
    for i in range(L-1):add(n+loc[i][1],n+loc[i+1][0],z,zero,1)
    adj=[[] for _ in range(n+K)]
    for i,(a,b,*_) in enumerate(E):adj[a].append((b,i));adj[b].append((a,i))
    cyc=set()
    # Deterministic cycle cap can only omit necessary inequalities and
    # weaken rejection. Never declare a branch excluded because of a cap.
    for start in range(n+K):
        def dfs(v,seen,mask):
            if len(cyc)>=cap:return
            for w,i in adj[v]:
                if w==start and seen.bit_count()>=3:cyc.add(mask|1<<i)
                if w>start and not seen>>w&1:dfs(w,seen|1<<w,mask|1<<i)
        dfs(start,1<<start,0)
        if len(cyc)>=cap:break
    for mask in sorted(cyc):
        A=z;B=zero;c=0
        for i,(_,_,a,b,v) in enumerate(E):
            if mask>>i&1:A=core.add(A,a);B=core.add(B,b);c+=v
        R.append((core.sub(A,rv)+B,n-c))
    return K,compress(R)

class Search:
    def __init__(self,M,limit):
        self.M=M;self.limit=limit;self.nodes=0;self.st=M.stats;self.survivor=None
        self.bins=tuple((g,s) for g in M.sing for s in M.sides(g))
        self.E=set(M.allowed)
    def allowed(self,a,b):
        if a[0]==b[0]:return a[0]==self.M.F and a[1]!=b[1]
        return tuple(sorted((a[0],b[0]))) in self.E
    def feasible(self,seq,orders,source_same,d):
        M=self.M;K,R=expanded_chain(M,seq,orders,source_same)
        A=[(a+(0,)*K,b) for a,b in M.base]
        A.append((core.mul(-1,M.s[d])+(0,)*K,-1));A.extend(R)
        return not M.proof.reject((M.tag,'chain',seq,orders,source_same,d),compress(A),(),[],M.d+K)
    def solve(self):
        M=self.M;F=M.F
        for d in M.doub:
            for s in M.sides(d):
                start=(d,s);end=(d,0 if d==F else -1)
                if M.test((),(d,),()):continue
                def rec(seq,orders,used,red,blue):
                    self.nodes+=1;self.st['chain_nodes']+=1
                    if self.nodes>self.limit:self.st['chain_limit']+=1;return False
                    if red and blue and self.allowed(seq[-1],end):
                        for order in (0,1,2):
                            if self.feasible(seq+(end,),orders+(order,),True,d):
                                self.survivor=(seq+(end,),orders+(order,))
                                self.st['full_survivor']+=1;return False
                    for b in self.bins:
                        if b in used or not self.allowed(seq[-1],b):continue
                        for order in ((0,) if len(seq)==1 else (0,1,2)):
                            P=seq+(b,);O=orders+((order,) if len(seq)>1 else ())
                            if not self.feasible(P,O,False,d):continue
                            if not rec(P,O,used|{b},red or b[0] in M.red,blue or b[0] in M.blue):return False
                    return True
                if not rec((start,),(),set(),False,False):return False
        return True

def run(a):
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    cp=out/('cert-%d.json.gz'%a.shard)
    certs=json.load(gzip.open(cp,'rt')) if a.mode=='replay' else None
    proof=Proof(a.mode=='replay',certs);records=[]
    for ix,w in enumerate(FRONTIER):
        if ix%a.shards!=a.shard:continue
        q=tuple(map(int,w));base,_,rr=core.solve(q,return_residual=True);es=core.setup(q)[0]
        wanted=sorted(core.edges(tuple(range(9))))
        assert all(not base[e] for e in wanted)
        for e in wanted:
            F=es.index(e);branches=[C for f,C in rr if f==F];assert branches
            ok=True
            for C in branches:
                M=Model(q,F,C,proof,a.limit);S=Search(M,a.limit)
                unit=M.solve(initial_units=M.doub)
                chain=S.solve()
                if not unit or not chain:
                    print('open',w,e,'unit',unit,'chain',chain,'survivor',S.survivor,flush=True)
                    ok=False;break
                expanded_chain.cache_clear()
            records.append([w,''.join(map(str,e)),ok]);print(w,e,ok,flush=True)
    if a.mode=='discover':
        with gzip.open(cp,'wt') as f:json.dump(proof.certs,f,separators=(',',':'))
    else:
        expected=json.loads((out/('discover-%d.json'%a.shard)).read_text())
        assert records==expected,'discovery/replay branch mismatch'
    (out/('%s-%d.json'%(a.mode,a.shard))).write_text(json.dumps(records,separators=(',',':')))
    print(a.mode,'shard',a.shard,'closed',sum(x[2] for x in records),'of',len(records),'stats',dict(proof.stats),flush=True)

def summarize(a):
    rows=sum([json.loads((Path(a.out)/('replay-%d.json'%i)).read_text()) for i in range(a.shards)],[])
    assert len(rows)==72 and len({(w,e) for w,e,_ in rows})==72
    gain=sum(x[2] for x in rows)
    print('EXACT SHORTEST CHAIN REPLAY placements',gain,'of',len(rows))
    print('UNRESOLVED',[(w,e) for w,e,ok in rows if not ok])
    print('PASS solver-free exact shortest-chain certificate and branch replay')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=('discover','replay','summarize'));p.add_argument('--out',default='shortest-proof');p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=4);p.add_argument('--limit',type=int,default=5000);a=p.parse_args()
    if a.mode=='summarize':summarize(a)
    else:run(a)

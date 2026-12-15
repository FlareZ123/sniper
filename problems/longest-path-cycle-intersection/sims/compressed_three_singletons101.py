#!/usr/bin/env python3
"""Uniform all-size three-singleton block compression.

The number of common sites is unbounded. Compress each common run to one
edge, except preserve the actual heavy doubled source track and the possible
nonempty common prefixes/suffixes of its block. Only the actual source is
given a two-copy cycle inequality: compressed common runs are NOT asserted
to have internally disjoint red and blue copies.
"""
from itertools import product
from pathlib import Path
import argparse, gzip, json
import uniform_connector101 as core
from projected_frontier101 import Model, Proof, compress
from shortest_opposite_copy101 import expanded_chain, Search

def small_switches():
    for q,s in [((0,1,3,2),2),((1,0,3,2,4),3)]:
        es,r,b,rm,bm,dm,hm,near,cy,allowed=core.setup(q)
        assert len(r-b)==len(b-r)==s
        E=set(allowed)
        for e,f in product(r-b,b-r):
            assert tuple(sorted((es.index(e),es.index(f)))) not in E
    # In the all-nontrivial three-block cases the singleton ring is a
    # simple alternating six-cycle, so 2S<=c=L+S implies S<=L.
    # If all actual double weights equal 1, L=t-3, contrary to c>=2t+2.
    for flip in ((1,1,0),(1,1,1)):
        q=tuple(v for i,f in enumerate(flip) for v in ((2*i+1,2*i) if f else (2*i,2*i+1)))
        r=core.edges(tuple(range(6)));b=core.edges(q);E=r^b
        assert len(E)==6
        assert all(sum(v in e for e in E)==2 for v in range(6))
        assert len(core.components(6,E))==1

def cases(flip):
    for b0,p,s in product(range(3),(0,1),(0,1)):
        sizes=[2,2,2];sizes[b0]+=p+s;blocks=[];v=0
        for sz in sizes:blocks.append(tuple(range(v,v+sz)));v+=sz
        q=sum((B[::-1] if f else B for B,f in zip(blocks,flip)),())
        es,r,b,rm,bm,dm,hm,near,cy,allow=core.setup(q)
        d=es.index(tuple(blocks[b0][p:p+2]));assert dm>>d&1
        # F singleton, F actual source, or F contained in any other common
        # run. The latter is equivalent for these inequalities: F is absent
        # from the singleton/source sequence, and every common weight is
        # the positive weight of the matching ordinary blue run.
        Fs=[es.index(e) for e in sorted(r-b)]+[d,next(i for i in range(len(es)) if dm>>i&1 and i!=d)]
        for F in Fs:yield b0,p,s,q,d,F,es

def build(q,d,F,es,proof,limit):
    M=Model(q,F,tuple(range(len(es))),proof,limit);n=M.n
    R=[(core.mul(-1,M.rv),-n-2)]
    for i in range(M.m):
        if i!=F or M.dm>>i&1:R.append((core.mul(-1,M.s[i]),0))
    # ONLY the preserved original source group has the parallel-cycle bound.
    R.append((core.sub(core.mul(2,M.s[d]),M.rv),n-2))
    for k in sorted(M.cy):R.append((core.sub(M.val(k),M.rv),n-k.bit_count()))
    R.append((core.mul(-1,M.sumgroups(M.blue)),-1))
    if F not in M.red:R.append((core.mul(-1,M.sumgroups(M.red)),-1))
    M.base=compress(R);return M

class SourceSearch(Search):
    def solve_source(self,d):
        M=self.M;F=M.F
        for s in M.sides(d):
            start=(d,s);end=(d,0 if d==F else -1)
            if M.test((),(d,),()):continue
            def rec(seq,orders,used,red,blue):
                self.nodes+=1;self.st['chain_nodes']+=1
                if self.nodes>self.limit:self.st['chain_limit']+=1;return False
                if red and blue and self.allowed(seq[-1],end):
                    for order in (0,1,2):
                        if self.feasible(seq+(end,),orders+(order,),True,d):
                            self.survivor=(seq+(end,),orders+(order,));return False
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
    small_switches();out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    cp=out/('cert-%d.json.gz'%a.shard)
    certs=json.load(gzip.open(cp,'rt')) if a.mode=='replay' else None
    proof=Proof(a.mode=='replay',certs);records=[]
    for f,flip in enumerate(((1,1,0),(1,1,1))):
        for ix,(b0,p,s,q,d,F,es) in enumerate(cases(flip)):
            if (60*f+ix)%a.shards!=a.shard:continue
            M=build(q,d,F,es,proof,a.limit);S=SourceSearch(M,a.limit)
            ok=S.solve_source(d)
            records.append([f,b0,p,s,list(es[d]),list(es[F]),ok])
            print('CASE',f,b0,p,s,es[d],es[F],ok,'nodes',S.nodes,'survivor',S.survivor,flush=True)
            expanded_chain.cache_clear();M.val.cache_clear();M.block.cache_clear()
    if a.mode=='discover':
        with gzip.open(cp,'wt') as f:json.dump(proof.certs,f,separators=(',',':'))
    else:
        expected=json.loads((out/('discover-%d.json'%a.shard)).read_text())
        assert records==expected,'discovery/replay branch mismatch'
    (out/('%s-%d.json'%(a.mode,a.shard))).write_text(json.dumps(records,separators=(',',':')))
    print(a.mode,'shard',a.shard,'closed',sum(x[-1] for x in records),'of',len(records),'stats',dict(proof.stats),flush=True)

def summarize(a):
    small_switches()
    rows=sum([json.loads((Path(a.out)/('replay-%d.json'%i)).read_text()) for i in range(a.shards)],[])
    expected={(f,b,p,s,es[d],es[F]) for f,flip in enumerate(((1,1,0),(1,1,1))) for b,p,s,q,d,F,es in cases(flip)}
    actual={(f,b,p,s,tuple(d),tuple(F)) for f,b,p,s,d,F,ok in rows}
    assert len(rows)==len(actual)==len(expected)==120 and actual==expected
    gain=sum(x[-1] for x in rows)
    print('EXACT UNBOUNDED THREE-SINGLETON HEAVY-SOURCE TEMPLATES',gain,'of',len(rows))
    print('UNRESOLVED',[r for r in rows if not r[-1]])
    print('PASS solver-free exact compressed-source branch replay')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=('discover','replay','summarize'));p.add_argument('--out',default='block-proof');p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=4);p.add_argument('--limit',type=int,default=5000);a=p.parse_args()
    if a.mode=='summarize':summarize(a)
    else:run(a)

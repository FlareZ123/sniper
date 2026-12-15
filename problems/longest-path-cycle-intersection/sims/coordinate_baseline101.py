#!/usr/bin/env python3
"""Reconstruction of A101's local 948-placement exact-certificate pass.

The proof search uses the weaker original red/blue equalities and branches
on high-weight double copies before trying their first-hit terminals.
No HARD skip list.  A node-limit hit, feasible relaxation, or unavailable
integer Farkas combination is a residual branch, never an exclusion.

The archived masks describe the original local search, not an already
independently replayed count. This reconstruction uses the shared archive
oracle; compare results rather than assuming identical search behavior.
"""
from itertools import product, combinations, combinations_with_replacement
from collections import defaultdict
from pathlib import Path
import argparse, gzip, json
import numpy as np
from coordinate_farkas101 import Model, Oracle, prepare, components

LOCAL_MASKS = [
336,511,336,511,511,296,511,511,511,511,296,511,511,511,511,511,511,328,0,511,
511,255,511,511,256,511,511,511,96,32,511,511,351,336,12,112,511,292,367,431,
367,431,495,351,503,383,439,447,375,439,367,511,383,503,479,511,351,168,296,439,
16,0,495,495,367,375,367,375,471,431,431,439,383,351,367,511,511,0,0,447,
431,0,0,0,0,0,511,511,253,24,336,367,379,431,443,351,367,351,363,8,
168,443,475,431,475,491,351,439,351,256,0,0,366,430,350,366,336,430,366,430,
350,366,350,366,32,430,168,430,351,443,64,350,0,438,510,438,438,350,438,438,
262,366,366,479,266,511,266,266,438,366,506,442,475,442,438,442,438,442,366,430,
0]
assert len(LOCAL_MASKS)==161 and sum(m.bit_count() for m in LOCAL_MASKS)==948

class Baseline(Model):
    def __init__(self,q,oracle):
        super().__init__(q,oracle)
        # Reproduce original weaker cycle/equality model, omitting redundant
        # maximum-tour equations beyond the two original tour sums.
        from coordinate_farkas101 import allpaths
        _,cy=allpaths(self.n,self.es)
        self.cbase=[(self.vec(k)-self.rv,0) for k in sorted(cy)]
        self.cbase += [(self.rv-self.bv,0),(self.bv-self.rv,0),
                       (-self.rv,-2*self.n-2)]
        self.cbase += [(2*self.unit[i]-self.rv,0) for i in self.doub]

    def solve(self,F,C,limit=500):
        st=self.stats; start=st['nodes']; m=self.m; n=self.n; C=tuple(sorted(C))
        red=[i for i in self.red if i in C]
        blue=[i for i in self.blue if i in C]
        sing=red+blue
        if not red or not blue:return True
        if F not in C and self.dm>>F&1:return True
        def adj(i,j,upper,lower,pairs,extra):
            i,j=sorted((i,j))
            if i==j:return []
            if (i in upper and (i!=F or F in self.sing)) or (j in upper and (j!=F or F in self.sing)):return []
            if any((i,j)==p[:2] for p in pairs):return [None]
            if (i,j) not in self.allowed:return []
            return [(i,j,s) for s in ((0,1) if F in (i,j) else (-1,))
                    if not self.test(F,C,upper,lower,pairs+((i,j,s),),extra)]
        def withpair(p,ps):return ps if p is None else ps+(p,)
        def sitecut(upper,lower,pairs,extra):
            new=[]
            for v in range(n):
                unk=[]
                for i in sing:
                    if i in upper and (i!=F or F in self.sing):continue
                    possible=[s for s in ((0,1) if i==F else (-1,))
                              if not self.test(F,C,upper,lower,pairs,extra,site=(v,i,s))]
                    if not possible:continue
                    if i==F:unk=None;break
                    unk.append(i)
                if unk is None:continue
                a=-sum((self.unit[i] for i in unk),np.zeros(m,dtype=np.int64))
                new.append((a,-2-len(unk)))
                if self.test(F,C,upper,lower,pairs,extra+tuple(new)):
                    st['sitecut']+=1;return True
            return False
        def rec(upper,lower,pairs,pending,opposite=False,extra=()):
            st['nodes']+=1
            if st['nodes']-start>limit:st['limit']+=1;return False
            if self.test(F,C,upper,lower,pairs,extra):st['basebad']+=1;return True
            if not opposite:
                for i,j in product(red,blue):
                    for p in adj(i,j,upper,lower,pairs,extra):
                        if not rec(upper,lower,withpair(p,pairs),pending,True,extra):return False
                st['oppositeclosed']+=1;return True
            if pending:
                best=None
                for d in pending:
                    if d not in C:continue
                    low=tuple(sorted(set(upper)|{d}));lo=tuple(sorted(set(lower)|{d}))
                    if self.test(F,C,upper,lo,pairs,extra):
                        return rec(low,lower,pairs,tuple(i for i in pending if i!=d),True,extra)
                    opts={s:adj(d,s,upper,lo,pairs,extra) for s in sing}
                    opts={s:v for s,v in opts.items() if v}
                    count=sum(len(a)*len(b) for (s,a),(t,b) in combinations(opts.items(),2))
                    if F in self.sing:count+=len(opts.get(F,()))**2
                    if best is None or count<best[0]:best=(count,d,opts)
                    if count==0:break
                if best is not None:
                    _,d,opts=best;rest=tuple(i for i in pending if i!=d)
                    lo=tuple(sorted(set(lower)|{d}));hi=tuple(sorted(set(upper)|{d}))
                    if not rec(hi,lower,pairs,rest,True,extra):return False
                    for s,t in combinations_with_replacement(opts,2):
                        if s==t and s!=F:continue
                        for p,q in product(opts[s],opts[t]):
                            ps=withpair(p,pairs)
                            if q is not None and q not in ps:ps=ps+(q,)
                            if not rec(upper,lo,ps,rest,True,extra):return False
                    st['dclosed']+=1;return True
            ss=[i for i in sing if i not in upper]
            E=[(i,j) for i,j in combinations(ss,2) if adj(i,j,upper,lower,pairs,extra)]
            comps=[tuple(i for i in c if i in ss) for c in components(m,E)]
            comps=[c for c in comps if c]
            if len(comps)>1:
                forced={i for p in pairs for i in p[:2] if i in self.sing}
                candidates=[c for c in comps if forced<=set(c) and set(c)&set(red) and set(c)&set(blue)]
                if not candidates:return True
                for c in candidates:
                    ex=list(extra);hi=set(upper)
                    for i in ss:
                        if i in c:continue
                        hi.add(i)
                        if i==F:ex.extend(self.emptyF(F))
                    if not rec(tuple(sorted(hi)),lower,pairs,(),True,tuple(ex)):return False
                return True
            if sitecut(upper,lower,pairs,extra):return True
            st['survivors']+=1;return False
        return rec((),(),(),tuple(i for i in self.doub if i in C))

def run(args):
    data=json.loads(Path(args.input).read_text())
    words=sorted(set(tuple(x[0]) for x in data))
    assert len(words)==161 and len(data)==1068
    index={q:i for i,q in enumerate(words)}
    def expected(q,e):
        j=next(j for j in range(9) if tuple(sorted((j,(j+1)%9)))==e)
        return bool(LOCAL_MASKS[index[q]]>>j&1)
    out=Path(args.out);out.mkdir(parents=True,exist_ok=True)
    cp=out/('cert-%d.json.gz'%args.shard)
    replay=args.mode=='replay'
    certs=json.load(gzip.open(cp,'rt')) if replay else None
    oracle=Oracle(replay,certs);models={};records=[]
    for i,(q,e,F,branches) in enumerate(data):
        if i%args.shards!=args.shard:continue
        q=tuple(q);e=tuple(e)
        if args.orbits and index[q] not in args.orbits:continue
        if q not in models:models[q]=Baseline(q,oracle)
        M=models[q];assert M.es[F]==e
        ok=all(M.solve(F,tuple(C)) for C in branches)
        records.append([list(q),list(e),ok,expected(q,e)])
    if replay:
        assert records==json.loads((out/('discovery-%d.json'%args.shard)).read_text())
    else:
        with gzip.open(cp,'wt') as f:json.dump(oracle.certs,f,separators=(',',':'))
    (out/('%s-%d.json'%(args.mode,args.shard))).write_text(json.dumps(records,separators=(',',':')))
    print('PASS' if replay else 'DISCOVERY','baseline shard',args.shard,
          'closed',sum(x[2] for x in records),'of',len(records),
          'local mask disagreements',sum(x[2]!=x[3] for x in records),
          'oracle',dict(oracle.stats))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('mode',choices=('prepare','discovery','replay'))
    p.add_argument('--input',default='residual.json');p.add_argument('--out',default='baseline-certs')
    p.add_argument('--shards',type=int,default=4);p.add_argument('--shard',type=int,default=0)
    p.add_argument('--orbits',type=int,nargs='*')
    a=p.parse_args()
    if a.mode=='prepare':prepare(a.input)
    else:run(a)

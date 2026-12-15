#!/usr/bin/env python3
"""Conditional connector projection on the exact remaining nine-site frontier.

Discovery uses SciPy for violated-cut and multiplier proposals. Every rejected
query has a rational Farkas certificate whose rows are reconstructed from
literal path incidences and nonnegative coordinate-elimination rays. Replay
does not import SciPy, call an optimizer, or trust a numerical verdict.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import gcd
from pathlib import Path
import argparse, gzip, hashlib, json
import numpy as np
import uniform_connector101 as core
from coordinate_farkas101 import allpaths, HARD

FRONTIER=sorted(HARD|{'012437856'})

def compress(rows):
    out={}
    for a,b in rows:out[a]=min(out.get(a,b),b)
    return tuple(sorted(out.items()))

def det(a,b):return a[0]*b[1]-a[1]*b[0]

@lru_cache(None)
def rays(dirs):
    out=[]
    for i,j in combinations(range(len(dirs)),2):
        if dirs[i]==tuple(-x for x in dirs[j]):out.append(((i,1),(j,1)))
    if len(dirs[0])==2:
        for i,j,k in combinations(range(len(dirs)),3):
            v=[det(dirs[j],dirs[k]),det(dirs[k],dirs[i]),det(dirs[i],dirs[j])]
            if all(x<0 for x in v):v=[-x for x in v]
            if all(x>0 for x in v):
                g=gcd(*v);out.append(tuple(zip((i,j,k),(x//g for x in v))))
    for R in out:
        assert all(w>0 for _,w in R)
        assert all(sum(w*dirs[i][j] for i,w in R)==0 for j in range(len(dirs[0])))
    return tuple(out)

class Projection:
    def __init__(self,rows):
        by=defaultdict(list)
        for a,b,h in rows:by[h].append((a,b))
        self.dirs=tuple(sorted(by))
        self.rows=tuple(compress(by[h]) for h in self.dirs)
        self.rays=rays(self.dirs);self.cutmap={}
        self.arr=tuple((np.asarray([a for a,b in rr],dtype=float),np.asarray([b for a,b in rr],dtype=float)) for rr in self.rows)
    def reconstruct(self,ray,idx):
        R=self.rays[ray];assert len(R)==len(idx)
        rr=[(self.rows[i][j],w) for (i,w),j in zip(R,idx)]
        return (tuple(sum(w*a[k] for (a,b),w in rr) for k in range(len(rr[0][0][0]))),sum(w*b for (a,b),w in rr))
    def separate(self,x):
        vals=[];arg=[]
        for A,b in self.arr:
            v=A@x-b;i=int(np.argmax(v));vals.append(v[i]);arg.append(i)
        count=0
        for k,R in enumerate(self.rays):
            if sum(w*vals[i] for i,w in R)<=1e-7:continue
            idx=tuple(arg[i] for i,w in R);row=self.reconstruct(k,idx)
            if row not in self.cutmap:self.cutmap[row]=(k,idx);count+=1
        return count

def exact_multipliers(rows,inds):
    k=len(inds);d=len(rows[0][0])
    M=[[Fraction(rows[i][0][j]) for i in inds]+[Fraction(0)] for j in range(d)]
    M.append([Fraction(rows[i][1]) for i in inds]+[Fraction(-1)])
    p=0;piv=[]
    for j in range(k):
        rr=next((r for r in range(p,len(M)) if M[r][j]),None)
        if rr is None:continue
        M[p],M[rr]=M[rr],M[p];t=M[p][j];M[p]=[x/t for x in M[p]]
        for r in range(len(M)):
            if r==p:continue
            t=M[r][j]
            if t:M[r]=[a-t*b for a,b in zip(M[r],M[p])]
        piv.append(j);p+=1
    if any(not any(r[:-1]) and r[-1] for r in M):return None
    y=[Fraction(0)]*k
    for r,j in enumerate(piv):y[j]=M[r][-1]
    if any(v<0 for v in y):return None
    if any(sum(v*rows[i][0][j] for i,v in zip(inds,y)) for j in range(d)):return None
    if sum(v*rows[i][1] for i,v in zip(inds,y))!=-1:return None
    return tuple((i,v) for i,v in zip(inds,y) if v)

class Proof:
    def __init__(self,replay,certs=None):
        self.replay=replay;self.certs={} if certs is None else certs;self.stats=Counter()
    def verify(self,cert,rows,blocks,d):
        a=[Fraction(0)]*d;b=Fraction(0)
        assert cert
        for entry in cert:
            m=Fraction(entry[-1]);assert m>0
            if entry[0]==0:
                _,i,_=entry;assert 0<=i<len(rows);u,v=rows[i]
            else:
                typ,i,ray,idx,_=entry;assert typ==1 and 0<=i<len(blocks)
                assert 0<=ray<len(blocks[i].rays)
                assert all(0<=j<len(blocks[i].rows[k]) for (k,_),j in zip(blocks[i].rays[ray],idx))
                u,v=blocks[i].reconstruct(ray,idx)
            for j in range(d):a[j]+=m*u[j]
            b+=m*v
        assert not any(a) and b<0
        self.stats['exact']+=1
    def reject(self,tag,rows,keys,blocks,d):
        key=hashlib.sha256(json.dumps((tag,rows,keys),separators=(',',':')).encode()).hexdigest()
        self.stats['queries']+=1
        if key in self.certs:
            self.verify(self.certs[key],rows,blocks,d);return True
        if self.replay:return False
        if not d:
            for i,(a,b) in enumerate(rows):
                if b<0:
                    cert=[[0,i,'1']];self.verify(cert,rows,blocks,d);self.certs[key]=cert;return True
            return False
        from scipy.optimize import linprog
        for _ in range(100):
            R=compress(list(rows)+[r for B in blocks for r in B.cutmap])
            A=np.asarray([a for a,b in R],dtype=float);b=np.asarray([b for a,b in R],dtype=float)
            self.stats['lp']+=1
            p=linprog(np.zeros(d),A_ub=A,b_ub=b,bounds=[(None,None)]*d,method='highs')
            if p.status==2:
                du=linprog(np.ones(len(R)),A_eq=np.vstack((A.T,b)),b_eq=[0]*d+[-1],bounds=(0,None),method='highs')
                if du.success:
                    M=exact_multipliers(R,[i for i,v in enumerate(du.x) if v>1e-10])
                    if M is not None:
                        cert=[]
                        for i,v in M:
                            row=R[i]
                            if row in rows:cert.append([0,rows.index(row),str(v)]);continue
                            j=next(j for j,B in enumerate(blocks) if row in B.cutmap)
                            ray,idx=blocks[j].cutmap[row];cert.append([1,j,ray,idx,str(v)])
                        self.verify(cert,rows,blocks,d);self.certs[key]=cert;return True
                self.stats['uncertified']+=1;return False
            if not p.success:return False
            added=sum(B.separate(p.x) for B in blocks);self.stats['cuts']+=added
            if not added:return False
        self.stats['projection_limit']+=1;return False

class Model:
    def __init__(self,q,F,C,proof,limit):
        self.q=q;self.F=F;self.C=tuple(C);self.proof=proof;self.stats=proof.stats;self.limit=limit;self.nodes=0
        self.es,self.r,self.b,self.rm,self.bm,self.dm,self.hm,_,self.cy,self.allowed=core.setup(q)
        self.n=len(q);self.m=len(self.es);self.allowed=set(self.allowed)
        self.paths,_=allpaths(self.n,self.es)
        self.paths={p:tuple(sorted(s)) for p,s in self.paths.items()}
        for a in range(self.n):self.paths[a,a]=(0,)
        self.s=core.signatures(self.m,self.hm,set(C)|{F});self.z=(0,)*len(self.s[0]);self.d=len(self.z);self.rv=self.val(self.rm)
        self.sing=tuple(i for i in C if not self.dm>>i&1);self.doub=tuple(i for i in C if self.dm>>i&1)
        self.red=tuple(i for i in self.sing if self.rm>>i&1);self.blue=tuple(i for i in self.sing if self.bm>>i&1)
        self.base=[(core.mul(-1,self.rv),-self.n-2)]
        for i in range(self.m):
            if i!=F or self.dm>>i&1:self.base.append((core.mul(-1,self.s[i]),0))
            if self.dm>>i&1:self.base.append((core.sub(core.mul(2,self.s[i]),self.rv),self.n-2))
        if F not in C:self.base.extend(self.emptyF())
        for k in sorted(self.cy):self.base.append((core.sub(self.val(k),self.rv),self.n-k.bit_count()))
        self.base.append((core.mul(-1,self.sumgroups(self.blue)),-1))
        if F not in self.red:self.base.append((core.mul(-1,self.sumgroups(self.red)),-1))
        self.base=compress(self.base);self.cache={}
        self.tag=(q,F,self.C)
    @lru_cache(None)
    def val(self,mask):
        if not mask:return self.z
        b=mask&-mask;return core.add(self.s[b.bit_length()-1],self.val(mask^b))
    def sumgroups(self,g):return self.val(sum(1<<i for i in g))
    def emptyF(self):
        F=self.F
        return [(self.s[F],-1)]+[(self.s[i],0) for i in range(self.m) if self.bm>>i&1 and set(self.es[i])&set(self.es[F])]
    def unitrows(self,units):
        rows=[]
        for i in units:
            if i==self.F and i in self.sing:rows.extend(self.emptyF())
            else:rows.append((self.s[i],0))
        return rows
    def sides(self,i,j=None):return (0,1) if self.F in (i,j) else (-1,)
    def pairkey(self,i,j,side,forb=None):
        i,j=sorted((i,j))
        return ('p',i,j,side,((1<<i)|(1<<j))&~self.dm if forb is None else forb)
    @lru_cache(None)
    def block(self,key):
        z=self.z;s=self.s;rv=self.rv;n=self.n;F=self.F;rows=[]
        if key[0]=='p':
            _,i,j,side,forb=key;fi=side if i==F else 0;fj=side if j==F else 0
            rows=[(z,-1,(-1,0)),(z,-1,(0,-1))]
            if i!=F:rows.append((core.mul(-1,s[i]),0,(1,0)))
            if j!=F:rows.append((core.mul(-1,s[j]),0,(0,1)))
            for x,y in product(range(2),repeat=2):
                a=self.es[i][x^fi];b=self.es[j][y^fj];shift=core.add(s[i] if x else z,s[j] if y else z)
                for p in self.paths.get(core.ed(a,b),()):
                    if not p&forb:rows.append((core.sub(core.add(self.val(p),shift),rv),n-1-p.bit_count()-x-y,(1-2*x,1-2*y)))
        else:
            _,v,i,side=key;fi=side if i==F else 0;forb=(1<<i)&~self.dm
            rows=[(z,-1,(-1,))]
            if i!=F:rows.append((core.mul(-1,s[i]),0,(1,)))
            for x in range(2):
                a=self.es[i][x^fi]
                for p in self.paths.get(core.ed(a,v),()):
                    if not p&forb:rows.append((core.sub(core.add(self.val(p),s[i] if x else z),rv),n-1-p.bit_count()-x,(1-2*x,)))
        return Projection(rows)
    def test(self,units,heavy,pairs,extra=(),probe=()):
        keys=tuple(sorted(set(pairs)|set(probe)))
        rows=compress(list(self.base)+self.unitrows(units)+[(core.mul(-1,self.s[i]),-1) for i in heavy]+list(extra))
        key=(rows,keys)
        if key not in self.cache:self.cache[key]=self.proof.reject(self.tag,rows,keys,[self.block(k) for k in keys],self.d)
        return self.cache[key]
    def options(self,i,j,units,heavy,pairs,extra,forb=None):
        if i in units or j in units or (min(i,j),max(i,j)) not in self.allowed and forb is None:return ()
        return tuple(key for side in self.sides(i,j) if not self.test(units,heavy,pairs,extra,(key:=self.pairkey(i,j,side,forb),)))
    def solve(self,initial_units=(),initial_heavy=(),initial_pairs=(),initial_extra=()):
        st=self.stats;F=self.F;n=self.n;m=self.m
        if self.test(initial_units,initial_heavy,initial_pairs,initial_extra):return True
        @lru_cache(None)
        def rec(units,heavy,pairs,pending,extra):
            self.nodes+=1;st['nodes']+=1
            if self.nodes>self.limit:st['limit']+=1;return False
            if self.test(units,heavy,pairs,extra):return True
            U=set(units);active=tuple(i for i in self.sing if i not in U)
            force={i for p in pairs if p[0]=='p' for i in p[1:3] if i in self.sing}
            if force&U:return True
            E=[];opt={}
            for i,j in combinations(active,2):
                P=self.options(i,j,units,heavy,pairs,extra)
                if P:E.append((i,j));opt[i,j]=P
            sc=[tuple(i for i in cc if i in active) for cc in core.components(m,E) if set(active).intersection(cc)]
            good=[cc for cc in sc if force<=set(cc) and set(cc).intersection(self.red) and set(cc).intersection(self.blue)]
            if not good:st['chaincut']+=1;return True
            if len(sc)>1:
                st['chain_split']+=1
                return all(rec(tuple(sorted(U|(set(active)-set(cc)))),heavy,pairs,pending,extra) for cc in good)
            new=[]
            for v in range(n):
                eligible=[];unbounded=False
                for i in active:
                    if any(not self.test(units,heavy,pairs,extra,(('s',v,i,side),)) for side in self.sides(i)):
                        if i==F:unbounded=True;break
                        eligible.append(i)
                if not unbounded:new.append((core.mul(-1,self.sumgroups(eligible)),-2))
            extra2=compress(list(extra)+new)
            if extra2!=extra:
                if self.test(units,heavy,pairs,extra2):st['sitecut']+=1;return True
                return rec(units,heavy,pairs,pending,extra2)
            full=(1<<m)-1
            C=tuple(i for i in self.C if i not in U or i==F and i in self.doub)
            for blocks in core.partition_masks(self.rm,self.bm,self.dm,self.hm):
                goodmask=True
                for B in blocks:
                    for i,j in product([i for i in C if B&self.rm&(1<<i)],[j for j in C if B&self.bm&(1<<j)]):
                        if set(self.es[i])&set(self.es[j]):continue
                        for bits in product((0,1),repeat=len(blocks)-1):
                            other=self.dm;it=iter(bits)
                            for D in blocks:
                                if D!=B:other|=D&(self.rm if next(it)==0 else self.bm)
                            forb=full^((other|B)&~((1<<i)|(1<<j)))
                            if self.options(i,j,units,heavy,pairs,extra,forb):goodmask=False;break
                        if not goodmask:break
                    if not goodmask:break
                if goodmask:st['masked']+=1;return True
            if pending:
                opts=[]
                for d in pending:
                    poss={i:P for i in active if (P:=self.options(i,d,units,heavy,pairs,extra))}
                    ways=[(p,q) for (i,P),(j,Q) in combinations(poss.items(),2) for p,q in product(P,Q)]
                    if F in poss and F in self.sing:
                        P=poss[F];ways.extend((p,q) for p,q in combinations(P,2) if p[3]!=q[3])
                    opts.append((len(ways),d,ways))
                _,d,ways=min(opts,key=lambda x:(x[0],x[1]));rem=tuple(i for i in pending if i!=d)
                if not rec(tuple(sorted(U|{d})),heavy,pairs,rem,extra):return False
                for p,q in ways:
                    H=tuple(sorted(set(heavy)|{d}));P=tuple(sorted(set(pairs)|{p,q}))
                    if not rec(units,H,P,rem,extra):return False
                st['double_closed']+=1;return True
            E0=[p[1:3] for p in pairs if p[0]=='p' and p[1] in active and p[2] in active]
            assert E0
            root=E0[0][0];cc=next(set(x)&set(active) for x in core.components(m,E0) if root in x)
            if cc!=set(active):
                outside=set(active)-cc
                if not force.intersection(outside):
                    if not rec(tuple(sorted(U|outside)),heavy,pairs,(),extra):return False
                for (i,j),P in opt.items():
                    if (i in cc)==(j in cc):continue
                    for p in P:
                        if not rec(units,heavy,tuple(sorted(set(pairs)|{p})),(),extra):return False
                st['tree_closed']+=1;return True
            st['survivors']+=1;return False
        for i,j in product(self.red,self.blue):
            for p in self.options(i,j,initial_units,initial_heavy,initial_pairs,initial_extra):
                if not rec(initial_units,initial_heavy,tuple(sorted(set(initial_pairs)|{p})),tuple(d for d in self.doub if d not in initial_units and d not in initial_heavy),initial_extra):return False
        return True

def run(a):
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    cp=out/('cert-%d.json.gz'%a.shard)
    certs=json.load(gzip.open(cp,'rt')) if a.mode=='replay' else None
    proof=Proof(a.mode=='replay',certs);records=[]
    for ix,w in enumerate(FRONTIER):
        if ix%a.shards!=a.shard:continue
        q=tuple(map(int,w));base,_,rr=core.solve(q,return_residual=True);es=core.setup(q)[0]
        wanted=[(0,8)] if w=='012437856' else sorted(core.edges(tuple(range(9))))
        assert all(not base[e] for e in wanted)
        for e in wanted:
            F=es.index(e);branches=[C for f,C in rr if f==F];assert branches
            ok=all(Model(q,F,C,proof,a.limit).solve() for C in branches)
            records.append([w,''.join(map(str,e)),ok])
            print(w,e,ok,flush=True)
    if a.mode=='discover':
        with gzip.open(cp,'wt') as f:json.dump(proof.certs,f,separators=(',',':'))
    else:
        expected=json.loads((out/('discover-%d.json'%a.shard)).read_text())
        assert records==expected,'discovery/replay branch mismatch'
    (out/('%s-%d.json'%(a.mode,a.shard))).write_text(json.dumps(records,separators=(',',':')))
    print(a.mode,'shard',a.shard,'closed',sum(x[2] for x in records),'of',len(records),'stats',dict(proof.stats))

def summarize(a):
    rows=sum([json.loads((Path(a.out)/('replay-%d.json'%i)).read_text()) for i in range(a.shards)],[])
    assert len(rows)==127 and len({(w,e) for w,e,_ in rows})==127
    gain=sum(x[2] for x in rows)
    print('EXACT PROJECTED REPLAY further placements',gain,'combined',10844+gain,'remaining',127-gain)
    print('UNRESOLVED',[(w,e) for w,e,ok in rows if not ok])
    print('PASS solver-free exact projected certificate and branch replay')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=('discover','replay','summarize'));p.add_argument('--out',default='projected-proof');p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=4);p.add_argument('--limit',type=int,default=3000);a=p.parse_args()
    if a.mode=='summarize':summarize(a)
    else:run(a)

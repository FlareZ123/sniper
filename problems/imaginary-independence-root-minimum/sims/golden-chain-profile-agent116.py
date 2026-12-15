#!/usr/bin/env python3
"""Joint degree-profile rectangle certificates for six q=8 B=10 residuals.
Generator needs NumPy/SciPy; replay uses the standard library only."""
import argparse,json,time
from itertools import permutations,combinations_with_replacement
from math import comb
from functools import lru_cache
from pathlib import Path
B,Q,R=10,8,12
F,Z=31,28
# C0,C1 are the two residual core vertices, Z0,Z1,Z2 are marks.
# C-to-Z masks, mark edge Z1-Z2, whole-Q outer neighborhood.
SHAPES=[((0,0),0,0),((0,0),0,1),((0,1),0,0),((0,3),0,0),((0,0),1,0),((0,2),1,0)]
@lru_cache(None)
def ch(n,k):return comb(n,k) if 0<=k<=n else 0
res=[(1,0,0,0)]
for j in range(24):
    a,b,c,d=res[-1];res.append((-d,a,b-3*d,c))
@lru_cache(None)
def yr(a,b):return tuple(sum(ch(b,j)*res[a+j][i] for j in range(b+1)) for i in range(4))
def bits(m):return [i for i in range(m.bit_length()) if m>>i&1]
def sub(m):
    s=m
    while True:
        yield s
        if not s:break
        s=(s-1)&m
def shape(rows,ze):
    adj=[3,3,4,8,16]
    for i,m in enumerate(rows):
        adj[i]|=m<<2
        for j in bits(m):adj[j+2]|=1<<i
    if ze:adj[3]|=16;adj[4]|=8
    cl=[int(all((m&adj[i])==m for i in bits(m))) for m in range(32)]
    assert max(m.bit_count() for m in range(32) if cl[m])==2
    return cl,[m for m in range(32) if cl[m] and m.bit_count()==2]
@lru_cache(None)
def cases():
    groups={}
    for k,(rows,ze,ww) in enumerate(SHAPES):
        cl,maxcl=shape(rows,ze)
        for p in permutations(range(5)):
            if ww and p[-1]!=0:continue
            W=tuple(sum(1<<j for j in p[l:]) for l in range(6))
            sig=tuple((w.bit_count(),sum(cl[s] for s in sub(w) if s.bit_count()==2)) for w in W)
            bounds=[7]*5
            if ww:bounds[-1]=8
            for s in range(1,32):
                if cl[s] and (s&Z==s or any(s&j==0 for j in maxcl)):
                    i=min(p.index(j) for j in bits(s));bounds[i]=min(bounds[i],Q-s.bit_count())
            groups.setdefault((sig,tuple(bounds),bool(ww)),[]).append((k,p))
    out=[]
    for (sig,bounds,univ),mem in sorted(groups.items()):
        ds=tuple(d+(8,) for d in combinations_with_replacement(range(9),5)
                 if all(x<=b for x,b in zip(d,bounds)) and (not univ or d[-1]==8))
        if ds:out.append((sig,bounds,univ,ds,mem))
    assert len(out)==47 and sum(len(c[3]) for c in out)==34172 and sum(len(c[4]) for c in out)==624
    return out
class Joint:
    def __init__(self,sig,ds):
        self.sig=sig;self.ds=ds;L=6;om=tuple(2 if e else 1 if v else 0 for v,e in sig)
        self.labels=[];self.x={};self.y={};self.z={};self.xg={};self.yg={}
        self.e=[];self.eb=[];self.u=[];self.ub=[];self.px={};self.py={}
        def var(l):i=len(self.labels);self.labels.append(l);return i
        for d in ds:self.z[d]=var(('z',d))
        self.eq({i:1 for i in self.z.values()},1)
        for a in range(Q+1):
            for j in range(L):
                p=tuple(ch(d[j],a)-(ch(d[j-1],a) if j else 0) for d in ds)
                if not any(p):continue
                bs=list(range(min(B,R-a-om[j])+1))
                if a==0:bs=[B]
                if a==Q:bs=[0]
                self.xg[a,j]=bs;self.px[a,j]=p
                for b in bs:self.x[a,j,b]=var(('x',a,j,b))
                self.eq({self.x[a,j,b]:1 for b in bs}|{self.z[d]:-v for d,v in zip(ds,p) if v},0)
        maxd=[max(d[j] for d in ds) for j in range(L)]
        mind=[min(d[j] for d in ds) for j in range(L)]
        for t in range(1,B+1):
            for j in range(L):
                dmax=min(maxd[j],R-t-om[j],Q-1);vs=list(range(dmax+1))
                self.yg[t,j]=vs;self.py[t,j]=ch(B,t)
                for v in vs:self.y[t,j,v]=var(('y',t,j,v))
                self.eq({self.y[t,j,v]:1 for v in vs},ch(B,t))
                for a in range(1,maxd[j]+1):
                    row={self.x[a,l,b]:ch(b,t) for l in range(j+1) for b in self.xg.get((a,l),[]) if b>=t}
                    row.update({self.y[t,j,v]:-ch(v,a) for v in vs if v>=a})
                    if row:self.eq(row,0)
                for v in range(mind[j]+1,dmax+1):
                    self.le({self.y[t,j,k]:1 for k in vs if k>=v}|{self.z[d]:-ch(B,t) for d in ds if d[j]>=v},0)
        for j in range(L):
            for a in range(1,maxd[j]):
                for b in range(1,B+1):
                    left={self.x[a,l,k]:-(maxd[j]-a) for l in range(j+1) for k in self.xg.get((a,l),[]) if k>=b}
                    right={self.x[a+1,l,k]:a+1 for l in range(j+1) for k in self.xg.get((a+1,l),[]) if k>=b}
                    if right:self.le(left|right,0)
        for (t,j),vs in self.yg.items():
            if (t+1,j) in self.yg:
                for v in self.yg[t+1,j][1:]:
                    self.le({self.y[t,j,k]:-(B-t) for k in vs if k>=v}|{self.y[t+1,j,k]:t+1 for k in self.yg[t+1,j] if k>=v},0)
            if j+1<L:
                gaps=sorted(set(d[j+1]-d[j] for d in ds))
                for v in range(1,maxd[j+1]+1):
                    right={self.y[t,j+1,k]:1 for k in self.yg[t,j+1] if k>=v}
                    if right:
                        for gap in gaps:
                            if gap>=v:break
                            self.le({self.y[t,j,k]:-1 for k in vs if k>=v-gap}|right|{self.z[d]:-ch(B,t) for d in ds if d[j+1]-d[j]>gap},0)
                    left={self.y[t,j,k]:1 for k in vs if k>=v}
                    if left:self.le(left|{self.y[t,j+1,k]:-1 for k in self.yg[t,j+1] if k>=v},0)
        for k0 in range(4):
            row={}
            for (a,j,b),i in self.x.items():
                v,e=sig[j];r0=yr(a,b)[k0]+v*yr(a+1,b)[k0]+e*yr(a+2,b)[k0]
                if r0:row[i]=r0
            self.eq(row,0)
        self.n=len(self.labels)
    def eq(self,r,v):self.e.append(r);self.eb.append(v)
    def le(self,r,v):self.u.append(r);self.ub.append(v)
    def matrix(self,rr,n):
        from scipy.sparse import coo_matrix
        a,b,d=[],[],[]
        for i,r in enumerate(rr):
            for j,v in r.items():
                if v:a.append(i);b.append(j);d.append(v)
        return coo_matrix((d,(a,b)),shape=(len(rr),n)).tocsr()
    def solve(self):
        import numpy as np
        from scipy.optimize import linprog
        n=self.n;es=self.e[:-4]+[r|{n+2*i:1,n+2*i+1:-1} for i,r in enumerate(self.e[-4:])]
        obj=np.zeros(n+8);obj[-8:]=1
        return linprog(obj,A_eq=self.matrix(es,n+8),b_eq=self.eb,A_ub=self.matrix(self.u,n+8),
                       b_ub=self.ub,bounds=(0,None),method='highs-ipm',options={'time_limit':90})
    def check(self,eq,ub):
        assert len(eq)==len(self.e) and len(ub)==len(self.u)
        assert all(type(v) is int for v in eq+ub) and all(v<=0 for v in ub)
        coef=[0]*self.n;lo=sum(x*y for x,y in zip(eq,self.eb))+sum(x*y for x,y in zip(ub,self.ub))
        for rows,muls in [(self.e,eq),(self.u,ub)]:
            for row,m in zip(rows,muls):
                if m:
                    for i,v in row.items():coef[i]+=m*v
        hi=0;seen=set()
        for (a,j),g in self.xg.items():
            idx=[self.x[a,j,b] for b in g];assert not seen.intersection(idx);seen.update(idx)
            c=max(coef[i] for i in idx)
            for d,p in zip(self.ds,self.px[a,j]):coef[self.z[d]]+=c*p
        for (t,j),vs in self.yg.items():
            idx=[self.y[t,j,v] for v in vs];assert not seen.intersection(idx);seen.update(idx)
            hi+=self.py[t,j]*max(coef[i] for i in idx)
        assert not seen.intersection(self.z.values())
        hi+=max(coef[i] for i in self.z.values());seen.update(self.z.values())
        assert seen==set(range(self.n));return lo,hi,lo-hi
    def cert(self,z):
        if not z.success or z.fun<1e-8:return None
        for scale in [10**5,10**6,10**7,10**8,10**9,10**10]:
            e=[round(float(v)*scale) for v in z.eqlin.marginals]
            u=[min(0,round(float(v)*scale)) for v in z.ineqlin.marginals]
            lo,hi,m=self.check(e,u)
            if m>0:return {'eq':[(i,v) for i,v in enumerate(e) if v],
                           'ub':[(i,v) for i,v in enumerate(u) if v],'lo':lo,'hi':hi,'margin':m}
        return None
def expand(pairs,n):
    out=[0]*n
    for i,v in pairs:
        assert type(i) is int and type(v) is int and 0<=i<n and v!=0 and out[i]==0
        out[i]=v
    return out
def generate(i):
    sig,bd,univ,ds,mem=cases()[i];out=[];pending=[tuple(range(len(ds)))];start=time.monotonic()
    while pending:
        inds=pending.pop();m=Joint(sig,tuple(ds[j] for j in inds));z=m.solve();v=m.cert(z)
        if v:
            out.append({'inds':inds,**v})
            print(i,'cert',len(inds),v['margin'],len(pending),flush=True);continue
        if len(inds)==1:
            out.append({'inds':inds,'unresolved':True})
            print(i,'UNRESOLVED',ds[inds[0]],z.status,z.fun,flush=True);continue
        opts=[]
        for j in range(5):
            vals=sorted(set(ds[k][j] for k in inds))
            for v0 in vals[:-1]:
                a=tuple(k for k in inds if ds[k][j]<=v0);b=tuple(k for k in inds if ds[k][j]>v0)
                if z.x is not None:
                    mass=sum(float(z.x[m.z[ds[k]]]) for k in a)
                    score=min(mass,1-mass)+0.25*min(len(a),len(b))/len(inds)
                else:score=min(len(a),len(b))/len(inds)
                opts.append((score,j,v0,a,b))
        _,j,v0,a,b=max(opts);pending.extend([b,a])
        print(i,'split',len(inds),j,v0,len(pending),flush=True)
    print(i,'done',len(out),'seconds',round(time.monotonic()-start,2),flush=True)
    return {'group':i,'leaves':out}
def replay(records,required):
    assert [r['group'] for r in records]==required
    total=certs=0;unresolved=[];minimum=None
    for r in records:
        i=r['group'];sig,bd,univ,ds,mem=cases()[i];covered=[]
        for c in r['leaves']:
            inds=c['inds'];assert inds and all(type(j) is int and 0<=j<len(ds) for j in inds)
            covered.extend(inds)
            if c.get('unresolved'):
                assert len(inds)==1;unresolved.append((i,ds[inds[0]]));continue
            m=Joint(sig,tuple(ds[j] for j in inds))
            lo,hi,margin=m.check(expand(c['eq'],len(m.e)),expand(c['ub'],len(m.u)))
            assert (lo,hi,margin)==(c['lo'],c['hi'],c['margin']) and margin>0
            total+=len(inds);certs+=1;minimum=margin if minimum is None else min(minimum,margin)
        assert sorted(covered)==list(range(len(ds)))
    print('EXACT coverage',total,'profiles',certs,'certificates min margin',minimum,'unresolved',unresolved,flush=True)
    assert not unresolved
    print('PASS',len(required),'joint chain groups',flush=True)
def main():
    ap=argparse.ArgumentParser();ap.add_argument('certificate',type=Path)
    ap.add_argument('--generate',action='store_true');ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--shards',type=int,default=1);args=ap.parse_args()
    assert 0<=args.shard<args.shards
    required=list(range(len(cases())))[args.shard::args.shards]
    if args.generate:
        records=[]
        for i in required:
            records.append(generate(i));args.certificate.write_text(json.dumps(records,separators=(',',':')))
    replay(json.loads(args.certificate.read_text()),required)
if __name__=='__main__':main()

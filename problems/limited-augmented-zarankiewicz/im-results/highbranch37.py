#!/usr/bin/env python3
"""Exact adaptive branch proof on high-row profile relaxations.
Every pruning LP is checked with rational arithmetic; branch choices may
use a floating solution. Integral row assignments are tested by exact
perfect matching on the literal occupied holes. A no-match leaf at that
assignment is removed by a complete first-differing-coordinate split.
"""
from high37 import *
from functools import lru_cache
from itertools import permutations
from pathlib import Path
from collections import Counter
from concurrent.futures import ProcessPoolExecutor

H=tuple(P)+tuple(T);HI={h:i for i,h in enumerate(H)}

def matching(base,rows):
    m=len(base);holes=[6*i+j for i,(b,s) in enumerate(zip(base,rows)) for j in SCOLS[s] if not b>>j&1]
    adj=[0]*len(holes)
    for i,a in enumerate(holes):
        x,j=divmod(a,6)
        for k in range(i+1,len(holes)):
            y,q=divmod(holes[k],6)
            if x!=y and j!=q and rows[x]>>q&1 and rows[y]>>j&1:continue
            if any(all(rows[r]>>c&1 for r,c in ((z,l),(z,j),(z,q),(x,l),(y,l))) for z in range(m) if z not in (x,y) for l in range(6) if l not in (j,q)):continue
            adj[i]|=1<<k;adj[k]|=1<<i
    @lru_cache(None)
    def go(mask):
        if not mask:return ()
        if mask.bit_count()%2:return None
        vs=[i for i in range(len(holes)) if mask>>i&1]
        i=min(vs,key=lambda j:(adj[j]&mask).bit_count());a=adj[i]&mask
        while a:
            bit=a&-a;k=bit.bit_length()-1;a^=bit
            tail=go(mask^(1<<i)^bit)
            if tail is not None:return ((holes[i],holes[k]),)+tail
        return None
    res=go((1<<len(holes))-1)
    return res,go.cache_info().currsize

class Branch:
    def __init__(self,m,regime,h,target,base=None,tight=False):
        self.m=m;self.regime=regime;self.h=h;self.target=target;self.base=base
        deficit=sum(h or ())-((3*m+15)//2+2*target-4*m)
        minsize=max(1,4-deficit) if tight and h is not None else 1
        A,B,be,bu,p,N,req=build(m,regime,h,base=base,minsize=minsize)
        self.A=vstack([A,csc_matrix(p.reshape(1,-1))],format='csc');self.be=be+[target];self.B=B;self.bu=bu;self.p=p;self.N=N
        self.req=[tuple((HI[H],lim) for H,lim in rr) for rr in req]
        self.occ=[tuple(i for i,h in enumerate(H) if h&name[2]==h) if name[0]=='x' else () for name in N]
        self.ep=[tuple((name[2],j) for j in SCOLS[name[2]] if not name[1]>>j&1) if name[0]=='x' else ((name[1],name[2]),(name[3],name[4])) for name in N]
        self.X=[i for i,name in enumerate(N) if name[0]=='x'];self.Y=[i for i,name in enumerate(N) if name[0]=='y']
        self.perm=[]
        for p0 in permutations(range(6)):
            if h is not None and any(h[i]!=h[p0[i]] for i in range(6)):continue
            act=lambda S:sum(1<<p0[j] for j in SCOLS[S])
            if base is not None and Counter(act(b) for b in base)!=Counter(base):continue
            self.perm.append(tuple(HI[act(s)] for s in H))
        self.tag=f'{m}-{target}-{regime}-'+(''.join(map(str,h)) if h is not None else 'all')+('' if base is None else '-'+'.'.join(map(str,base)))
        self.nodes=0;self.leaves=0;self.nogood=0;self.sym=0;self.maxdepth=0;self.seen=set();self.start=time.time()
        self.out=open(f'branch-{self.tag}.jsonl','w',buffering=1)
    def canonical(self,L,U):
        return min((tuple(L[i] for i in p),tuple(U[i] for i in p)) for p in self.perm)
    def build(self,L,U,lo,hi):
        X=[i for i in self.X if hi.get(i,1)>0 and all(U[j]>0 for j in self.occ[i])]
        Y=[i for i in self.Y if hi.get(i,1)>0 and all(L[j]<=lim for j,lim in self.req[i])]
        while True:
            ex={a for i in X for a in self.ep[i]}
            YY=[i for i in Y if all(a in ex for a in self.ep[i])];ey={a for i in YY for a in self.ep[i]}
            XX=[i for i in X if all(a in ey for a in self.ep[i])]
            if len(XX)==len(X) and len(YY)==len(Y):break
            X,Y=XX,YY
        cols=X+Y;idx={i:j for j,i in enumerate(cols)}
        if any(v>0 and i not in idx for i,v in lo.items()):return None
        if not X:return None
        E=self.A[:,cols];V=self.B[:,cols];be=self.be;bu=list(self.bu)
        ar=[];ac=[];av=[]
        def add(coeff,rhs):
            r=len(bu)-len(self.bu);bu.append(rhs)
            for i,v in coeff:ar.append(r);ac.append(i);av.append(v)
        for j in range(len(H)):
            if U[j]<self.m:add(((idx[i],1) for i in X if j in self.occ[i]),U[j])
            if L[j]>0:add(((idx[i],-1) for i in X if j in self.occ[i]),-L[j])
        for i,k in sorted(lo.items()):
            if i in idx and k>0:add(((idx[i],-1),),-k)
        for i,k in sorted(hi.items()):
            if i in idx:add(((idx[i],1),),k)
        W=coo_matrix((av,(ar,ac)),shape=(len(bu)-len(self.bu),len(cols)),dtype=np.int64).tocsc()
        V=vstack([V,W],format='csc')
        return E,V,be,bu,self.p[cols],cols,X,Y
    def write(self,kind,*a):self.out.write(json.dumps([kind,*a],separators=(',',':'))+'\n')
    def go(self,L,U,lo,hi,depth=0):
        if any(a>b for a,b in zip(L,U)) or any(lo.get(i,0)>v for i,v in hi.items()):return
        self.nodes+=1;self.maxdepth=max(self.maxdepth,depth)
        if not lo and not hi:
            L,U=self.canonical(L,U)
            if (L,U) in self.seen:self.sym+=1;self.write('sym',L,U);return
            self.seen.add((L,U))
        state=[L,U,sorted(lo.items()),sorted(hi.items())]
        data=self.build(L,U,lo,hi)
        if data is None:self.leaves+=1;self.write('leaf',*state,'removed');return
        A,B,be,bu,c,cols,X,Y=data
        bd,cert,x=solve(A,B,be,bu,c,True)
        if self.nodes%100==0 or self.nodes==1:print(self.tag,'nodes',self.nodes,'leaves',self.leaves,'sym',self.sym,'nomatch',self.nogood,'depth',depth,'seconds',round(time.time()-self.start),flush=True)
        if bd is None or bd<self.target:
            self.leaves+=1;self.write('leaf',*state,'infeasible' if bd is None else str(bd),cert);return
        nocc=[0.0]*len(H);idx={j:i for i,j in enumerate(cols)}
        for i in X:
            for j in self.occ[i]:nocc[j]+=x[idx[i]]
        score=defaultdict(float)
        for i in Y:
            w=x[idx[i]]
            if w<=1e-8:continue
            for j,lim in self.req[i]:
                if L[j]<=lim<U[j] and nocc[j]>lim+1e-8:score[j,lim]+=w*min(1.0,nocc[j]-lim)
        if score:
            j,lim=max(score,key=lambda j:score[j]);a=list(U);a[j]=lim;b=list(L);b[j]=lim+1
            self.write('split-H',*state,j,lim);self.go(L,tuple(a),lo,hi,depth+1);self.go(tuple(b),U,lo,hi,depth+1);return
        frac=[(i,x[idx[i]]) for i in X if abs(x[idx[i]]-round(x[idx[i]]))>1e-7]
        if frac:
            i,w=max(frac,key=lambda a:min(a[1]%1,1-a[1]%1));k=int(np.floor(w))
            assert lo.get(i,0)<=k<hi.get(i,self.m*6+1)
            self.write('split-x',*state,i,k);self.go(L,U,lo,{**hi,i:k},depth+1);self.go(L,U,{**lo,i:k+1},hi,depth+1);return
        # All row counts appear integral; validate rounded row assignment exactly.
        values={i:round(float(x[idx[i]])) for i in X if round(float(x[idx[i]]))>0}
        base=[];rows=[]
        for i,v in values.items():_,b,s=self.N[i];base.extend([b]*v);rows.extend([s]*v)
        assert len(base)==self.m and sum(b.bit_count() for b in base)==(3*self.m+15)//2
        assert sum((s^b).bit_count() for b,s in zip(base,rows))==2*self.target
        assert all((b&c).bit_count()<=1 for b,c in combinations(base,2))
        assert all(L[j]<=sum(h&s==h for s in rows)<=U[j] for j,h in enumerate(H))
        if self.h is not None:assert tuple(rows.count(s) for s in S5)==self.h and 63 not in rows
        assert all(lo.get(i,0)<=v<=hi.get(i,self.m*6) for i,v in values.items())
        E,nodes=matching(base,rows)
        if E is not None:
            from exact37 import check
            check(base,E,self.target)
            result={'m':self.m,'target':self.target,'base':base,'rows':rows,'edges':E,'high':self.h,'regime':self.regime}
            Path(f'witness-{self.tag}.json').write_text(json.dumps(result));print('FOUND',self.tag,result,flush=True);raise RuntimeError('Witness above target')
        self.nogood+=1;self.write('nomatch',*state,sorted(values.items()),nodes)
        # Cover the complement of this row assignment, partitioning by the
        # first positive row coordinate that differs. The total row count m
        # implies that if all these coordinates agree, every other row
        # coordinate is zero. No actual matching lifts that vector.
        aa=dict(lo);bb=dict(hi)
        for i,v in sorted(values.items()):
            if aa.get(i,0)<v:self.go(L,U,aa,{**bb,i:v-1},depth+1)
            if bb.get(i,self.m*6)>v:self.go(L,U,{**aa,i:v+1},bb,depth+1)
            aa={**aa,i:v};bb={**bb,i:v}
    def run(self):
        L=tuple(max(sum(h&s==h for h0,s in zip(self.h or (0,)*6,S5) for _ in range(h0)),sum(h&b==h for b in self.base or ())) for h in H)
        U=(self.m,)*len(H);self.go(L,U,{},{});self.out.close()
        print('DONE',self.tag,'nodes',self.nodes,'leaves',self.leaves,'sym',self.sym,'nomatch',self.nogood,'depth',self.maxdepth,'seconds',round(time.time()-self.start),flush=True)
        return self.tag,self.nodes,self.leaves,self.sym,self.nogood

def run_task(a):
    (m,regime,h),target=a
    return Branch(m,regime,tuple(h),target).run()

def main():
    m=int(sys.argv[1]);target=int(sys.argv[2]);tasks=[]
    for line in open(f'high{m}-{target}.jsonl'):
        t,b,ce=json.loads(line)
        if b not in ('empty','infeasible') and Q(b)>=target:tasks.append((t,target))
    if len(sys.argv)>3:tasks=tasks[int(sys.argv[3]):int(sys.argv[3])+1]
    print('branch tasks',len(tasks),flush=True)
    with ProcessPoolExecutor(max_workers=4) as pool:
        for r in pool.map(run_task,tasks,chunksize=1):print('RESULT',r,flush=True)
if __name__=='__main__':assert __debug__;main()

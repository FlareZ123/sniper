#!/usr/bin/env python3
"""A11 exact mixed-area and difference-body cuts on the A7 midpoint model.
Guide leaves choose branches only. Replay needs no numerical optimizer.
See difference-body-width-agent11.md and mixed-difference-cuts-agent11.md.
"""
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter,defaultdict
from math import ceil
from pathlib import Path
import argparse,base64,json,time,hashlib
import profile_range7 as p

Q=p.Q
old_width=p.width_cap
old_height=p.height_cap

def width_cap(T):
    z=old_width(T)
    if T<=F(3,8):
        q=2*T+8*T*T-F(5,3)
        assert q>=0
        v=F(9,8)*q*q
        k=0
        while F(k,1000)**3<v:k+=1
        z=min(z,F(k,1000))
    return z

@lru_cache(maxsize=8192)
def height_cap(T,Wgrid):
    H=old_height(T,Wgrid)
    d=F(Wgrid,1000)-1
    if T<=F(3,8) and 0<=d<=F(1,2):
        H=min(H,2*T+8*T*T-F(7,6)-F(2,3)*d*p.sqfloor(2*d))
    return F(ceil(H*10**6),10**6)

p.width_cap=width_cap
p.height_cap=height_cap

@lru_cache(maxsize=1024)
def hull(g):
    pts=sorted(set(g))
    def cross(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def half(ps):
        out=[]
        for a in ps:
            while len(out)>1 and cross(out[-2],out[-1],a)<=0:out.pop()
            out.append(a)
        return out
    return tuple(half(pts)[:-1]+half(reversed(pts))[:-1])

@lru_cache(maxsize=1024)
def edges(g):
    h=hull(g)
    return tuple((b[0]-a[0],b[1]-a[1]) for a,b in zip(h,h[1:]+h[:1]))

@lru_cache(maxsize=1024)
def area(g):
    h=hull(g)
    return sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(h,h[1:]+h[:1]))/2

# Upper envelope of a finite collection of rational affine functions.
def envelope(lines):
    best={}
    for a,b in lines:best[a]=max(best.get(a,b),b)
    st=[]
    for a,b in sorted(best.items()):
        while st:
            c,d,l=st[-1];x=(d-b)/(a-c)
            if l is None or x>l:break
            st.pop()
        st.append((a,b,x if st else None))
    return st

@lru_cache(maxsize=16384)
def interval(g,h,T):
    # 2 V(Q_g,S_delta Q_h) = sum_e max_{v in Q_h} det(v,e).
    # All actual slopes |beta_i|<=2T, so |delta|<=4T.
    es=edges(g);vs=hull(h);cap=2*T
    fs=[envelope([(-dx*x,dy*x-dx*y) for x,y in vs]) for dx,dy in es]
    lo,hi=-4*T,4*T
    bp=sorted({lo,hi}|{x for f in fs for a,b,x in f if x is not None and lo<x<hi})
    val=[sum(max(a*x+b for a,b,_ in f) for f in fs) for x in bp]
    good=[]
    for i,x in enumerate(bp):
        if val[i]<=cap:good.append(x)
        if i and (val[i-1]<cap<val[i] or val[i]<cap<val[i-1]):
            good.append(bp[i-1]+(x-bp[i-1])*(cap-val[i-1])/(val[i]-val[i-1]))
    return None if not good else (min(good),max(good))

class DifferenceBox(p.ProfileBox):
    def __init__(self,m,A):
        super().__init__(m,A)
        self.cuts=[]
        self.pair_impossible=False
        if self.impossible:return
        self.base_n=self.n
        self.gs=tuple(self.graphs)
        self.es=[edges(g) for g in self.gs]
        # Necessary original (not rounded) pairwise mixed-area constraints.
        for j in range(1,len(self.gs)):
            for i in range(j):
                b=interval(self.gs[i],self.gs[j],m.target)
                if b is None:
                    self.pair_impossible=True;self.impossible=True;return
                v={};self.beta(v,j,F(1));self.beta(v,i,F(-1))
                self.row(v,b[1]);self.row({k:-q for k,q in v.items()},-b[0])
        T=m.target
        self.ma_cap=2*T+self.R*self.H
        self.da_cap=2*T+8*T*T+4*self.R*self.H
        # When the original support is longer than the rounded knot span,
        # subtract the mandatory difference-body tail outside that span.
        d=self.Wmin-1
        if d>0 and d<=F(1,2) and self.Wmin>self.w:
            self.da_cap-=p.sqfloor(2*d)*(self.Wmin-self.w)**2/(2*d)

    def row(self,d,b):
        self.rows.append((tuple(sorted((j,F(v)) for j,v in d.items() if v)),F(b)))

    def beta(self,v,i,k):
        if i:
            e=2*self.N+2*(i-1)
            v[e]=v.get(e,F(0))-k;v[e+1]=v.get(e+1,F(0))+k

    def addcut(self,cut):
        """Integer indices only; regenerate and validate every row exactly."""
        N=self.N;X=self.X
        if cut[0]=='D':
            steps=cut[1]
            assert len(steps)==2*(N-1) and set(steps)<=set('01') and steps.count('0')==N-1
            i,j=0,N-1;v=defaultdict(F)
            for step in steps:
                a,b=i,j
                if step=='0':i+=1
                else:j-=1
                assert 0<=i<N and 0<=j<N
                dx=X[i]-X[j]-X[a]+X[b];assert dx>0
                v[a]+=dx;v[N+b]-=dx;v[i]+=dx;v[N+j]-=dx
            assert i==N-1 and j==0
            self.row(v,self.da_cap)
        else:
            assert cut[0]=='M' and len(cut)==4
            _,i,sgn,inds=cut
            assert type(i) is int and 0<=i<len(self.gs) and sgn in (-1,1)
            assert len(inds)==len(self.es[i]) and all(type(k) is int and 0<=k<N for k in inds)
            v=defaultdict(F);const=F(0)
            for (dx,dy),k in zip(self.es[i],inds):
                dx*=sgn;dy*=sgn
                const+=dy*X[k]
                self.beta(v,i,dx*X[k]);v[(N+k) if dx>0 else k]-=dx
            cap=self.ma_cap if sgn==1 else min(2*self.mod.target+2*area(self.gs[i]),8*self.mod.target**2)+self.R*self.H
            self.row(v,cap-const)
        self.cuts.append(cut)

    def propose(self,R):
        import numpy as np
        N=self.N;X=np.array(self.X,float);U=R.x[:N];L=R.x[N:2*N]
        # Upper Minkowski chain of the numerical slice polygon minus itself.
        su=np.diff(U)/np.diff(X);sl=np.diff(L)/np.diff(X)
        i,j=0,N-1;steps=[];ad=0.
        while i<N-1 or j>0:
            a,b=i,j
            if j==0 or (i<N-1 and su[i]>=sl[j-1]):i+=1;steps.append('0')
            else:j-=1;steps.append('1')
            ad+=(X[i]-X[j]-X[a]+X[b])*(U[a]-L[b]+U[i]-L[j])
        out=[]
        if ad>float(self.da_cap)+1e-8:out.append((ad-float(self.da_cap),['D',''.join(steps)]))
        for i,es in enumerate(self.es):
            beta=0. if i==0 else R.x[2*N+2*(i-1)+1]-R.x[2*N+2*(i-1)]
            for sign in [1,-1]:
                inds=[];val=0.
                for dx,dy in es:
                    dx=float(dx)*sign;dy=float(dy)*sign
                    s=(dy+beta*dx)*X-dx*(L if dx>0 else U)
                    k=int(np.argmax(s));val+=s[k];inds.append(k)
                cap=self.ma_cap if sign==1 else min(2*self.mod.target+2*area(self.gs[i]),8*self.mod.target**2)+self.R*self.H
                if val>float(cap)+1e-8:out.append((val-float(cap),['M',i,sign,inds]))
        return [c for _,c in sorted(out,reverse=True) if c not in self.cuts][:4]

    def solve(self):
        import numpy as np
        from scipy.optimize import linprog
        from scipy.sparse import csr_matrix,hstack
        for trial in range(9):
            ii=[];vv=[];ptr=[0];rhs=[]
            for d,b in self.rows:
                ii.extend(j for j,k in d);vv.extend(float(k) for j,k in d);ptr.append(len(ii));rhs.append(float(b))
            mat=csr_matrix((np.array(vv),ii,ptr),shape=(len(self.rows),self.n))
            R=linprog(np.array(self.c,float),A_ub=mat,b_ub=np.array(rhs),bounds=[(-float(self.B),float(self.B))]*self.n,method='highs')
            if R.success:
                if R.fun>=float(self.target)-1e-8:
                    w=[(i,k) for i,v in enumerate(R.ineqlin.marginals) if v<0 and (k:=int(round(-float(v)*Q)))>0]
                    lb=self.dual(w)
                    if lb>=self.mod.target:return R,lb,w,False
                if trial==8:return R,None,None,False
                cuts=self.propose(R)
                if not cuts:return R,None,None,False
                for c in cuts:self.addcut(c)
                continue
            # Exact phase-I certification; never prune on numerical status.
            mat2=hstack([mat,csr_matrix(-np.ones((len(self.rows),1)))],format='csr')
            r=linprog(np.r_[np.zeros(self.n),1.],A_ub=mat2,b_ub=np.array(rhs),bounds=[(-float(self.B),float(self.B))]*self.n+[(0,None)],method='highs')
            if r.success:
                w=[(i,k) for i,v in enumerate(r.ineqlin.marginals) if v<0 and (k:=int(round(-float(v)*Q)))>0]
                lb=self.phase(w)
                if lb>0:return R,lb,w,True
            return R,None,None,False
        raise AssertionError('unreachable')

def generate(m,A,limit,depth_limit=100):
    stack=[(A,0)];raw=bytearray();lits=[];counts=Counter();low=None
    while stack:
        A,depth=stack.pop();A=m.restrict(A)
        if len(raw)>=limit or depth>depth_limit:raise RuntimeError(('unfinished',len(raw),len(stack)+1,depth,A))
        if A is None:raw.append(63);counts['empty']+=1;continue
        b=DifferenceBox(m,A)
        if b.impossible:raw.append(62);counts['pair' if b.pair_impossible else 'profile']+=1;continue
        R,lb,w,phase=b.solve()
        if w is not None:
            raw.append(61 if phase else 0);counts['phase' if phase else 'dual']+=1
            if not phase:low=lb if low is None else min(low,lb)
            counts['cuts']+=len(b.cuts);lits.append([b.cuts,w]);continue
        rad=max((d-c for g,o,c,d in A),default=F(0));g=None
        if R.success and rad<=F(1,100) and R.fun<float(m.target)+.0001 and len(A)<18:
            g,gap=p.choose_graph(b,R)
            if gap<=.00005:g=None
        if g is not None:raw.append(64+g);counts['add']+=1;k='add'
        else:
            if rad==0:raise RuntimeError(('unresolved exact shift',A,lb))
            g=max(range(len(A)),key=lambda i:A[i][3]-A[i][2]);assert g<60
            raw.append(1+g);counts['split']+=1;k='split'
        stack.extend(reversed([(c,depth+1) for c in m.children(A,k,g)]))
    return bytes(raw),lits,counts,low

def verify(m,A,raw,lits):
    stack=[A];it=iter(lits);counts=Counter();low=None
    for t in raw:
        assert stack;A=m.restrict(stack.pop())
        if A is None:assert t==63;counts['empty']+=1;continue
        assert t!=63
        if t in (0,61,62):
            b=DifferenceBox(m,A)
            if t==62:assert b.impossible;counts['pair' if b.pair_impossible else 'profile']+=1;continue
            assert not b.impossible
            cuts,w=next(it)
            for cut in cuts:b.addcut(cut)
            counts['cuts']+=len(cuts)
            if t==61:assert b.phase(w)>0;counts['phase']+=1
            else:
                lb=b.dual(w);assert lb>=m.target;counts['dual']+=1
                low=lb if low is None else min(low,lb)
        else:
            assert 1<=t<=60 or t>=64;k,g=('add',t-64) if t>=64 else ('split',t-1)
            counts[k]+=1;stack.extend(reversed(m.children(A,k,g)))
    assert not stack and next(it,None) is None
    return counts,low

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--target',default='37/100');ap.add_argument('--guide',default=str(Path(__file__).with_name('global3625_skeleton.json')));ap.add_argument('--out',required=True);ap.add_argument('--part',type=int,default=0);ap.add_argument('--parts',type=int,default=1);ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=10**9);ap.add_argument('--limit',type=int,default=50000);ap.add_argument('--verify',action='store_true');ap.add_argument('--resume',action='store_true');ap.add_argument('--no-c1',action='store_true');a=ap.parse_args()
    m=p.Model(F(a.target),use_c1=not a.no_c1);assert 0<=a.part<a.parts
    assert m.D<=4*F(json.loads(Path(a.guide).read_text())['target'])-1
    print('DIFFERENCE TARGET',m.target,'width',m.Wlo,1+m.D,'height',height_cap(m.target,1000),'part',a.part,a.parts,flush=True)
    records={};counts=Counter();low=None;started=time.monotonic();done=0
    if a.verify or a.resume:
        for line in open(a.out):
            r=json.loads(line);assert r[0] not in records;records[r[0]]=r
    out=None if a.verify else open(a.out,'a' if a.resume else 'w')
    for idx,path,A in p.guide_leaves(a.guide):
        if idx%a.parts!=a.part or idx<a.start or idx>=a.stop:continue
        if idx in records:
            r=records.pop(idx);assert r[1]==path;raw=base64.b64decode(r[2],validate=True);c,lb=verify(m,A,raw,r[3])
        else:
            assert not a.verify,('missing guide leaf',idx)
            try:raw,lits,c,lb=generate(m,A,a.limit)
            except RuntimeError as e:print('UNRESOLVED GUIDE',idx,path,e,flush=True);raise
            out.write(json.dumps([idx,path,base64.b64encode(raw).decode(),lits],separators=(',',':'))+'\n');out.flush()
        counts.update(c);low=lb if low is None else min(low,lb) if lb is not None else low;done+=1
        if done%100==0:print('DIFFERENCE',done,idx,dict(counts),'min',float(low) if low is not None else None,'sec',round(time.monotonic()-started,1),flush=True)
    assert not records
    if out:out.close()
    print('DIFFERENCE', 'VERIFY PASS' if a.verify else 'GENERATE PASS',a.part,a.parts,done,dict(counts),'min',low,'seconds',round(time.monotonic()-started,2),flush=True)

if __name__=='__main__':main()

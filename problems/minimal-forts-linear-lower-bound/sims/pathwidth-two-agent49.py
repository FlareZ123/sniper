#!/usr/bin/env python3
"""Exact minimal-fort lower-bound certificates for PW<=2 and Z<=2.
Usage: python3 pathwidth-two-agent49.py [pw2|zf2] [--pure]
NumPy accelerates exact bounded integer comparisons; --pure needs only stdlib.
"""
from collections import Counter, deque
from itertools import product

def fcode(x,y,h): return x+4*y+16*h
def fdecode(s): return s&3,(s>>2)&3,(s>>4)&1
def xcode(x,y,h,p): return fcode(x,y,h)+32*p

def initial(edge):
    out=[]
    for a,b in product((0,1),repeat=2):
        def enc(c,d):
            return 3 if c else edge*d,3 if d else edge*c
        i,j=enc(a,b);mask=0
        for c in range(a+1):
            for d in range(b+1):
                u,v=enc(c,d)
                mask |= 1<<xcode(u,v,bool(c or d),(a,b)!=(c,d))
        out.append((fcode(i,j,bool(a or b)),mask))
    return out

def local(s,op,b):
    retire,e0,e1=op
    x,y,h=fdecode(s)
    w=3 if b else e0*int(x==3)+e1*int(y==3)
    xn=x if x==3 else min(2,x+e0*b)
    yn=y if y==3 else min(2,y+e1*b)
    if (xn,yn,w)[retire]==1:return -1
    if retire==0:xn=w
    elif retire==1:yn=w
    return fcode(xn,yn,h or b)

def advance(s,tab,b):
    f,mask=s
    fn=tab[b][f]
    if fn<0:return None
    nm=0
    while mask:
        l=mask&-mask;j=l.bit_length()-1;mask-=l
        for c in range(b+1):
            xn=tab[c][j&31]
            if xn>=0:nm |= 1<<(xn+(32 if (j&32) or b!=c else 0))
    return fn,nm

def accepting(state):
    f,m=state
    x,y,h=fdecode(f)
    if not h or x==1 or y==1:return False
    while m:
        l=m&-m;j=l.bit_length()-1;m-=l
        if j&32 and j&16 and j&3!=1 and (j>>2)&3!=1:return False
    return True

def swap_f(f):
    x,y,h=fdecode(f)
    return fcode(y,x,h)

def swap_state(s):
    f,m=s;nm=0
    while m:
        l=m&-m;j=l.bit_length()-1;m-=l
        nm |= 1<<(swap_f(j&31)+(j&32))
    return swap_f(f),nm

def build(ops):
    tabs=[[[local(s,op,b) for s in range(32)]for b in (0,1)]for op in ops]
    states=[];idmap={};q=deque()
    def reg(s):
        if s not in idmap:
            idmap[s]=len(states);states.append(s);q.append(s)
        return idmap[s]
    init=[Counter(reg(s) for s in initial(e)) for e in (0,1)]
    trans=[]
    while q:
        s=q.popleft()
        row=[]
        for tab in tabs:
            targets=[advance(s,tab,b)for b in (0,1)]
            row.append(tuple(reg(t) if t is not None else -1 for t in targets))
        trans.append(row)
    acc=[accepting(s)for s in states]
    good=set(i for i,x in enumerate(acc) if x)
    while True:
        ng=good|{i for i,row in enumerate(trans) if any(t in good for ts in row for t in ts)}
        if ng==good:break
        good=ng
    cls=[int(a) if i in good else -1 for i,a in enumerate(acc)]
    while True:
        ids={};ncls=[]
        for i,row in enumerate(trans):
            if i not in good:ncls.append(-1);continue
            sig=(cls[i],tuple(tuple(sorted(cls[t] for t in ts if t>=0 and cls[t]>=0))for ts in row))
            ncls.append(ids.setdefault(sig,len(ids)))
        if len(set(ncls))==len(set(cls)):break
        cls=ncls
    K=len(ids)
    macc=[False]*K;mtrans=[None]*K
    for i,c in enumerate(ncls):
        if c<0:continue
        row=[tuple(sorted(ncls[t]for t in ts if t>=0 and ncls[t]>=0))for ts in trans[i]]
        if mtrans[c] is not None:assert mtrans[c]==row and macc[c]==acc[i]
        macc[c]=acc[i];mtrans[c]=row
    vi=[]
    for ini in init:
        v=[0]*K
        for i,count in ini.items():
            if ncls[i]>=0:v[ncls[i]]+=count
        vi.append(tuple(v))
    perm=[None]*K
    for i,c in enumerate(ncls):
        if c<0:continue
        k=ncls[idmap[swap_state(states[i])]]
        assert perm[c] is None or perm[c]==k
        perm[c]=k
    assert all(perm[perm[i]]==i for i in range(K))
    opperm=[ops.index((1-r if r<2 else 2,e1,e0))for r,e0,e1 in ops]
    for i in range(K):
        assert macc[perm[i]]==macc[i]
        for op,ts in enumerate(mtrans[i]):
            assert tuple(sorted(perm[t]for t in ts))==mtrans[perm[i]][opperm[op]]
    return vi,mtrans,macc,perm,(len(states),len(good),K,sum(macc))

def le(a,b):return all(x<=y for x,y in zip(a,b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def support(v):return sum(1<<i for i,c in enumerate(v)if c)

class Certificate:
    def __init__(self,ops):
        self.ops=ops
        self.vi,self.mt,self.ma,self.perm,self.stats=build(ops)
        self.K=len(self.mt)
        self.a=tuple(map(int,self.ma))
        self.A=[i for i,x in enumerate(self.ma) if x]
    def swap(self,v):return tuple(v[self.perm[i]]for i in range(self.K))
    def canon(self,v):return min(v,self.swap(v))
    def step(self,v,op):
        r=[0]*self.K
        for i,c in enumerate(v):
            if c:
                for j in self.mt[i][op]:r[j]+=c
        return tuple(r)
    def back(self,v,op):
        return tuple(sum(v[j]for j in self.mt[i][op])for i in range(self.K))
    def output(self,v):return sum(v[i]for i in self.A)
    def backward_certificate(self,limit=100000):
        mins={self.a};q=deque([self.a]);generated=1
        while q:
            b=q.popleft()
            if b not in mins:continue
            for op in range(len(self.ops)):
                t=self.back(b,op);generated+=1
                if any(le(s,t)for s in mins):continue
                mins={s for s in mins if not le(t,s)}
                mins.add(t);q.append(t)
            assert generated<=limit,"backward certificate budget exhausted"
        B=tuple(sorted(mins))
        assert any(le(b,self.a)for b in B)
        for b in B:
            for op in range(len(self.ops)):
                c=self.back(b,op)
                assert any(le(d,c)for d in B)
        self.B=B
        self.backstats=(len(B),generated,max(map(max,B)))
        return self.backstats
    def future_min(self,v):return min(dot(v,b)for b in self.B)
    def reduce(self,v,n,levels):
        sv=support(v)
        for s in range(n-1,1,-1):
            k=(n-s+2)//3
            for w,sw in levels[s]:
                ww0=self.swap(w)
                for ww,ss in ((w,sw),(ww0,support(ww0))) if w!=ww0 else ((w,sw),):
                    if ss&~sv or not le(ww,v):continue
                    q=tuple(x-y for x,y in zip(v,ww))
                    if all(dot(q,b)>=k for b in self.B):return s,ww
        return None
    def prune_equal(self,vs):
        kept=[]
        for v in sorted(vs,key=lambda x:(sum(x),x)):
            sv=support(v)
            dominated=False
            for w,sw in kept:
                if sw&~sv==0 and le(w,v):dominated=True;break
                ww=self.swap(w);ss=support(ww)
                if ss&~sv==0 and le(ww,v):dominated=True;break
            if not dominated:kept.append((v,sv))
        return kept
    def prove(self,limit=16,verbose=True,pure=False):
        if not pure:
            try:import numpy as np
            except ImportError:pure=True
        vs=sorted(set(map(self.canon,self.vi)))
        levels={2:[(v,support(v))for v in vs]}
        rows=[(2,len(vs),0,len(vs),min(map(self.output,vs)))]
        assert all(3*self.output(v)>=2 for v in vs)
        if not pure:
            assert self.K*max(map(max,self.B))*(1<<limit)+limit<1<<63
            B=np.array(self.B,dtype=np.int64).T
            cache={}
            def prep(level):
                vs=sorted(set([v for v,_ in level]+[self.swap(v)for v,_ in level]))
                V=np.array(vs,dtype=np.int64).reshape(-1,self.K)
                return V,V@B,[support(v)for v in vs]
            cache[2]=prep(levels[2])
        for n in range(3,limit+1):
            cand={self.canon(self.step(v,op))for v,_ in levels[n-1]for op in range(len(self.ops))}
            rem=[];red=0
            if pure:
                for v in sorted(cand):
                    if self.reduce(v,n,levels) is None:rem.append(v)
                    else:red+=1
            else:
                CV=np.array(sorted(cand),dtype=np.int64).reshape(-1,self.K)
                CY=CV@B
                for v,y in zip(CV,CY):
                    vt=tuple(map(int,v));sv=support(vt);reducible=False
                    for s in range(n-1,1,-1):
                        k=(n-s+2)//3
                        W,WY,WS=cache[s]
                        idx=[i for i,sw in enumerate(WS) if sw&~sv==0]
                        if not idx:continue
                        W0=W[idx];Y0=WY[idx]
                        ok=np.all(W0<=v,axis=1)
                        if np.any(ok) and np.any(np.all(Y0[ok]+k<=y,axis=1)):
                            reducible=True;break
                    if reducible:red+=1
                    else:rem.append(vt)
            levels[n]=self.prune_equal(rem)
            if not pure:cache[n]=prep(levels[n])
            assert all(3*self.output(v)>=n for v,_ in levels[n])
            row=(n,len(cand),red,len(levels[n]),min((self.output(v)for v,_ in levels[n]),default=None))
            rows.append(row)
            if verbose:print(row,flush=True)
            if not levels[n]:return rows
        raise AssertionError("prefix compression did not close within limit")
    def brute_check(self,limit=6):
        def add_edge(a,u,v):
            a[u]|=1<<v;a[v]|=1<<u
        def count(a):
            forts=[]
            for F in range(1,1<<len(a)):
                if any(F&g==g for g in forts):continue
                if all(F>>i&1 or (a[i]&F).bit_count()!=1 for i in range(len(a))):
                    forts.append(F)
            return len(forts)
        visits=0
        def rec(v,a,active):
            nonlocal visits
            assert self.output(v)==count(a)
            visits+=1
            if len(a)==limit:return
            for j,(r,e0,e1)in enumerate(self.ops):
                w=len(a);b=a+[0]
                if e0:add_edge(b,active[0],w)
                if e1:add_edge(b,active[1],w)
                new=list(active)
                if r<2:new[r]=w
                rec(self.step(v,j),b,tuple(new))
        for edge,v in enumerate(self.vi):
            a=[0,0]
            if edge:add_edge(a,0,1)
            rec(v,a,(0,1))
        return visits

ZF2=[(0,1,c)for c in (0,1)]+[(1,c,1)for c in (0,1)]
PW2=list(product(range(3),range(2),range(2)))

if __name__=="__main__":
    import sys
    mode=next((x for x in sys.argv[1:]if not x.startswith("--")),"pw2")
    assert mode in ("zf2","pw2")
    c=Certificate(ZF2 if mode=="zf2" else PW2)
    print("automaton",c.stats)
    print("backward",c.backward_certificate())
    print("direct subset checks",c.brute_check(6 if mode=="zf2" else 5))
    print("prefix compression rows (n,candidates,strict reductions,retained,min terminal count)")
    rows=c.prove(limit=16,pure="--pure" in sys.argv)
    assert rows[-1][0]==(13 if mode=="zf2" else 16)
    print("PASS",mode,rows[-1])

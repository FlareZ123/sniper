#!/usr/bin/env python3
"""Agent68 quantitative odd-midpoint certificate, based on A32 scaffold.
Python standard library only. Integer bitsets index comparable endpoint states;
all weights and capacities use Fraction, with exact per-level edge replay.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache

M=11; L=M-1; SHIFT=1; GAIN=F(6,5); RATIO=F(201,200)
ROW=[3628800,80140557,622170275,2251768115,4171009687,4044260265,
     2016623656,497822667,58720327,3107440,58786]

@lru_cache(None)
def steps(S):
    return [(tuple(sorted([p+2*(p>g) for p in S]+[g+1,g+2])[1:]),
             int(not S or g<S[0])) for g in range(2*len(S)+1)]


def row():
    D={():[1]}
    for n in range(1,M+1):
        E=defaultdict(lambda:[0]*(n+1))
        for S,v in D.items():
            for T,a in steps(S):
                for i,c in enumerate(v):E[T][i+a]+=c
        D=E
    return [Counter({S:v[e+1] for S,v in D.items() if v[e+1]}) for e in range(M)]


@lru_cache(None)
def cost(ds):
    c=RATIO
    for i,D in enumerate(ds):c*=F(M+i+D,M+i)
    return c


def paircost(d,S,T):
    ds=[];D=0
    for i in range(d):
        if i<M:D=max(D,T[i]-S[i])
        ds.append(D)
    return cost(tuple(ds))


def defect_bound(e,r):
    return 2*((e+SHIFT-r-1)//2)


class Later:
    def __init__(self,states):
        self.ss=sorted(states,key=lambda S:(sum(S),S));self.ids={S:i for i,S in enumerate(self.ss)}
        m=len(self.ss[0]);N=len(self.ss);bsz=(N+7)//8
        arr=[[bytearray(bsz) for _ in range(2*m+1)] for _ in range(m)]
        for i,S in enumerate(self.ss):
            for j,p in enumerate(S):arr[j][p][i//8]|=1<<(i%8)
        self.ge=[];self.le=[]
        for j in range(m):
            a=[int.from_bytes(b,'little') for b in arr[j]];g=[0]*(2*m+2);l=[0]*(2*m+1)
            for p in range(2*m,-1,-1):g[p]=g[p+1]|a[p]
            for p in range(2*m+1):l[p]=(l[p-1] if p else 0)|a[p]
            self.ge.append(g);self.le.append(l)
        self.m=m
    def reset(self,cap):
        a=bytearray((len(self.ss)+7)//8)
        for S,c in cap.items():
            if c:
                i=self.ids[S];a[i//8]|=1<<(i%8)
        self.av=int.from_bytes(a,'little')
    def remove(self,T):self.av^=1<<self.ids[T]
    def neighbors(self,S,d):
        i=self.ids[S]
        if (self.av>>i)&1:yield 0,S
        if not self.av:return
        base=self.av
        for j,p in enumerate(S):base&=self.ge[j][p]
        if not base:return
        for D in range(1,2*self.m+1):
            bits=base&self.av
            for j,p in enumerate(S):bits&=self.le[j][min(2*self.m,p+D)]
            while bits:
                v=bits&-bits;i=v.bit_length()-1;bits^=v
                if (self.av>>i)&1:yield D,self.ss[i]
            if not (base&self.av):return


def check_alloc(e,C,X,Y,I):
    for Z in (X,Y):
        V=defaultdict(F)
        for (r,S),a in Z.items():
            assert 0<=r<=min(e+SHIFT,L-e) and a>=0
            V[S]+=a
        assert +Counter(V)==C
    for k,a in X.items():assert a<=GAIN*Y.get(k,0)
    for k,a in I.items():assert a<=Y.get(k,0)


def replay_edges(e,X,Ctarget,edges,I):
    out,inc=defaultdict(F),defaultdict(F)
    for r,S,T,b in edges:
        assert 0<=r<e+SHIFT and b>0
        assert len(S)==len(T)==M
        d=2*((e+SHIFT-r-1)//2);h=min(M,d+2)
        assert all(s<=t for s,t in zip(S[:h],T[:h]))
        w=paircost(d,S,T)
        out[r,S]+=b;inc[r,T]+=b*w
    for k,a in X.items():assert out[k]==(a if k[0]<e+SHIFT else 0)
    assert all(k in X for k in out)
    assert +Counter(inc)==+Counter(I)
    V=defaultdict(F)
    for (r,T),a in inc.items():V[T]+=a
    assert all(a<=Ctarget.get(T,0) for T,a in V.items())


def run():
    C=row();assert [sum(x.values()) for x in C]==ROW
    assert len(C[-1])==58786
    theta=F(309,1000);R1=F(353,90);R0=F(132,353)
    assert theta*R1>GAIN*RATIO and (1-theta)*R1>GAIN*RATIO and R0/theta>GAIN*RATIO
    later=Later(C[-1]);I=defaultdict(F);tot=0
    for e in range(L,-1,-1):
        rnew=min(e+SHIFT,L-e);Y=defaultdict(F,I);X=defaultdict(F)
        for S,a in C[e].items():
            rem=a-sum(Y[r,S] for r in range(rnew+1))
            assert rem>=0;Y[rnew,S]+=rem;rem=F(a)
            for r in range(rnew,-1,-1):
                z=min(rem,GAIN*Y[r,S]);X[r,S]=z;rem-=z
                if not rem:break
            assert rem==0
        check_alloc(e,C[e],X,Y,I)
        if e==0:
            assert all(not a or r==SHIFT for (r,S),a in X.items())
            assert sum(a for (r,S),a in X.items() if r==SHIFT)==ROW[0]
            break
        cap={T:F(b) for T,b in C[e-1].items()};I=defaultdict(F);later.reset(cap)
        todo=[(r,S,a) for (r,S),a in X.items() if r<e+SHIFT and a]
        todo.sort(key=lambda t:(sum(t[1]),-t[0]),reverse=True)
        edges=[];maxD=0
        for r,S,a in todo:
            d=defect_bound(e,r)
            for D,T in later.neighbors(S,d):
                assert cap.get(T,0)>0 and D==max(t-u for u,t in zip(S,T))
                assert all(u<=t for u,t in zip(S[:min(M,d+2)],T[:min(M,d+2)]))
                w=paircost(d,S,T);b=min(a,cap[T]/w);assert b>0
                cap[T]-=b*w;I[r,T]+=b*w;a-=b;edges.append((r,S,T,b));maxD=max(D,maxD)
                if not cap[T]:later.remove(T)
                if not a:break
            assert a==0,(e,r,S,a)
        replay_edges(e,X,C[e-1],edges,I)
        tot+=len(edges)
        print('PASS rank',e,'edges',len(edges),'max displacement',maxD,flush=True)
    print('PASS: row',ROW,flush=True)
    print('PASS: 58786 endpoints,',tot,'positive rational edges; no rank-zero prefix obligation',flush=True)
    print('PASS: target/source ratio',RATIO,'source allocation gain',GAIN,flush=True)

if __name__=='__main__':run()


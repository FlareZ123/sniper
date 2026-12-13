"""Degree-nine block-deck rate certificate (standard-library Python 3 + GNU C++17).
Run: python3 degree9_verify30.py
The companion degree9_guards30.cpp computes all local maxima using Burnside.
The direct independent multiset recurrence below computes exact exceptional counts
and the graft coefficient. All rate comparisons are exact integer arithmetic.
"""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations
from fractions import Fraction as F
from math import comb, prod, factorial
from pathlib import Path
import subprocess, tempfile

D=9; B=D-1; M=38580; K=19
@lru_cache(None)
def groupmultisets(ns, caps):
    if not sum(ns): return ((),)
    i=next(i for i,n in enumerate(ns) if n)
    out=[]
    for vs in product(*(range(1,n+1) if j==i else range(n+1) for j,n in enumerate(ns))):
        if sum(vs)>min(caps[j] for j,v in enumerate(vs) if v):continue
        g=sum(((j,)*v for j,v in enumerate(vs)),())
        rem=tuple(n-v for n,v in zip(ns,vs))
        for tail in groupmultisets(rem,caps):
            if not tail or g<=tail[0]:out.append((g,)+tail)
    return tuple(out)
@lru_cache(None)
def direct(ds,ns,As):
    ans=0
    for p in groupmultisets(ns,tuple(D-d for d in ds)):
        w=1
        for g,m in Counter(p).items():
            v=prod(comb(As[i]+k-1,k) for i,k in Counter(g).items())
            w*=comb(v+m-1,m)
        ans+=w
    return ans

def node(*ch):return tuple(sorted(ch))
@lru_cache(None)
def size(t):return 1+sum(map(size,t))
@lru_cache(None)
def rec(t):
    cs=sorted(Counter(t).items(),key=lambda z:(len(z[0]),z[0]))
    return direct(tuple(len(c) for c,n in cs),tuple(n for c,n in cs),tuple(rec(c) for c,n in cs))
L=(); U0=node(L); C=node(L,L); T0=node(L,L,L); P0=node(L,L,L,L)
V0=node(L,L,L,L,L); S=node(L,L,C); P10=node(L,L,C,T0)
Q12=node(L,L,U0,C,T0); R13=node(L,L,L,U0,C,T0)
EX=[L,U0,C,T0,P0,V0,S,P10,Q12,R13]
QS=[F(499,1000),F(2853,10000),F(2853,10000),F(2869,10000),F(2971,10000),F(3334,10000),F(4109,10000),F(499,1000)]
ES=[-1,0,0,0,0,0,0,0]

def decode(v,bits,sub=0):
    out=[];mask=(1<<bits)-1
    while v:out.append((v&mask)-sub);v>>=bits
    return out[::-1]

def write_state(f):
    print(D,len(EX),file=f)
    for t in EX: print(len(t),size(t),rec(t),file=f)
    print(len(EX)-1,file=f)
    for t in EX:
        if t:print(len(t),*sorted(EX.index(c) for c in t),file=f)

def main():
    assert [rec(t) for t in EX]==[1,1,2,3,5,7,8,66,216,444]
    assert factorial(8)*4140*max(map(rec,EX))**8<2**128
    p=direct((0,1,1,2,3,4),(3,1,1,1,1,1),(1,1,1,1,1,1))
    assert p==1286 and p*2*3*5==M and p**4>2*877**4
    Q=R13
    for _ in range(10):
        t=node(L,L,L,U0,C,T0,P0,node(Q))
        assert size(t)==size(Q)+K and rec(t)==M*rec(Q); Q=t
    print('exception counts, exact graft count, ten grafts, signal gap PASS',flush=True)
    with tempfile.TemporaryDirectory() as td:
        src=Path(__file__).with_name('degree9_guards30.cpp')
        bin=Path(td)/'guards'; state=Path(td)/'states'; rows=Path(td)/'rows'
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(bin)],check=True)
        with state.open('w') as f:write_state(f)
        with rows.open('w') as f:subprocess.run([str(bin),str(state)],stdout=f,check=True)
        eq=[]; n=0; mx=F(0); seen=set()
        for line in rows.open():
            if line.startswith('#'):
                assert line.strip()=='# all 1562265 compressed 228937';continue
            p,c,g,a,wit,ties=map(int,line.split());gs=decode(g,4);ss=decode(wit,6,1)
            assert (p,c,g) not in seen;seen.add((p,c,g));n+=1
            assert len(ss)==p and len(gs)==sum(i>=len(EX) for i in ss)
            assert c==1+sum(size(EX[i]) for i in ss if i<len(EX))
            assert gs==[i-len(EX)+1 for i in ss if i>=len(EX)]
            # The compressed witness is independently evaluated for every near-tight row.
            q=F(a)*prod(QS[j-1] for j in gs)/QS[p-1]
            e=sum(ES[j-1] for j in gs)-ES[p-1]-c
            r=q**K*F(M)**e
            assert r<=1,(p,c,gs,a,ss,r)
            if r>=F(9,10):
                ex=Counter(i for i in ss if i<len(EX));gr=sorted([(len(EX[i]),k,rec(EX[i])) for i,k in ex.items()]+[(j,1,1) for j in gs])
                assert direct(tuple(z[0] for z in gr),tuple(z[1] for z in gr),tuple(z[2] for z in gr))==a
            if r==1:eq.append((p,c,gs,a,ss,ties))
            else:mx=max(mx,r)
        assert n==228937
        assert sorted(eq)==sorted([(1,1,[8],1,[17],1),(8,18,[1],38580,[0,0,0,1,2,3,4,10],1)])
        assert mx<F(19,20)
    print('all 228937 compressed guards PASS; unique two equality patterns; strict powered ratio < 19/20')

if __name__=='__main__':main()

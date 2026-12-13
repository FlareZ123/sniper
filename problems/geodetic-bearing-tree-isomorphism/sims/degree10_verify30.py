"""Exact degree-ten block-deck rate certificate (Python 3 + GNU C++17/Boost).
Run: python3 degree10_verify30.py (or --rows existing-output for replay).
The companion degree10_guards30.cpp enumerates every local list via Burnside.
The direct independent multiset recurrence verifies exceptions, grafts and
near-tight maxima. All final guard comparisons use exact integers.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from fractions import Fraction as F
from math import comb, prod, factorial
from pathlib import Path
import subprocess, tempfile, sys
D=10; B=D-1; M=1524720; K=25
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
A7=node(L,L,L,C); A8=node(L,L,L,L,C); A18=node(L,L,L,U0,C,T0,P0)
EX=[L,U0,C,T0,P0,V0,S,P10,Q12,R13,A7,A8,A18]
QS=[F(v,100000) for v in [46128,25951,25951,25992,26497,27712,30826,39105,46128]]
ES=[-1,0,0,0,0,0,0,0,0]

@lru_cache(None)
def decode(v,bits,sub=0):
    out=[];mask=(1<<bits)-1
    while v:out.append((v&mask)-sub);v>>=bits
    return tuple(out[::-1])

@lru_cache(None)
def coeff(p,g):
    gs=decode(g,4)
    q=prod(QS[j-1] for j in gs)/QS[p-1]
    return q.numerator,q.denominator,sum(ES[j-1] for j in gs)-ES[p-1]

@lru_cache(None)
def mpow(e):return M**e

def write_state(f):
    print(D,len(EX),file=f)
    for t in EX: print(len(t),size(t),rec(t),file=f)
    print(len(EX)-1,file=f)
    for t in EX:
        if t:print(len(t),*sorted(EX.index(c) for c in t),file=f)

def check_rows(rows):
    eq=[]; n=0; near=0; seen=set()
    for line in open(rows):
        if line.startswith('#'):
            assert line.strip()=='# all 20160062 compressed 1114718';continue
        p,c,g,a,wit,ties=map(int,line.split());gs=decode(g,4);ss=decode(wit,6,1)
        assert (p,c,g) not in seen;seen.add((p,c,g));n+=1
        assert len(ss)==p and len(gs)==sum(i>=len(EX) for i in ss)
        assert c==1+sum(size(EX[i]) for i in ss if i<len(EX))
        assert gs==tuple(i-len(EX)+1 for i in ss if i>=len(EX))
        u,v,e=coeff(p,g);e-=c
        num=(u*a)**K*mpow(max(e,0));den=v**K*mpow(max(-e,0))
        assert num<=den,(p,c,gs,a,ss,float(F(num,den)))
        if 5*num>=4*den:
            near+=1
            ex=Counter(i for i in ss if i<len(EX));gr=sorted([(len(EX[i]),k,rec(EX[i])) for i,k in ex.items()]+[(j,1,1) for j in gs])
            assert direct(tuple(z[0] for z in gr),tuple(z[1] for z in gr),tuple(z[2] for z in gr))==a
        if num==den:eq.append((p,c,gs,a,ss,ties))
        else: assert 10*num<9*den,(p,c,gs,a,ss,float(F(num,den)))
    assert n==1114718
    assert sorted(eq)==sorted([(1,1,(9,),1,(21,),1),(9,24,(1,),1524720,(0,0,0,1,2,3,4,6,13),1)])
    print(f'all {n} compressed guards PASS; unique two equality patterns; strict powered ratio < 9/10; {near} direct crosschecks')

def main():
    assert [rec(t) for t in EX]==[1,1,2,3,5,7,8,66,216,444,14,24,8850]
    assert factorial(9)*21147*max(map(rec,EX))**9<2**256
    p=direct((0,1,1,2,3,3,4),(3,1,1,1,1,1,1),(1,1,1,1,1,1,1))
    assert p==6353 and p*2*3*5*8==M and p**4>2*4140**4
    Q=A18
    for _ in range(10):
        t=node(L,L,L,U0,C,T0,P0,S,node(Q))
        assert size(t)==size(Q)+K and rec(t)==M*rec(Q); Q=t
    print('exception counts, exact graft count, ten grafts, signal gap PASS',flush=True)
    if len(sys.argv)==3 and sys.argv[1]=='--rows':
        check_rows(sys.argv[2]);return
    with tempfile.TemporaryDirectory() as td:
        src=Path(__file__).with_name('degree10_guards30.cpp')
        bin=Path(td)/'guards'; state=Path(td)/'states'; rows=Path(td)/'rows'
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(bin)],check=True)
        with state.open('w') as f:write_state(f)
        with rows.open('w') as f:subprocess.run([str(bin),str(state)],stdout=f,check=True)
        check_rows(rows)

if __name__=='__main__':main()

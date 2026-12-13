"""Exact degree-eight certificate. Python 3 standard library only."""
from itertools import combinations_with_replacement,product,combinations
from collections import Counter
from functools import lru_cache
from math import comb,prod
from fractions import Fraction
import sys
D=8; B=D-1; M=16110; K=18
@lru_cache(None)
def groupmultisets(ns, maxblock):
    if sum(ns)==0:return ((),)
    i=next(i for i,n in enumerate(ns) if n)
    out=[]
    for vs in product(*(range(n+1) if j!=i else range(1,n+1) for j,n in enumerate(ns))):
        k=sum(vs)
        if k>maxblock[max(j for j,v in enumerate(vs) if v)]:continue
        g=sum(((j,)*v for j,v in enumerate(vs)),())
        rem=tuple(n-v for n,v in zip(ns,vs))
        for tail in groupmultisets(rem,maxblock):
            if not tail or g<=tail[0]:out.append((g,)+tail)
    return tuple(out)
@lru_cache(None)
def distinct_count(ds):
    if not ds:return 1
    d=ds[-1]; rest=ds[:-1];ans=0
    for k in range(min(len(rest),D-d-1)+1):
        for gg in combinations(range(len(rest)),k):
            sel=set(gg);ans+=distinct_count(tuple(x for j,x in enumerate(rest) if j not in sel))
    return ans
@lru_cache(None)
def count(ds,ns,As):
    if max(ns,default=0)<=1:
        return distinct_count(ds)*prod(As)
    ans=0
    for p in groupmultisets(ns,tuple(D-d for d in ds)):
        c=1
        for g,m in Counter(p).items():
            v=prod(comb(As[i]+k-1,k) for i,k in Counter(g).items())
            c*=comb(v+m-1,m)
        ans+=c
    return ans

def node(*ch):return tuple(sorted(ch))
@lru_cache(None)
def size(t):return 1+sum(map(size,t))
@lru_cache(None)
def rec(t):
    cs=sorted(Counter(t).items(),key=lambda z:(len(z[0]),z[0]));return count(tuple(len(c) for c,n in cs),tuple(n for c,n in cs),tuple(rec(c) for c,n in cs))
L=();U0=node(L);C=node(L,L);T0=node(L,L,L);P0=node(L,L,L,L)
S=node(L,L,C);P10=node(L,L,C,T0);Q12=node(L,L,U0,C,T0);R13=node(L,L,L,U0,C,T0)
EX=[L,U0,C,T0,P0,S,P10,Q12,R13]
NAMES=['L','U0','C','T0','P0','S','P10','Q12','R13']+['g'+str(d) for d in range(1,B+1)]
# C_d=q_d*x^e_d, x^18=M.
QS=[Fraction(111,200),Fraction(3,10),Fraction(3,10),Fraction(327,1000),Fraction(9,25),Fraction(43,100),Fraction(111,200)]
ES=[-1,0,0,0,0,0,0]

def constraints():
    ds=[len(t) for t in EX]+list(range(1,B+1));As=[rec(t) for t in EX]+[1]*B;Ns=[size(t) for t in EX]+[0]*B
    m=len(EX); idx=tuple(range(m+B));tab={};tot=0
    exclude={tuple(sorted(EX.index(c) for c in t)) for t in EX if t and all(c in EX for c in t)}
    for d in range(1,B+1):
      for ss in combinations_with_replacement(idx,d):
        if ss in exclude:continue
        ex=tuple(i for i in ss if i<m);gs=tuple(i-m for i in ss if i>=m)
        gr=sorted([(ds[i],i,k,As[i]) for i,k in Counter(ex).items()]+[(ds[i],m+j,1,1) for j,i in enumerate(ss) if i>=m]);a=count(tuple(v[0] for v in gr),tuple(v[2] for v in gr),tuple(v[3] for v in gr));cost=1+sum(Ns[i] for i in ex)
        key=(d-1,gs,cost);v=tab.get(key)
        if v is None or a>v[0]:tab[key]=(a,[ss])
        elif a==v[0]:v[1].append(ss)
        tot+=1
      print('d',d,'total',tot,'compressed',len(tab),flush=True)
    return tab,tot

def verify(tab):
    tight=[];maxstrict=Fraction(0);guards=set()
    for (p,gs,c),(a,sss) in tab.items():
        q=Fraction(a)*prod(QS[g] for g in gs)/QS[p]
        e=sum(ES[g] for g in gs)-ES[p]-c
        r=q**K * Fraction(M)**e
        assert r<=1,(p,gs,c,a,sss,r)
        guards.add((r.numerator,r.denominator))
        if r==1:tight.extend((NAMES[len(EX)+p],tuple(NAMES[i] for i in ss),a) for ss in sss)
        else:maxstrict=max(maxstrict,r)
    print('distinct exact integer comparisons',len(guards))
    print('tight',tight)
    print('max strict compressed ratio',maxstrict,float(maxstrict))
    assert tight==[('g1',('g7',),1),('g7',('L','L','U0','C','T0','P0','g1'),M)],tight
    return guards

def amplify():
    assert [rec(t) for t in EX]==[1,1,2,3,5,8,66,216,438]
    print('exact exceptions',[(NAMES[i],size(t),rec(t)) for i,t in enumerate(EX)])
    Q=R13
    for _ in range(12):
        t=node(L,L,U0,C,T0,P0,node(Q))
        assert size(t)==size(Q)+K
        assert rec(t)==M*rec(Q)
        Q=t
    # The number of root local partitions modulo the leaf swap.
    a=count((0,1,1,2,3,4),(2,1,1,1,1,1),(1,1,1,1,1,1))
    print('graft local partition choices',a)
    assert a==M//(2*3*5)

if __name__=='__main__':
    if '--fast' in sys.argv:
        import block_burnside_cycle130 as fb
        count=lambda ds,ns,As:fb.count(8,ds,ns,As)
    amplify()
    tab,tot=constraints()
    assert tot==245148 and len(tab)==58834
    guards=verify(tab)
    assert len(guards)==35575
    if '--lean' in sys.argv:
        print('---LEAN---')
        for i,(l,r) in enumerate(sorted(guards)):
            print(f'theorem c{i} : ({l} : Nat) <= {r} := by decide')

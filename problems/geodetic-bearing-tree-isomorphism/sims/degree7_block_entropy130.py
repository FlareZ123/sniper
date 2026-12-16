#!/usr/bin/env python3
"""Exact degree-seven block rate guards. Uses the general Burnside recurrence."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from fixed_degree_entropy130 import count_children, enumerate_shapes, partitions
import sys

def node(*ch):return tuple(sorted(ch))
L=();U0=node(L);C=node(L,L);T0=node(L,L,L);P0=node(L,L,L,L)
S=node(L,L,C);P10=node(L,L,C,T0);Q12=node(L,L,U0,C,T0);R13=node(L,L,L,U0,C,T0)
EX=(L,U0,C,T0,P0,S,P10,Q12,R13)
N=(1,2,3,4,5,6,10,12,13)
A=(1,1,2,3,5,8,66,210,420)
NAME=('L','U0','C','T0','P0','S','P10','Q12','R13')
X=6192;exp=17
POT={1:(F(1),-2),2:(F(70,129),-1),3:(F(264),-13),4:(F(14),-7),5:(F(1680),-16),6:(F(1),-1)}

def size(t):return 1+sum(map(size,t))
def rec(t):
    inds={u:i for i,u in enumerate(sorted(set(t)))}
    return count_children(7,tuple(sorted((len(u),inds[u],rec(u)) for u in t)))

def guard(a,ss):
    c=F(a);e=-(1+sum(N[i] for i in ss if i>=0))
    for i in ss:
        if i<0:
            u,v=POT[-i];c*=u;e+=v
    b,k=POT[len(ss)];c/=b;e-=k
    return c.numerator**exp * X**max(e,0), c.denominator**exp * X**max(-e,0)

def main():
    for t,n,a in zip(EX,N,A): assert size(t)==n and rec(t)==a,(t,size(t),rec(t),n,a)
    cnt=0;tight=[];guards=set();max_strict=F(0);strict_count=0
    for d in range(1,7):
        for ss in combinations_with_replacement(tuple(range(-6,0))+tuple(range(9)),d):
            if all(i>=0 for i in ss) and node(*(EX[i] for i in ss)) in EX:continue
            ts=tuple(sorted((len(EX[i]),i,A[i]) if i>=0 else (-i,-10-j,1) for j,i in enumerate(ss)))
            a=count_children(7,ts);l,r=guard(a,ss);assert l<=r,(ss,a,l,r)
            cnt+=1;guards.add((l,r))
            if l==r:tight.append((d,ss,a))
            else:strict_count+=1;max_strict=max(max_strict,F(l,r))
    print('base',X,'exponent',exp,'rate',X**(1/exp))
    print('guard count',cnt,'distinct arithmetic',len(guards),'tight',len(tight),'strict',strict_count)
    for d,ss,a in tight:print('tight',d,[NAME[i] if i>=0 else 'g'+str(-i) for i in ss],a)
    print('largest strict powered ratio',max_strict,float(max_strict))
    T,Ns,As,Os,by_n=enumerate_shapes(7,12)
    def shape(i):return node(*(shape(j) for j in T[i]))
    for i in range(len(T)):
        t=shape(i)
        if t in EX:assert As[i]==A[EX.index(t)]
        else:
            c,e=POT[Os[i]]
            assert F(As[i],1)**exp<=c**exp*F(X)**(e+Ns[i])
    print('rooted shapes checked',len(T))
    # g6 terminal of size 18, count 6192.
    Rstar=node(L,L,U0,C,T0,S);assert size(Rstar)==18 and rec(Rstar)==6192
    # The unary continuation differs from all other children, even U0 is absent.
    aq=rec(R13);nq=size(R13)
    for step in range(16):
        co=count_children(7,tuple(sorted([(0,0,1),(0,0,1),(2,1,2),(3,2,3),(3,3,8),(1,4,aq)])))
        assert co==X*aq
        aq=co;nq+=17
    print('16 amplification steps exact; final size',nq,'A bit length',aq.bit_length())
    # g6 graft has 129 choices modulo the interchangeable leaves; all other children distinct.
    assert count_children(7,tuple(sorted([(0,0,1),(0,0,1),(2,1,1),(3,2,1),(3,3,1),(1,4,1)])))==129
    print('graft local partition quotient: 129')
    if '--lean' in sys.argv:
        print('---LEAN---')
        for l,r in sorted(guards):print('example : (%d : Nat) %s %d := by decide'%(l,'=' if l==r else '<',r))
if __name__=='__main__':main()

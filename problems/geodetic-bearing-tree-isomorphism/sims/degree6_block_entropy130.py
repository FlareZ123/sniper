#!/usr/bin/env python3
"""Exact degree-six block rate guards. Uses the general Burnside recurrence."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import Counter
from fixed_degree_entropy130 import count_children, enumerate_shapes, partitions
import sys

# Shape is canonical sorted tuple of child shapes.
def node(*ch): return tuple(sorted(ch))
L=(); U0=node(L); C=node(L,L); T0=node(L,L,L); S=node(L,L,C)
P=node(L,L,L,C); T9=node(L,L,S); Q12=node(L,L,U0,C,T0)
EX=(L,U0,C,T0,S,P,T9,Q12)
N=(1,2,3,4,6,7,9,12)
A=(1,1,2,3,8,14,32,192)
NAME=('L','U0','C','T0','S','P','T9','Q12')
X=70*70656; exp=32
# Exact monomial rational coefficient, x exponent, x^32=X.
POT={1:(F(1,70),7),2:(F(22,35),-1),3:(F(12),-7),4:(F(11,35),1),5:(F(1,70),8)}

def size(t):return 1+sum(map(size,t))
def rec(t):
    inds={u:i for i,u in enumerate(sorted(set(t)))}
    return count_children(6,tuple(sorted((len(u),inds[u],rec(u)) for u in t)))

def guard(a, ss):
    c=F(a);e=-(1+sum(N[i] for i in ss if i>=0))
    for i in ss:
        if i<0:
            u,v=POT[-i];c*=u;e+=v
    b,k=POT[len(ss)];c/=b;e-=k
    # c*x^e<=1 iff c^32 X^e<=1.
    left=c.numerator**exp * X**max(e,0)
    right=c.denominator**exp * X**max(-e,0)
    return left,right

def main():
    for t,n,a in zip(EX,N,A): assert size(t)==n and rec(t)==a
    cnt=0;tight=[];guards=set();max_strict=F(0);strict_count=0
    for d in range(1,6):
        for ss in combinations_with_replacement(tuple(range(-5,0))+tuple(range(8)),d):
            if all(i>=0 for i in ss) and node(*(EX[i] for i in ss)) in EX:continue
            ts=tuple(sorted((len(EX[i]),i,A[i]) if i>=0 else (-i,-10-j,1) for j,i in enumerate(ss)))
            a=count_children(6,ts);l,r=guard(a,ss);assert l<=r,(ss,a,l,r)
            cnt+=1;guards.add((l,r))
            if l==r:tight.append((d,ss,a))
            else:strict_count+=1;max_strict=max(max_strict,F(l,r))
    print('base',X,'exponent',exp,'rate',X**(1/exp))
    print('guard count',cnt,'distinct arithmetic',len(guards),'tight',len(tight),'strict',strict_count)
    for d,ss,a in tight:print('tight',d,[NAME[i] if i>=0 else 'g'+str(-i) for i in ss],a)
    print('largest strict powered ratio',max_strict,float(max_strict))
    # Full exact shape counts, including the optimal terminal seed and amplification.
    T,Ns,As,Os,by_n=enumerate_shapes(6,12)
    def shape(i):return node(*(shape(j) for j in T[i]))
    for i in range(len(T)):
        t=shape(i)
        if t in EX: assert As[i]==A[EX.index(t)]
        else:
            c,e=POT[Os[i]]
            assert F(As[i],1)**exp <= c**exp*F(X)**(e+Ns[i])
    print('exact rooted shapes checked',len(T))
    Qstar=node(L,C,T0,S,T9); assert size(Qstar)==24 and rec(Qstar)==70656
    # use a seed not Qstar, all graft modules distinct by order
    q=Q12
    aq=rec(q);nq=size(q)
    for step in range(16):
        # q' = (L,L,C,U(Qstar),U(q)); two U branches of distinct sizes.
        assert nq!=24
        # all distinct generic positions and two identical leaves
        co=count_children(6,tuple(sorted([(0,0,1),(0,0,1),(2,1,2),(1,2,70656),(1,3,aq)])))
        assert co==X*aq
        aq=co;nq+=32
    print('16 amplification steps exact; final size',nq,'A bit length',aq.bit_length())
    # Leaf-swap quotient of the 51 feasible partitions, then the unary swap.
    ps=[p for p in partitions(5) if all(len(g)+max((0,0,2,1,1)[i] for i in g)<=6 for g in p)]
    def act(p,perm):return tuple(sorted(tuple(sorted(perm[i] for i in g)) for g in p))
    a=(1,0,2,3,4);b=(0,1,2,4,3)
    cs={min(p,act(p,a)) for p in ps}
    fixed=sum(min(act(p,b),act(act(p,b),a))==p for p in cs)
    assert (len(ps),len(cs),fixed)==(51,35,15)
    print('leaf quotient 35 partitions; 15 fixed by unary swap')
    if '--lean' in sys.argv:
        print('---LEAN---')
        for l,r in sorted(guards):
            print('example : (%d : Nat) %s %d := by decide'%(l,'=' if l==r else '<',r))

if __name__=='__main__':main()

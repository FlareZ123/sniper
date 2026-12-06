#!/usr/bin/env python3
"""Exact finite certificate for the weighted odd-cactus upper bound 669/500.
Run with no dependencies beyond Python 3; optionally --lean-out PATH emits
all rational comparison guards as kernel-checkable natural inequalities.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations_with_replacement
from math import comb, isqrt
import argparse

L = ()
lam, u, v, w = Q(669,500), Q(13,25), Q(59,100), Q(71,50)
corners = [(u,1-u),(1-v,v)]
E_strings = ['(())','((()))','(()())','((()()))','((())())',
             '(((()())))','((())(()))','(((()()))())','((((()()))()))']
def U(t): return (t,)
def P(t,s): return tuple(sorted((t,s),key=repr))
def parse(s):
    stack=[]
    for ch in s:
        if ch=='(': stack.append([])
        elif ch==')':
            t=tuple(sorted(stack.pop(),key=repr))
            if stack: stack[-1].append(t)
            else: return t
    raise ValueError(s)
def show(t): return '('+''.join(map(show,t))+')'
@lru_cache(None)
def size(t): return 1+sum(map(size,t))
@lru_cache(None)
def ab(t):
    if not t: return 1,(1,)
    if len(t)==1:
        a,b=ab(t[0]); return a,(a,)+b
    s,t=t; a,b=ab(s); c,e=ab(t)
    n=max(len(b),len(e)); b=b+(0,)*(n-len(b)); e=e+(0,)*(n-len(e))
    if s==t:
        return comb(a+1,2)+sum(comb(z+1,2) for z in b),(0,)+tuple(a*z for z in b)
    return a*c+sum(z*y for z,y in zip(b,e)),(0,)+tuple(c*z+a*y for z,y in zip(b,e))
def wt(i): return w if i<2 else Q(1)
def norm2(b): return sum(wt(i)*z*z for i,z in enumerate(b))
def normalized(t):
    a,b=ab(t); D=lam**(size(t)+1)
    return Q(a)/D,tuple(Q(z)/D for z in b)
guards=[]
def le(a,b,label):
    a,b=Q(a),Q(b)
    assert a<=b,(label,a,b)
    # Clear denominators, translating if necessary to natural numbers.
    m,n=a.numerator*b.denominator,b.numerator*a.denominator
    shift=max(0,-m,-n)
    guards.append((m+shift,n+shift,label))
def inK(a,x2,label):
    le(0,a,label); le(0,x2,label)
    le(a,u,label); le(x2,v*v,label)
    le(a,1,label); le(x2,(1-a)**2,label)
def ceilroot(q,label):
    scale=10**8
    k=isqrt(q.numerator*scale**2//q.denominator)+1
    r=Q(k,scale)
    le(q,r*r,label)
    return r
def main():
    E=set(map(parse,E_strings))
    assert len(E)==9 and all(size(t)>=2 for t in E)
    for t in E:
        a,b=normalized(t)
        le(a,1,'exception A '+show(t))
    # Bases and closure for two exceptional children and leaf compositions.
    for t in [U(L),P(L,L),P(L,U(L))]:
        assert t in E
    tests=[U(t) for t in E]+[P(L,t) for t in E]+[P(L,U(t)) for t in E]
    tests += [P(s,t) for s,t in combinations_with_replacement(sorted(E,key=repr),2)]
    for t in tests:
        if t not in E:
            a,b=normalized(t); inK(a,norm2(b),'finite '+show(t))
    # Regular binary: upper convolution.
    for a,x in corners:
        for c,y in corners:
            inK(a*c+x*y,(c*x+a*y)**2,'regular binary')
        for k,r in [(1,1),(1,2),(2,3)]:
            # Unary, leaf+binary, leaf+unary, respectively.
            inK(k*a/lam**r,(w*k*k*a*a+x*x)/lam**(2*r),'regular unary/leaf')
    # One exceptional child and one regular child: operator bound.
    for t in sorted(E,key=repr):
        c,e=normalized(t)
        d2=sum(z*z/wt(i) for i,z in enumerate(e))
        f2=sum(wt(i+1)*z*z for i,z in enumerate(e))
        g2=sum(wt(i+1)**2*z*z/wt(i) for i,z in enumerate(e))
        le(g2,f2,'g<=f '+show(t))
        dh=ceilroot(d2,'d ceiling '+show(t))
        gh=ceilroot(g2,'g ceiling '+show(t))
        for a,x in corners:
            A=c*a+dh*x
            X2=c*c*x*x+f2*a*a+2*c*a*gh*x
            inK(A,X2,'exception operator '+show(t))
    return len(tests),len(guards)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--lean-out')
    args=parser.parse_args()
    tests,n=main()
    print(f'PASS: {tests} finite compositions, {n} exact rational guards')
    if args.lean_out:
        with open(args.lean_out,'w') as f:
            f.write('import Std\nnamespace WeightedCactus56\n')
            for i,(a,b,label) in enumerate(guards):
                f.write(f'-- {label}\ntheorem guard_{i} : ({a} : Nat) <= {b} := by decide\n')
            for i in range(len(guards)):
                f.write(f'#print axioms guard_{i}\n')
            f.write('end WeightedCactus56\n')

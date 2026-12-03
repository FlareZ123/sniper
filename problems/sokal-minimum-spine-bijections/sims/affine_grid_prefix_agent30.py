#!/usr/bin/env python3
"""Exact low-prefix budgets and stochastic-grid diagnostics for linear-a extension.
The theorem is analytic; all coefficient tests use fractions, no numerical signs.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import factorial, prod
from random import Random
from pathlib import Path
from runpy import run_path
helpers = run_path(str(Path(__file__).with_name("affine-grid-third-agent30.py")))
mul, add, scale, polyprod, le, ev = (helpers[n] for n in ("mul", "add", "scale", "polyprod", "le", "ev"))

def abscoeff(p): return tuple(abs(v) for v in p)
def sub(a,b): return add(a,scale(b,-1))
def rise(n,start=0): return polyprod([(F(start+i),F(1)) for i in range(n)])
def shift(a): return (F(0),)+tuple(a)
def at(p,k): return p[k] if k<len(p) else F(0)
def trim(a):
    n=len(a)
    while n>1 and not a[n-1]: n-=1
    return a[:n]

def prefix_budget(low):
    """Return exact low shape tangent and comparison polynomials E0,E1,E2,J."""
    l=len(low);s=low[-1];q0=low[0]+1
    assert q0<=l-1 and l>=2 and len(set(low))==l and low==tuple(sorted(low))
    b=q0 if q0 in low else q0-1
    fac=[rise(m) for m in low];H=polyprod(fac);P=(F(0),)
    B=(F(0),);E1=(F(0),);E2=(F(0),)
    for i,m in enumerate(low):
        others=polyprod(fac[:i]+fac[i+1:])
        for q in range(q0,m+1):
            P=add(P,mul(others,polyprod([(F(v),F(1)) for v in range(m) if v!=m-q])))
            c=polyprod([(F(q-n,m-n),F(-1,m-n)) for n in low if n!=m])
            term=scale(mul(mul(others,rise(m-q)),c),factorial(q-1))
            B=add(B,term)
            if q<m:E1=add(E1,scale(abscoeff(term),m-b))
            elif m>q0:E2=add(E2,scale(shift(abscoeff(term)),m-b))
            else:assert m==b==q0
    A=trim(sub(P,B));E0=shift(P)
    J0=(F(0),)
    for q in range(q0,s+1):
        k=max(q+1-l,0);p=max(l-q-1,0)
        J0=add(J0,scale(polyprod([(F(s),F(1))]*p),F(2*factorial(q-1),(2*s)**k)))
    J=mul(H,add(J0,(F(2**l*factorial(l-2)*3**(l-2)),)))
    # all polynomials supported on k0,...,sum(low)+l-1-q0; A strictly positive there
    K=sum(low)+l-1-q0;low_degree=l-int(low[0]==0)
    for pol in (A,E0,E1,E2,J):
        assert all(not c for c in pol[:low_degree])
        assert all(not c for c in pol[K+1:])
    if not all(at(A,k)>0 for k in range(low_degree,K+1)):
        return A,E0,E1,E2,J,None
    # Explicit integer C: beta<=1/C, T>=C*h>=C, exp(s beta)<2.
    # Require budget <= A/2 to preserve strict support. Monotone in C.
    C=max(20,10*s)
    def good(C):
        return le(add(add(scale(E0,F(1,C)),scale(E1,F(2,C))),add(scale(E2,F(2,C*C)),scale(J,F(1,C**(l-1))))),scale(A,F(1,2)))
    lo=C-1;hi=C
    while not good(hi):lo=hi;hi*=2
    while lo+1<hi:
        mid=(lo+hi)//2
        if good(mid):hi=mid
        else:lo=mid
    return A,E0,E1,E2,J,hi


def grid_check(low,q,ms,T):
    """Verify normalized signed divided difference and exact stochastic budget."""
    l=len(low);s=low[-1];h=len(ms);e=[m-q for m in ms];Q=max(s,q)
    assert min(ms)-max(s,q)>=T>=4*Q
    a=max(s,q);k=min(l,q+1);p=l-k;extra=q+1-k
    eta=[0,0]+list(range(1,q));grid={(j,v):(F(e[j]+eta[v]),F(1)) for j in range(h) for v in range(q+1)}
    D=polyprod(grid.values())
    def cleared(visited,num=(F(1),),scalar=F(1)):
        return scale(mul(num,polyprod(v for xy,v in grid.items() if xy not in visited)),scalar)
    S=(F(0),);U=(F(0),);paths=0
    def walk(j,v,visited,num):
        nonlocal S,U,paths
        pos=(j,v);visited=visited|{pos};den=grid[pos]
        if v<k:pn=(F(a),F(1));hn=(den[0]-a,)
        else:pn=(F(2*a),);hn=(den[0]-2*a,F(1))
        assert all(c>=0 for c in hn)
        if v==q:S=add(S,cleared(visited,mul(num,pn)));paths+=1
        else:walk(j,v+1,visited,mul(num,pn))
        if j==h-1:U=add(U,cleared(visited,mul(num,hn)));paths+=1
        else:walk(j+1,v,visited,mul(num,hn))
    walk(0,0,set(),(F(1),));assert add(S,U)==D
    C=(F(0),);terms=0
    # q+1 x-grid levels, l constant levels, total q+l vertical moves.
    for cols in combinations_with_replacement(range(h),q+l):
        visited=set();constant=1;left=0
        for v,right in enumerate(cols):
            for j in range(left,right+1):
                if v<=q:visited.add((j,v))
                else:constant*=ms[j]-low[v-q-1]
            left=right
        for j in range(left,h):constant*=ms[j]-low[-1]
        C=add(C,cleared(visited,scalar=F(prod(e),constant)));terms+=1
    R=scale(mul(C,polyprod([(F(q-m),F(-1)) for m in low])),factorial(q-1))
    scalar=F(factorial(q-1),(2*a)**extra)*F(T,T-2*a)**h*F(h,T)**(l-1)
    bound=scale(mul(D,polyprod([(F(a),F(1))]*p)),scalar)
    assert le(abscoeff(R),bound),(low,q,ms,T)
    nodes=list(low)+list(ms)
    for x in (F(1,3),F(3,2),F(q+1)):
        b=F(0)
        for m in ms:
            lc=prod(F(q-x-n,m-n) for n in nodes if n!=m)
            b+=factorial(q-1)*lc/prod(x+m-q+i for i in range(q))
        uq=prod(1+x/v for v in e)
        assert ev(R,x)/ev(D,x)==b/uq
    return paths,terms


def low_perturbation_check(low,ms,T):
    l=len(low);s=low[-1];h=len(ms);q0=low[0]+1;b=q0 if q0 in low else q0-1
    U=polyprod([(F(1),F(1,m-b)) for m in ms]);beta=F(h,T)
    G=F(T+s,T)**(h-1)
    for a in low[1:]:
        for q in range(q0,a+1):
            V=polyprod([(F(1)+F(a-q,m-a),F(1,m-a)) for m in ms])
            diff=sub(V,U);assert all(c>=0 for c in diff)
            if q<a:bound=scale(U,beta*(a-b)*G)
            elif a==q0:bound=(F(0),)
            else:bound=scale(shift(U),beta*F(a-b,T)*G)
            assert le(diff,bound),(low,ms,T,a,q)
    assert le(sub(U,(F(1),)),scale(shift(U),beta))


def sum_check(low,h,Q,T):
    l=len(low);s=low[-1];q0=low[0]+1;b=q0 if q0 in low else q0-1
    assert Q>=s and T>=max(4*Q,20*h,10*s*h)
    actual=(F(0),);bound=(F(2**l*factorial(l-2)*3**(l-2)),)
    for q in range(q0,Q+1):
        a=max(q,s);w=max(q+1-l,0);p=max(l-q-1,0)
        fact=F(factorial(q-1),(2*a)**w)
        actual=add(actual,scale(polyprod([(F(a),F(1))]*p),fact*F(T,T-2*a)**h*F(T+q-b,T)**h))
        if q<=s:bound=add(bound,scale(polyprod([(F(s),F(1))]*p),2*fact))
    assert le(actual,bound),(low,h,Q,T)


def main():
    rng=Random(3012473);n=paths=terms=0
    for low in [(0,1),(0,2),(0,1,2),(0,1,3),(0,2,4),(0,1,2,3),(0,1,3,5),(0,1,2,3,4),(1,2,3),(1,3,5),(2,3,4,5),(2,4,5,7)]:
        for h in range(1,4):
            for q in range(low[0]+1,6):
                T=max(4*max(q,low[-1]),20*h,10*low[-1]*h)
                ms=tuple(max(q,low[-1])+T+v for v in sorted(rng.sample(range(3*h+5),h)))
                p,t=grid_check(low,q,ms,T);n+=1;paths+=p;terms+=t
                low_perturbation_check(low,ms,T)
    print('grid configurations',n,'stochastic paths',paths,'divided differences',terms,'PASS')
    nc=0
    for low in [(0,1),(0,1,2),(0,2,3),(0,1,3,5),(0,1,2,3,4),(1,2,3),(1,3,5),(2,3,4,5),(2,4,5,7)]:
        for h in [1,2,4,8,16,32]:
            Q=max(low[-1],3*(len(low)+h)-1)
            T=max(4*Q,20*h,10*low[-1]*h)
            sum_check(low,h,Q,T);nc+=1
    print('exact sum bounds',nc,'PASS')
    count=0;bad=[];maxc={}
    for l in range(2,7):
        for m in range(l-1):
            for tail in combinations(range(m+1,9),l-1):
                low=(m,)+tail
                A,E0,E1,E2,J,C=prefix_budget(low);count+=1
                if C is None:bad.append(low)
                else:maxc[l]=max(maxc.get(l,0),C)
    print('low prefixes',count,'non-strict',len(bad),'maximum C per length',maxc)
    if bad:print('non-strict sample',bad[:20])
    for low in [(0,1),(0,2),(0,1,2),(0,1,3),(0,2,3),(0,1,2,3),(0,1,3,5),(0,1,2,3,4),(0,1,2,3,4,5),(0,1,2,3,4,5,6),(0,1,2,3,4,5,6,7),(1,2,3),(1,2,4),(1,3,5),(2,3,4,5),(2,4,5,7)]:
        A,*_,C=prefix_budget(low);print('prefix',low,'C',C,'strict degrees',len(A)-(len(low)-int(low[0]==0)))
if __name__=='__main__':main()

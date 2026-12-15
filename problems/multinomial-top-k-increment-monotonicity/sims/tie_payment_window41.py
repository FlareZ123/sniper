#!/usr/bin/env python3
"""Exact replay of dimension-free Muirhead tie-payment and early TP2 window."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import factorial
from random import Random


def M(E,z0):
    return max((s+1)*(E+1-s*z0) for s in range(E//z0+1))


def eta(k,r,t):
    z0=r+1; E=t-((k+1)*z0+k-1)
    return None if E<0 else F((k-1)*z0,(z0+2)*M(E,z0))


def verify_scalar_and_allocation():
    gates=profiles=inverses=paired=0
    for k in range(2,81):
        for z0 in range(1,16):
            for E in range(31):
                maximum=M(E,z0)
                if z0==1:
                    assert maximum==(E+2)**2//4
                for z in range(z0,z0+E//(k+1)+1):
                    left=E-(k+1)*(z-z0)
                    for s in range(left//z+1):
                        e=left-s*z
                        assert (s+1)*(e+1)<=maximum
                        assert z*(z0+2)*maximum>=z0*(z+2)*(s+1)*(e+1)
                        gates+=1
    rng=Random(51593441)
    # Full inverse lists for exact labelled tuples. Higher count excess,
    # tie multiplicities and low coordinates are varied independently.
    for _ in range(3000):
        k=rng.randrange(2,31); m=k-1; z=rng.randrange(1,10)
        q=rng.randrange(2,9); low=rng.randrange(0,6)
        high=[z+1+rng.randrange(0,5) for _ in range(m)]
        x=tuple(high+[z]*q+[rng.randrange(z) for _ in range(low)])
        i=m; j=m+1; e=sum(h-z-1 for h in high)
        ratio=F(0)
        for a in range(m):
            y=list(x);y[i]-=1;y[a]+=1;y=tuple(y)
            assert sorted(y,reverse=True)[k-1]==z and y[i]==z-1
            high_choices=[b for b,c in enumerate(y) if c>=z+2]
            tie_choices=[b for b,c in enumerate(y) if c==z]
            S=sum(y[b] for b in high_choices)
            assert a in high_choices and j in tie_choices and len(tie_choices)==q-1
            assert S<=(z+2)*(e+1)
            alloc=F(y[a],(q-1)*S)
            allocation_numerator=0
            for b in high_choices:
                for c in tie_choices:
                    xx=list(y);xx[i]+=1;xx[b]-=1;xx=tuple(xx)
                    assert xx[i]==xx[c]==z and sum(v>z for v in xx)==m
                    assert sum(v==z for v in xx)==q
                    yy=list(xx);yy[i]-=1;yy[b]+=1
                    assert tuple(yy)==y
                    inverses+=1
                    allocation_numerator+=y[b]
            assert allocation_numerator==(q-1)*S
            ratio+=F(z,y[a])*alloc
            v=list(x);v[i]+=1;v[j]+=1
            w=list(y);w[i]+=2
            vv=v.copy();vv[a]+=1;vv[j]-=1
            assert vv==w and v[a]>=v[j]
            u,b=rng.randrange(1,9),rng.randrange(1,9)
            A,B=v[a],v[j]
            diff=u**(A+1)*b**(B-1)+b**(A+1)*u**(B-1)-u**A*b**B-b**A*u**B
            assert diff==(u*b)**(B-1)*(u-b)*(u**(A-B+1)-b**(A-B+1))>=0
            paired+=1
            if sum(x)<=80:
                assert F(factorial(x[i]),factorial(y[i]))*F(factorial(x[a]),factorial(y[a]))==F(z,y[a])
        assert ratio>=F(m*z,(q-1)*(z+2)*(e+1))
        profiles+=1
    print(f'PASS {gates} scalar window gates, {profiles} loss profiles, {inverses} inverse tuples, {paired} Muirhead pairs')


def norm(x,r,k):
    return sum(sorted((r,)+tuple(c for g in x for c in g),reverse=True)[:k])


def marks(x,groups):
    for i,((w,_),block) in enumerate(zip(groups,x)):
        for c,m in Counter(block).items():
            b=list(block);b[b.index(c)]+=1
            yield c,w,m,x[:i]+(tuple(sorted(b,reverse=True)),)+x[i+1:]


@lru_cache(maxsize=200000)
def events(x,groups,k,r):
    base=norm(x,r+1,k); A=B=0
    for _,w,m,y in marks(x,groups):
        d=norm(y,r,k)-base
        assert d in (-1,0,1)
        A+=w*m*(d==1); B+=w*m*(d==-1)
    return A,B,norm(x,r,k)==base-1


def masses(groups,k,r,T,silent=0):
    events.cache_clear()
    Q=silent+sum(w*m for w,m in groups)
    state={tuple((0,)*m for w,m in groups):1}
    result=[]; states=transitions=0
    for t in range(T+1):
        nxt=defaultdict(int); A=B=D=L=G=0
        for x,mass in state.items():
            alpha,beta,delta=events(x,groups,k,r)
            flat=sorted((c for g in x for c in g),reverse=True); z=flat[k-1]
            assert delta==(z<=r)
            A+=mass*alpha;B+=mass*beta;D+=mass*delta
            if silent:nxt[x]+=mass*silent
            for c,w,m,y in marks(x,groups):
                nxt[y]+=mass*w*m
                ay,_,_=events(y,groups,k,r)
                L+=mass*w*m*max(0,alpha-ay)
                if z>=r+1 and c==z-1:
                    assert ay-alpha==w
                    G+=mass*w*m*w
                transitions+=1
            states+=1
        assert sum(state.values())==Q**t
        result.append((A,B,D,L,G));state=nxt
    return result,states,transitions


def verify_literal():
    cases=[
        (((1,2),(4,2),(15,2)),4,0,11),
        (((1,2),(100,4)),4,0,11),
        (((1,4),(3,4)),6,0,15),
        (((1,4),(9,5)),7,0,17),
        (((1,1),(3,2),(7,2)),3,1,13),
        (((1,3),(101,3)),4,1,15),
        (((2,3),(5,2)),3,2,17),
        (((1,2),(17,3)),3,3,21),
        (((1,3),(3,3)),4,2,21),
        (((1,7),),5,2,25),
    ]
    checks=mono=silent_checks=states=transitions=0
    for groups,k,r,T in cases:
        Q=sum(w*m for w,m in groups)
        seq,s,m=masses(groups,k,r,T);states+=s;transitions+=m
        for t in range(T):
            A,B,D,L,G=seq[t];A1,B1,D1,*_=seq[t+1]
            h=eta(k,r,t)
            if h is None:assert L==0
            else:
                assert G>=h*L
                assert A1>=Q*A-(1-h)*L
                checks+=1
            if h is None or h>=1:
                assert A1>=Q*A and D1<=Q*D and A1*D>=A*D1
                mono+=1
        if r==0:
            seq,s,m=masses(groups,k,r,T,silent=13);states+=s;transitions+=m
            for t in range(T):
                h=eta(k,r,t)
                if h is None or h>=1:
                    A,B,D,*_=seq[t];A1,B1,D1,*_=seq[t+1]
                    assert B==B1==0 and A1*D>=A*D1
                    silent_checks+=1
    print(f'PASS {checks} exact weighted gain/loss gates, {mono} monotone/determinant steps, {silent_checks} silent determinants, {states} equal-rate states, {transitions} mark classes')


if __name__=='__main__':
    verify_scalar_and_allocation();verify_literal()

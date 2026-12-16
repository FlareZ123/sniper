#!/usr/bin/env python3
"""Exact diagnostics for articulation-attachment identities. No theorem relies on sampling."""
from fractions import Fraction as Q
from random import Random
from math import factorial
from functools import reduce
from operator import mul

def minima(rows):
    out={frozenset()}
    for r in rows:
        nxt={t for t in out if t&r}
        nxt.update(t|{c} for t in out if not t&r for c in r)
        keep=[]
        for t in sorted(nxt,key=lambda t:(len(t),tuple(sorted(t)))):
            if not any(s<=t for s in keep):keep.append(t)
        out=set(keep)
    return out

def wt(t,w):return reduce(mul,(w[c] for c in t),Q(1))
def W(rows,w):return sum((wt(t,w) for t in minima(rows)),Q(0))
def stats(rows,marks,w):
    ms=minima(rows);F=sum((wt(t,w) for t in ms),Q(0));B=sum((wt(t,w) for t in ms if not t&marks),Q(0))
    E=sum((wt(t|{c},w) for t in ms if not t&marks for c in marks if all(any((t|{c})&r=={v} for r in rows) for v in t)),Q(0))
    assert 0<=E<=sum((w[c] for c in marks),Q(0))*B
    return F,B,E

def color_stats(rows,c,w):
    U=[r for r in rows if c not in r];R=[r-{c} for r in rows if c in r];ms=minima(U)
    b=sum((wt(t,w) for t in ms),Q(0));d=sum((wt(t,w) for t in ms if all(t&r for r in R)),Q(0));a=W(U+R,w)
    assert d<=a<=b and a-d<=(1-w[c])*(b-d)
    assert W(rows,w)==a+w[c]*(b-d)
    return a,b,d

def exp_neg_lower(t):return sum(((-t)**j/Q(factorial(j)) for j in range(16)),Q(0))
def sharp(A,D,w):
    f=W(A,w);g=W(A+[D],w);t=sum((w[c] for c in D),Q(0))
    assert t<=1
    assert f-g<=exp_neg_lower(t)*f,(A,D,w,f,g,t)

rng=Random(491712)
def random_rows(colors,w,n,force=None):
    out=[]
    for j in range(n):
        row=set([force]) if force is not None and j==0 else set()
        for c in rng.sample(colors,len(colors)):
            if rng.randrange(3)==0 and sum((w[z] for z in row|{c}),Q(0))<=1:row.add(c)
        if not row:row={rng.choice(colors)}
        out.append(frozenset(row))
    return out

def basic_trials(n=800):
    strict_color=0;strict_row=0;zero_cases=0
    for _ in range(n):
        w={i:Q(rng.randrange(0,6),10) for i in range(11)};c=0
        A=random_rows(list(range(6)),w,rng.randrange(1,5));B=random_rows([0,6,7,8,9,10],w,rng.randrange(1,5),force=c)
        a,b,d=color_stats(A,c,w);A0,B0,D0=color_stats(B,c,w)
        lhs=W(A+B,w);assert lhs==a*A0+w[c]*(b*B0-d*D0)
        if B0>D0:
            z=(A0-D0)/(B0-D0);assert 0<=z<=1-w[c]
            w1=w|{11:z};assert lhs==D0*W(A,w)+(B0-D0)*W(A+[frozenset({c,11})],w1)
            strict_color+=1
        else:assert lhs==D0*W(A,w);zero_cases+=1
        w[12]=w[0];B=[frozenset(12 if i==0 else i for i in r) for r in B]
        C=frozenset(random_rows(list(range(6)),w,1)[0]);E=set()
        for i in rng.sample([6,7,8,9,10,12],6):
            if rng.randrange(2) and sum((w[j] for j in C|E|{i}),Q(0))<=1:E.add(i)
        E=frozenset(E);Fa,Ba,Ea=stats(A,C,w);Fb,Bb,Eb=stats(B,E,w)
        lhs=W(A+B+[C|E],w);assert lhs==Fa*Fb-Ba*Bb+Ea*Bb+Eb*Ba
        if Bb:
            z=Eb/Bb;assert z<=sum((w[j] for j in E),Q(0));w1=w|{11:z}
            assert lhs==(Fb-Bb)*Fa+Bb*W(A+[C|{11}],w1);strict_row+=1
        else:assert lhs==Fb*Fa;zero_cases+=1
    print(f'{n} color + {n} row articulation identities PASS; nontrivial {strict_color}, {strict_row}; zero cases {zero_cases}')

def build_theta_trial(paths):
    rows=[set(),set()];w={};nextc=0
    def newcolor(mass):
        nonlocal nextc
        c=nextc;nextc+=1;w[c]=mass;return c
    for L in paths:
        vs=[0]+list(range(len(rows),len(rows)+L-1))+[1]
        rows.extend(set() for _ in range(L-1))
        for u,v in zip(vs,vs[1:]):
            c=newcolor(Q(rng.randrange(0,4),12));rows[u].add(c);rows[v].add(c)
    corecolors=list(w)
    for c in rng.sample(corecolors,min(2,len(corecolors))):
        z=newcolor(Q(rng.randrange(1,4),12))
        rows.extend([{c,z},{c,z,newcolor(Q(rng.randrange(0,3),12))}])
    r=rng.randrange(1,2+sum(L-1 for L in paths));rem=1-sum(w[c] for c in rows[r]);c=newcolor(min(rem,Q(1,6)));rows[r].add(c)
    z=newcolor(Q(1,6));rows.extend([{c,z},{z}])
    for i,r in enumerate(rows):
        rem=1-sum(w[c] for c in r)
        assert rem>=0
        if i==0:rem*=Q(rng.randrange(0,5),4)
        if rem:r.add(newcolor(rem))
    return [frozenset(r) for r in rows[1:]],frozenset(rows[0]),w

def theta_trials(n=180):
    for i in range(n):
        A,D,w=build_theta_trial(rng.choice([(1,2,2),(1,2,3),(2,2,2),(2,2,3),(1,1,2),(1,1,1)]))
        sharp(A,D,w)
    print(f'{n} attached row-row theta adjunctions (arbitrary frequency, partial D) PASS')

if __name__=='__main__':
    basic_trials();theta_trials()

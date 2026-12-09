#!/usr/bin/env python3
"""Finite exact all-height/all-profile decision procedure for a fixed positive lower tail."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import factorial,prod
import argparse,time
from one_tail_poly_agent36 import add,linmul,shift,certify,Stats
from long_tail_poly_agent36 import countpoly

@lru_cache(None)
def grouped(tail):
    a=(None,)+tail;w=len(a);out=Counter()
    def walk(i,remain,lower,sign):
        if i==0:
            out[remain[0],tuple(sorted(lower,reverse=True))]+=sign;return
        for p,j in enumerate(remain):
            v=a[i]+j-i
            if v>=0:walk(i-1,remain[:p]+remain[p+1:],lower+(v,),sign*(-1 if (len(remain)-1-p)%2 else 1))
    walk(w-1,tuple(range(w)),(),1)
    assert out[0,tail]==1
    return tuple((d,v,sgn) for (d,v),sgn in out.items() if sgn)

def elementary(v):
    p=[1]+[0]*len(v)
    for x in v:
        for j in range(len(v),0,-1):p[j]+=p[j-1]*x
    return p+[0]

def affine_nodes(terms,marks):
    out=[]
    for d,v,sgn in terms:
        e=elementary(v)
        out.append(tuple((e[r-1],d*e[r-1]+e[r]) for r in marks))
    return out

def contents(w,E,last):
    def go(r,e,rev):
        if r==1:yield tuple(reversed(rev));return
        for m in range(1+min(e//(r-1),last) if r==w else 1+e//(r-1)):
            yield from go(r-1,e-m*(r-1),rev+(m,))
    return go(w,E,())

def profile_tree(tail,terms,marks,nodes):
    B=tail[0];lead=terms.index((0,tail,1));num=prod(map(factorial,tail));neg=[]
    for i,(d,v,sgn) in enumerate(terms):
        if i==lead:continue
        ratios=tuple(max(Fraction(m*B+k,M*B+K),Fraction(m,M)) for (m,k),(M,K) in zip(nodes[i],nodes[lead]))
        assert all(0<=q<1 for q in ratios),(tail,terms[i],ratios)
        if sgn<0:
            mass=Fraction(-sgn*factorial(B)*num,factorial(B+d)*prod(map(factorial,v)))
            neg.append((mass,ratios))
    stats=Counter()
    def go(prof,j0,masses):
        if sum(masses)<=1:
            stats['orthant_leaves']+=1;return None
        stats['unsafe_profiles']+=1;stats['max_total_marks']=max(stats['max_total_marks'],sum(prof))
        children=[]
        for j in range(j0,len(marks)):
            q=list(prof);q[j]+=1
            child=go(tuple(q),j,tuple(x*rr[j] for x,(_,rr) in zip(masses,neg)))
            if child is not None:children.append((j,child))
        return (prof,children)
    root=go((0,)*len(marks),0,tuple(m for m,r in neg))
    return root,stats

def polynomial_nonnegative(p,stats,context):
    # Complete Newton-shift test, no preassigned cutoff. Positive leading term
    # forces all finite differences eventually positive; negative leading term
    # yields a concrete negative integer argument (doubling search).
    stats['polynomials']+=1
    if not p:stats['identically_zero']+=1;return
    if p[-1]<0:
        from one_tail_poly_agent36 import value
        x=0
        while value(p,x)>=0:x=2*x+1
        raise AssertionError(('COUNTEREXAMPLE',context,x,value(p,x)))
    n=0
    while not all(x>=0 for x in p):
        if p[0]<0:raise AssertionError(('COUNTEREXAMPLE',context,n,p[0]))
        p=tuple(p[i]+(p[i+1] if i+1<len(p) else 0) for i in range(len(p)))
        n+=1
    stats['newton_rays']+=1;stats['explicit_points']+=n;stats['max_shift']=max(stats['max_shift'],n)

def prove(tail,marks,cmin=0,cmax=None,prune=True):
    w=1+len(tail);E=sum(tail);B=tail[0];terms=grouped(tail);nodes=affine_nodes(terms,marks)
    root,stats=profile_tree(tail,terms,marks,nodes)
    lead=terms.index((0,tail,1));negative=[i for i,t in enumerate(terms) if t[-1]<0]
    print('profile tree',tail,marks,'terms',len(terms),dict(stats),flush=True)
    if root is None:return stats
    for ix,counts in enumerate(contents(w,E,tail[-1])):
        if ix<cmin or (cmax is not None and ix>=cmax):continue
        off=sum((r+2)*m for r,m in enumerate(counts))-E;A0=max(B,off);s0=A0-off
        P=[tuple(sgn*x for x in shift(countpoly(v,counts),s0)) for d,v,sgn in terms]
        # use x=A-A0 as polynomial variable, the same as s-s0
        weights=[tuple((m,m*A0+k) for m,k in ns) for ns in nodes]
        stats['contents']+=1
        def visit(t,p):
            prof,children=t
            if prune:
                D=p[lead]
                for i in negative:D=add(D,p[i])
                if all(x>=0 for x in D):
                    stats['content_orthant_leaves']+=1
                    return
            Q=()
            for pp in p:Q=add(Q,pp)
            polynomial_nonnegative(Q,stats,(tail,counts,A0,prof,marks))
            for j,child in children:
                visit(child,[linmul(pp,*ns[j]) for pp,ns in zip(p,weights)])
        visit(root,P)
    return stats

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('tail',type=str,nargs='+');p.add_argument('--cubic-only',action='store_true');p.add_argument('--no-content-prune',action='store_true');p.add_argument('--content-min',type=int,default=0);p.add_argument('--content-max',type=int);a=p.parse_args();start=time.monotonic()
    for t in a.tail:
        tail=tuple(map(int,t.split(',')));assert len(tail)>=2 and min(tail)>0 and tuple(sorted(tail,reverse=True))==tail
        marks=(3,) if a.cubic_only else tuple(range(3,len(tail)+2))
        stats=prove(tail,marks,a.content_min,a.content_max,not a.no_content_prune);print('CERTIFICATE PASS' if a.content_min==0 and a.content_max is None else 'CHUNK PASS',tail,marks,dict(stats),'range',a.content_min,a.content_max,'elapsed',round(time.monotonic()-start,3),flush=True)

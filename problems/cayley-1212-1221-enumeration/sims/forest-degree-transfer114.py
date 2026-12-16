#!/usr/bin/env python3
"""Exact all-insertion binomial-degree dual for hereditary good forests.

Topology: bit tuple of consecutive overlap edges, with None the empty
forest. Each root has one private gap-block, each overlap edge one
positive gap-block, and uncovered gaps are singletons. The symbolic
transition is independent of reservoir lengths. All arithmetic integers.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
from math import comb
import importlib.util
from pathlib import Path


def roots(top): return 0 if top is None else len(top)+1


def keys(top):
    r=roots(top)
    return tuple(('p',i) for i in range(r))+tuple(('o',i) for i in range(r-1) if top[i])


def events(top):
    if top is None: return ()
    ev=[('F',0)]
    for i,b in enumerate(top):
        ev.extend((('F',i+1),('L',i)) if b else (('L',i),('F',i+1)))
    ev.append(('L',len(top)))
    return tuple(ev)


def gapkeys(ev):
    active=set(); out=[None]
    for t,i in ev:
        if t=='F': active.add(i)
        else: active.remove(i)
        a=sorted(active)
        if not a: out.append(None)
        elif len(a)==1: out.append(('p',a[0]))
        elif len(a)==2 and a[1]==a[0]+1: out.append(('o',a[0]))
        else: raise ValueError('bad topology')
    return tuple(out)


# Components of successor reservoir sum: ('whole',key), ('up',key),
# ('left',key), ('right',key), ('const',c). Each old private endpoint
# block splits exactly once. Old swallowed private block has p+1 and
# multiplier p. Old uncovered gaps have length one.
@lru_cache(None)
def transitions(top):
    ev=events(top); g=gapkeys(ev); r=roots(top)
    fi={i:j for j,(a,i) in enumerate(ev) if a=='F'}
    li={i:j for j,(a,i) in enumerate(ev) if a=='L'}
    out=[]
    for a,b in product(range(len(g)),repeat=2):
        if a>b or any(g[j] is not None and g[j][0]=='o' for j in (a,b)): continue
        if a==b and g[a] is not None: continue
        swallowed={i for i in range(r) if a<=fi[i] and li[i]<b}
        # If both endpoints lie in the same private block they would
        # violate avoidance, already excluded above.
        seq=[]
        for j,k in enumerate(g):
            endpts=[]
            if j==a: endpts.append(('F',r))
            if j==b: endpts.append(('L',r))
            if endpts:
                comps=[('const',1)]*(len(endpts)+1) if k is None else [('left',k),('right',k)]
                assert len(comps)==len(endpts)+1
                for c,e in zip(comps,endpts): seq.extend([('gap',c),('event',e)])
                seq.append(('gap',comps[-1]))
            else:
                c=('const',1) if k is None else (('up',k) if k[0]=='p' and k[1] in swallowed else ('whole',k))
                seq.append(('gap',c))
            if j<len(ev) and ev[j][1] not in swallowed: seq.append(('event',ev[j]))
        # New maximal order; verify F,L orders agree and all nonempty
        # active blocks have permitted size. All private reservoirs must
        # exist. Old swallowed endpoints remain as ordinary events; gaps
        # on both sides are still counted, without an extra constant.
        order=[x[1] for kind,x in seq if kind=='event' and x[0]=='F']
        if order!=[x[1] for kind,x in seq if kind=='event' and x[0]=='L']: continue
        ix={i:j for j,i in enumerate(order)}
        groups=defaultdict(list); active=set(); good=True
        for kind,x in seq:
            if kind=='event':
                t,i=x
                if t=='F': active.add(ix[i])
                else: active.remove(ix[i])
                continue
            aa=sorted(active)
            if not aa:
                assert x==('const',1)
                continue
            if len(aa)==1: k=('p',aa[0])
            elif len(aa)==2 and aa[1]==aa[0]+1: k=('o',aa[0])
            else: good=False; break
            groups[k].append(x)
        if not good or any(('p',i) not in groups for i in range(len(order))): continue
        nt=tuple(int(('o',i) in groups) for i in range(len(order)-1))
        # Every old variable is used once, except a private split appears twice.
        used=Counter(x for k in groups.values() for op,x in k if op!='const')
        assert set(used)==set(keys(top))
        split=tuple(k for k in keys(top) if used[k]==2)
        assert all(v in (1,2) for v in used.values())
        assert all(k[0]=='p' for k in split)
        s=tuple(('p',i) for i in sorted(swallowed))
        out.append((nt,int(g[a] is None)+int(g[b] is None),tuple(tuple(groups[k]) for k in keys(nt)),split,s))
    return tuple(out)


def numeric(top,p,T):
    nt,free,groups,split,swallowed=T
    d=dict(zip(keys(top),p))
    mult=1
    for k in swallowed: mult*=d[k]
    for vals in product(*(range(1,d[k]+1) for k in split)):
        a=dict(zip(split,vals)); q=[]
        for components in groups:
            s=0
            for op,k in components:
                if op=='const': s+=k
                elif op=='up': s+=d[k]+1
                elif op=='whole': s+=d[k]
                elif op=='left': s+=a[k]
                elif op=='right': s+=d[k]-a[k]+1
                else: raise ValueError(op)
            q.append(s)
        yield tuple(q),mult


@lru_cache(None)
def compositions(n,k):
    if k==0: return ((),) if n==0 else ()
    if k==1: return ((n,),)
    return tuple((i,)+x for i in range(n+1) for x in compositions(n-i,k-1))


def dual(top,T,degree):
    nt,free,groups,split,swallowed=T
    ix={k:i for i,k in enumerate(keys(top))}
    # Combine the constants in each reservoir first. Keeping separate
    # constants would also be valid by Vandermonde.
    gg=[]
    for g in groups:
        c=sum(k for op,k in g if op=='const')
        gg.append(tuple((op,k) for op,k in g if op!='const')+((('const',c),) if c else ()))
    for allocation in product(*(compositions(d,len(g)) for d,g in zip(degree,gg))):
        old=[0]*len(ix); w=1
        for g,ds in zip(gg,allocation):
            for (op,k),d in zip(g,ds):
                if op=='const': w*=comb(k+d-1,d)
                elif op=='up': old[ix[k]]+=d+1;w*=d+1
                else: old[ix[k]]+=d
        for k in split: old[ix[k]]+=1
        yield tuple(old),w


def evaluate(p,degree):
    w=1
    for a,m in zip(p,degree): w*=comb(a+m-1,m)
    return w


def literal_counts(nmax):
    path=Path(__file__).with_name('deficit-neutral114.py')
    spec=importlib.util.spec_from_file_location('literal',path)
    mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
    ans=[]
    for n in range(nmax+1):
        c=Counter()
        for w in mod.triples(n):
            d=mod.diagram(w,n)
            if d is not None: c[d[-1]]+=1
        ans.append(c)
    return ans


def forward(nmax,cap=None):
    states={(None,(),0):1}; results=[Counter({0:1})]; layers=[states]
    for n in range(1,nmax+1):
        ss=defaultdict(int)
        for (top,p,D),v in states.items():
            for T in transitions(top):
                nt,f,*_=T
                if cap is not None and D+f>cap: continue
                for q,w in numeric(top,p,T): ss[nt,q,D+f]+=v*w
        c=Counter()
        for (top,p,D),v in ss.items():
            w=v
            for x in p[:roots(top)]:w*=x
            c[D]+=w
        results.append(c); states=ss; layers.append(states)
    return results,layers


def backward(n,cap):
    # Only topology/deficit reachability, then exact backward degrees.
    top_layers=[{(None,0)}]
    arcs=[]
    for j in range(n):
        ss=set();aa=defaultdict(list)
        for top,D in top_layers[-1]:
            for T in transitions(top):
                nt,f,*_=T
                if D+f<=cap:
                    ss.add((nt,D+f));aa[nt,D+f].append((top,D,T))
        top_layers.append(ss); arcs.append(aa)
    # Separate terminal deficit for exact polynomial comparison.
    states=defaultdict(int)
    for top,D in top_layers[-1]:
        deg=(1,)*roots(top)+(0,)*(len(keys(top))-roots(top))
        states[top,D,deg,D]+=1
    for j in reversed(range(n)):
        ss=defaultdict(int)
        for (nt,D,deg,Dfinal),v in states.items():
            for top,d,T in arcs[j][nt,D]:
                for old,w in dual(top,T,deg): ss[top,d,old,Dfinal]+=v*w
        states=ss
    return Counter({Dfinal:v for (top,d,deg,Dfinal),v in states.items()})


def check_local():
    tests=0
    for top in [None]+[bits for r in range(1,5) for bits in product((0,1),repeat=r-1)]:
        for T in transitions(top):
            nt,f,groups,split,swallowed=T
            for p in [(1,)*len(keys(top)),tuple(1+i%3 for i in range(len(keys(top))) )]:
                for deg in [(0,)*len(keys(nt)),(1,)*len(keys(nt)),tuple(i%3 for i in range(len(keys(nt))))]:
                    a=sum(w*evaluate(q,deg) for q,w in numeric(top,p,T))
                    b=sum(w*evaluate(p,old) for old,w in dual(top,T,deg))
                    assert a==b,(top,T,p,deg,a,b)
                    tests+=1
    print('Local full degree-transfer identities:',tests,flush=True)


if __name__=='__main__':
    check_local()
    literal=literal_counts(4)
    fs,layers=forward(6)
    assert fs[:5]==literal,(fs[:5],literal)
    print('Literal/forward totals:',[sum(x.values()) for x in fs],flush=True)
    for n in range(6):
        for B in (4,5,6,2*n):
            if B<0:continue
            exp=Counter({d:v for d,v in fs[n].items() if d<=B})
            got=backward(n,B)
            assert got==exp,(n,B,got,exp)
    print('Exact capped backward/forward polynomial comparisons: 24',flush=True)

#!/usr/bin/env python3
"""Finite diagnostics for marker-at-birth and frozen exceptional triples.
Independent literal token construction; standard library only.
"""
from itertools import product
from collections import Counter
from math import comb
import random

F,M,L=0,1,2

def init(m):
    z=[(F,1)]
    for i in range(2,m+1):
        z.extend(((F,i),(L,i-1)))
    z.append((L,m))
    return tuple(z)

def blocks(w,active):
    """Private and overlap gap counts, plus exact private gaps, in active order."""
    pos={x:i for i,x in enumerate(w)}
    p=[];o=[];g=[]
    for j,a in enumerate(active):
        left=pos[(L,active[j-1])] if j else pos[(F,a)]
        right=pos[(F,active[j+1])] if j+1<len(active) else pos[(L,a)]
        assert left<right
        p.append(right-left);g.append(tuple(range(left+1,right+1)))
        if j+1<len(active):
            ol=pos[(F,active[j+1])];orr=pos[(L,a)]
            assert ol<orr
            o.append(orr-ol)
    assert sum(p)+sum(o)==len(w)-1
    return tuple(p),tuple(o),g

def insert(w, additions):
    by=dict(additions)
    assert len(by)==len(additions)
    out=[]
    for i,x in enumerate(w):
        if i in by:out.append(by[i])
        out.append(x)
    if len(w) in by:out.append(by[len(w)])
    return tuple(out)

def gen(w,active,k,last,children,merges):
    if k>last:
        _,_,g=blocks(w,active)
        for mm in product(*g):
            yield insert(w,list(zip(mm,[(M,a) for a in active]))),tuple(active),children,merges
        return
    _,_,g=blocks(w,active)
    for i in range(len(active)-2):
        for j in range(i+2,len(active)):
            swallowed=active[i+1:j]
            for opts in product(*(g[u] for u in range(i,j+1))):
                add=[(opts[0],(F,k)),(opts[-1],(L,k))]
                add+=list(zip(opts[1:-1],[(M,a) for a in swallowed]))
                yield from gen(insert(w,add),active[:i+1]+(k,)+active[j:],k+1,last,
                    {**children,k:swallowed},merges+((k,) if len(swallowed)>1 else ()))

def random_history(m,n,rng):
    w=init(m);active=tuple(range(1,m+1));children={};merges=()
    for k in range(m+1,m+n+1):
        _,_,g=blocks(w,active)
        i=rng.randrange(len(active)-2);j=rng.randrange(i+2,len(active))
        swallowed=active[i+1:j];opts=[rng.choice(g[u]) for u in range(i,j+1)]
        w=insert(w,[(opts[0],(F,k)),(opts[-1],(L,k))]+list(zip(opts[1:-1],[(M,a) for a in swallowed])))
        active=active[:i+1]+(k,)+active[j:];children[k]=swallowed
        if len(swallowed)>1:merges+=(k,)
    _,_,g=blocks(w,active)
    w=insert(w,list(zip([rng.choice(x) for x in g],[(M,a) for a in active])))
    return w,active,children,merges

def check(m,n,data):
    word,final_roots,children,merges=data
    pos={x:i for i,x in enumerate(word)}
    # Full regular triple avoidance (not merely endpoint containment).
    for a in range(1,m+n+1):
        assert pos[F,a]<pos[M,a]<pos[L,a]
        for b in range(a+1,m+n+1):
            assert sum(pos[F,a]<pos[t,b]<pos[L,a] for t in (F,M,L))<=1
    bad=set(range(1,m+1))|set(merges)
    def rep(a):
        while a not in bad:
            assert len(children[a])==1
            a=children[a][0]
        return a
    def tree(a):
        a=rep(a)
        return a,tuple(tree(b) for b in children.get(a,()))
    forest=tuple(tree(a) for a in final_roots)
    def shape(t):return tuple(shape(c) for c in t[1])
    def size(s):return 1+sum(map(size,s))
    def label(s,seq):
        assert size(s)==len(seq)
        a=max(seq);rest=list(seq);rest.remove(a);r=[];offset=0
        for c in s:
            z=size(c);r.append(label(c,rest[offset:offset+z]));offset+=z
        assert offset==len(rest)
        return a,tuple(r)
    marks=[a for t,a in word if t==M and a in bad]
    offset=0
    for tr in forest:
        sh=shape(tr);z=size(sh)
        assert label(sh,marks[offset:offset+z])==tr
        offset+=z
    assert offset==len(marks)
    W=tuple(x for x in word if x[1] in bad)
    scaffold=tuple(x for x in W if x[1]<=m)
    orig=init(m);_,_,g=blocks(orig,tuple(range(1,m+1)))
    assert scaffold==insert(orig,list(zip([x[0] for x in g],[(M,a) for a in range(1,m+1)])))
    active=tuple(range(1,m+1));w=W
    p,o,_=blocks(w,active)
    assert sum(p)+sum(o)==len(W)-1
    for k in range(m+1,m+n+1):
        sw=children[k]
        i=active.index(sw[0])-1;j=i+len(sw)+1
        assert i>=0 and j<len(active) and active[i+1:j]==sw
        assert tuple(rep(a) for a in sw)==tuple(rep(a) for a in children[k])
        p,o,g=blocks(w,active)
        new_active=active[:i+1]+(k,)+active[j:]
        if k in bad:
            # Activation alone changes the active endpoints but no token.
            assert (F,k) in w and (L,k) in w and (M,k) in w
            np,no,_=blocks(w,new_active)
            vl=p[i]-np[i];vr=p[j]-np[i+2]
            assert 0<vl<p[i] and 0<vr<p[j]
            assert np==p[:i]+(p[i]-vl,sum(p[i+1:j])+sum(o[i+1:j-1]),p[j]-vr)+p[j+1:]
            assert no==o[:i]+(o[i]+vl,o[j-1]+vr)+o[j:]
        else:
            assert len(sw)==1
            inserted=set(w)|{(F,k),(M,k),(L,k)}
            nw=tuple(x for x in word if x in inserted)
            assert len(nw)==len(w)+3
            # Positions of the three newborn tokens as gaps of the old word.
            old=set(w);idx=0;slots={}
            for x in nw:
                if x in old:idx+=1
                else:slots[x[0]]=idx
            assert slots[F] in g[i] and slots[M] in g[i+1] and slots[L] in g[j]
            np,no,_=blocks(nw,new_active)
            vl=p[i]-np[i];vr=p[j]-np[i+2]
            assert 0<=vl<p[i] and 0<=vr<p[j]
            assert np==p[:i]+(p[i]-vl,p[i+1]+1,p[j]-vr)+p[j+1:]
            assert no==o[:i]+(o[i]+vl+1,o[j-1]+vr+1)+o[j:]
            w=nw
        active=new_active
        # All currently maximal own markers are private among active spans.
        for a in active:
            assert all(not(pos[F,b]<pos[M,a]<pos[L,b]) for b in active if b!=a)
    assert w==word and active==final_roots
    return len(merges)

def seed_count(p,o,n):
    """Exact forward recursion with arbitrary initial lengths."""
    st={(tuple(p),tuple(o)):1}
    for _ in range(n):
        nxt=Counter()
        for (p,o),v in st.items():
            r=len(p)
            for i in range(r-2):
                prodm=1
                for j in range(i+2,r):
                    prodm*=p[j-1]
                    center=sum(p[i+1:j])+sum(o[i+1:j-1])+j-i-1
                    for a in range(1,p[i]+1):
                        for b in range(1,p[j]+1):
                            pp=p[:i]+(a,center,b)+p[j+1:]
                            oo=o[:i]+(o[i]+p[i]-a+1,o[j-1]+p[j]-b+1)+o[j:]
                            nxt[pp,oo]+=v*prodm
        st=nxt
    from math import prod
    return sum(v*prod(p) for (p,o),v in st.items())

def main():
    rng=random.Random(12120261213);count=merges_count=0
    for m,maxn in [(3,5),(4,4),(5,3),(6,2),(7,1)]:
        for n in range(maxn+1):
            cc=0
            for data in gen(init(m),tuple(range(1,m+1)),m+1,m+n,{},()):
                merges_count+=check(m,n,data);count+=1;cc+=1
            assert cc==seed_count((1,)*m,(1,)*(m-1),n)
            print('exhaustive',m,n,cc)
    random_count=2000
    for _ in range(random_count):
        m=rng.randrange(3,30);n=rng.randrange(1,70)
        merges_count+=check(m,n,random_history(m,n,rng))
    comparisons=0
    for m in range(3,7):
        for n in range(4):
            base=seed_count((1,)*m,(1,)*(m-1),n)
            for _ in range(12):
                # Small seeds keep the exact state DP inexpensive.
                p=tuple(rng.randrange(1,4) for _ in range(m));o=tuple(rng.randrange(1,4) for _ in range(m-1))
                Z=sum(p)+sum(o)-(2*m-1)
                q=seed_count(p,o,n)
                assert q<=comb(3*n+m+Z,Z)*base
                comparisons+=1
    print('PASS',count,'literal histories,',random_count,'random histories,',merges_count,'merge activations,',comparisons,'seed inequalities')
if __name__=='__main__':main()

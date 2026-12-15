#!/usr/bin/env python3
"""Exact low-inventory/shadow state certificate for the rank-four suffix."""
from collections import defaultdict, deque
from fractions import Fraction as F
from math import comb

def expand(g):
    return tuple((g[i] if i<len(g) else 0)+(g[i-1] if i else 0)
                 for i in range(len(g)+1))

def weight(v,bits):
    return sum(t << (bits-i) for i,t in enumerate(v))

def greedy(g,w):
    h=[]
    for j,c in enumerate(expand(g)):
        u=1 << (3-j)
        n=min(c,w//u); w-=n*u; h.append(c-n)
    if w or h[3] or not any(h): return None
    return tuple(h[:3])

def rows(w,bits=3):
    def rec(j,mass):
        if j==bits:
            yield (mass,); return
        u=1<<(bits-j)
        for t in range(mass//u+1):
            if j==0 and t>1: break
            for tail in rec(j+1,mass-t*u):yield (t,)+tail
    yield from rec(0,w)

def peval(h,x): return sum(t*x**i for i,t in enumerate(h))
def deriv(h,x): return sum(i*t*x**(i-1) for i,t in enumerate(h) if i)
def step(h,v):
    a=expand(h);n=max(len(a),len(v))
    return tuple((a[i] if i<len(a) else 0)-(v[i] if i<len(v) else 0) for i in range(n))

def exact_head_graph():
    # Relaxed depth-independent states: literal rank caps at early
    # levels can only remove paths. Positivity is necessary in low zone.
    root=((1,0,0),(1,0,0))
    seen={root};q=deque([root]);bad=defaultdict(set)
    while q:
        g,h=q.popleft()
        assert all(t>=0 for t in h)
        a=expand(h)
        for w in range(weight(expand(g),3)+1):
            gp=greedy(g,w)
            if gp is None:continue
            for v in rows(w):
                hp=tuple(x-y for x,y in zip(a,v))
                if hp[3]<0:continue
                if hp[3]>0:raise AssertionError((g,h,v,hp))
                if hp[0]<0 or hp[2]<0:continue
                hp=hp[:3]
                if hp[1]<0:
                    if hp[0]!=1 or 4*hp[2]<hp[1]**2:continue
                    assert gp[0]==0 and gp[2]>0
                    bad[gp,hp].add((g,h,v));continue
                nxt=(gp,hp)
                if nxt not in seen:seen.add(nxt);q.append(nxt)
        assert len(seen)<=100 # fail-closed finite bound; closure is 80
    return seen,bad

def main():
    seen,bad=exact_head_graph()
    assert len(seen)==80 and len(bad)==12
    critical={p for p in bad if p[0][2]==1 and 4*p[1][2]>p[1][1]**2}
    I=((0,1,1),(1,-1,1));II=((0,0,1),(1,-3,3))
    assert critical=={I,II}
    assert bad[II]=={((1,r,1),(1,r,1),(0,r+4,r-2,1)) for r in (2,3)}
    names={'A':(1,0,0),'B':(1,1,0),'C':(1,2,0),'D':(1,1,1),
           'E':(1,2,1),'F':(1,3,1)}
    inv={v:k for k,v in names.items()}
    heads={g for g,h in seen if g==h and g[0]==1 and g[2]<=1}
    assert heads==set(names.values())
    edges=set()
    for n,g in names.items():
        if n in 'EF':continue
        for w in range(weight(expand(g),3)+1):
            gp=greedy(g,w)
            if gp not in inv:continue
            v=tuple(a-b for a,b in zip(expand(g),gp+(0,)))
            assert min(v)>=0 and v[0]==0 and weight(v,3)==w
            edges.add((n,inv[gp],v[1:]))
    assert edges=={
        ('A','A',(1,0,0)),('A','B',(0,0,0)),
        ('B','B',(1,1,0)),('B','C',(0,1,0)),
        ('B','D',(1,0,0)),('B','E',(0,0,0)),
        ('C','E',(1,1,0)),('C','F',(0,1,0)),
        ('D','D',(1,1,1)),('D','E',(0,1,1))}
    surviving=[]
    for v in [(0,0,0,0)]+[tuple(int(j==i) for j in range(4)) for i in range(4)]:
        gp=greedy(I[0],weight(v,3))
        if gp is not None:surviving.append((gp,step(I[1],v),v))
    assert surviving==[((0,1,2),(1,0,0,0),(0,0,0,1))]
    assert greedy(II[0],1)==II[0]
    assert [w for w in range(weight(expand(II[0]),3)+1)
            if greedy(II[0],w) is not None]==[1]
    h=II[1];states=[h]
    for _ in range(3):
        h=step(h,(0,0,0,1));states.append(h)
    assert peval(states[3],F(3,4))<0
    assert peval(states[0],1)==peval(states[1],1)==peval(states[2],1)==1
    assert all(deriv(states[t],1)==2+2**t for t in (0,1,2))
    surviving=[]
    for t in (1,2):
        for w in (1,3,5):
            for v in rows(w,4):
                hp=step(states[t],v)
                if peval(hp,1)<0:continue
                if peval(hp,1)==0 and deriv(hp,1)!=0:continue
                if peval(hp,F(3,4))<0:continue
                surviving.append((t,v,hp))
    assert surviving==[(1,(0,0,0,0,1),(1,-1,-2,2,1))]
    assert peval(step(states[2],(0,0,0,0,1)),F(3,4))==F(-1,512)
    h=(1,-1,-2,2,1); d=[0]*5
    for j,c in enumerate(h):
        for i in range(j+1):d[4-j+i]+=c*comb(j,i)*(-1)**i
    assert d==[1,-2,-2,5,-1]
    print('PASS: 80 exact shadow states, 12 first-negative states, 2 critical cases, 10 head edges, 1 possible failed suffix.')

if __name__=='__main__':main()

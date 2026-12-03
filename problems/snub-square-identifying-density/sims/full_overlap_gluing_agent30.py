#!/usr/bin/env python3
"""Exact integer pattern-overlap and gluing certificate. Python standard library only."""
from base64 import b64decode
from zlib import decompress
from struct import iter_unpack
from functools import lru_cache
from fractions import Fraction
from pathlib import Path

SCALE = 10_000_000
SHIFTS = [(1,1),(-1,0),(-1,1),(-1,2),(-2,0),(-1,-1),(1,3),(-2,-2),
          (-2,-1),(-2,2),(-3,0),(-1,3),(-3,2),(-3,-1),(-3,1),(-1,4),
          (3,3),(-4,0),(-3,-2)]
DATA = Path(__file__).with_suffix('.b64').read_text().strip()
PHASE = {(0,0):0,(0,1):1,(1,1):2,(1,0):3}

def rotate(u,k):
    x,y=u
    for _ in range(k%4): x,y=-y,x
    return x,y

def g(v,u):
    x,y=v; a,b=rotate(u,PHASE[x%2,y%2]);return x+a,y+b

def reflect(u): return u[::-1]

@lru_cache(None)
def neighbors(v):
    x,y=v; dx,dy=rotate((1,1),PHASE[x%2,y%2])
    return frozenset(((x-1,y),(x+1,y),(x,y-1),(x,y+1),(x+dx,y+dy)))

@lru_cache(None)
def closed(v): return neighbors(v)|{v}

def ball(v,r):
    result={v}
    for _ in range(r): result |= set().union(*(neighbors(w) for w in result))
    return result
def mask(points,idx): return sum(1<<idx[u] for u in points)

def projection(points,idx):
    # Two lookup tables, each giving the projected bit mask of its input half.
    a=[0]*8;b=[0]*9
    for i,u in enumerate(points):
        j=idx[u]
        if j<8: a[j]=1<<i
        else: b[j-8]=1<<i
    def table(weights):
        out=[0]*(1<<len(weights))
        for p in range(1,len(out)):
            bit=p&-p;out[p]=out[p^bit]|weights[bit.bit_length()-1]
        return out
    return table(a),table(b)

def local_charges():
    for v in PHASE:
        for w in PHASE:
            u=g(v,w)
            assert PHASE[u[0]%2,u[1]%2]==(PHASE[v]+PHASE[w])%4
            assert {g(v,z) for z in neighbors(w)}==neighbors(u)
            assert reflect(g(v,reflect(w)))==g(reflect(v),w)
        assert {reflect(z) for z in neighbors(v)}==neighbors(reflect(v))
    S=ball((0,0),2);vs=sorted(S);idx={v:i for i,v in enumerate(vs)}
    assert len(vs)==17
    cs=set()
    for v in ball((0,0),4):
        a=closed(v)
        if a<=S:cs.add(a)
        for w in ball(v,2)-{v}:
            b=a^closed(w)
            if b<=S:assert b;cs.add(b)
    cm=[mask(c,idx) for c in cs if not any(d<c for d in cs)]
    assert len(cm)==19
    patterns=[p for p in range(1<<17) if all(p&m for m in cm)]
    assert len(patterns)==101217
    charges=[22*SCALE*bool(p&(1<<idx[(0,0)])) for p in patterns]
    rows=list(iter_unpack('<BHi',decompress(b64decode(DATA))))
    assert len(rows)==612 and len({(j,p) for j,p,z in rows})==612
    assert all(j<len(SHIFTS) and z for j,p,z in rows)
    for j,t in enumerate(SHIFTS):
        a=tuple(u for u in vs if g(t,u) in S);b=tuple(g(t,u) for u in a)
        tab=[0]*(1<<len(a))
        for k,p,z in rows:
            if k==j:assert p<len(tab);tab[p]=z
        for h in (lambda u:u,reflect):
            alo,ahi=projection(tuple(map(h,a)),idx);blo,bhi=projection(tuple(map(h,b)),idx)
            for k,p in enumerate(patterns):
                f=alo[p&255]|ahi[p>>8];z=blo[p&255]|bhi[p>>8]
                charges[k]-=tab[f]-tab[z]
    m=min(charges);T={p for p,z in zip(patterns,charges) if z<70_100_000}
    high=min(z for z in charges if z>=70_100_000)
    assert (m,len(T),high)==(69_999_996,346,70_199_996)
    return vs,T,m,high

def gluing(vs,T):
    C=sorted(closed((0,0))); U=sorted(set().union(*(ball(c,2) for c in C)))
    idx={u:i for i,u in enumerate(U)}
    assert len(C)==6 and len(U)==33
    assert all(d in ball(c,2) for c in C for d in C)
    masks={c:mask((g(c,u) for u in vs),idx) for c in C}
    history=[len(T)];counts=[]
    for _ in range(6):
        configs={c:[(mask((g(c,u) for i,u in enumerate(vs) if (p>>i)&1),idx),p)
                    for p in sorted(T)] for c in C}
        cache={c:{} for c in C};support={c:set() for c in C};n=0
        def rec(remaining,used,val,assign):
            nonlocal n
            if not remaining:
                n+=1
                for c,p in assign:support[c].add(p)
                return
            c=max(remaining,key=lambda c:(masks[c]&used).bit_count())
            inter=masks[c]&used
            if inter not in cache[c]:
                tab={}
                for q,p in configs[c]:tab.setdefault(q&inter,[]).append((q,p))
                cache[c][inter]=tab
            rem=[d for d in remaining if d!=c]
            for q,p in cache[c][inter].get(val&inter,[]):
                rec(rem,used|masks[c],val|q,assign+[(c,p)])
        rec(C,0,0,[])
        counts.append(n);T=set.intersection(T,*support.values());history.append(len(T))
    assert history==[346,262,208,152,72,12,0]
    assert counts==[2756,1624,1270,932,206,4]
    print('Gluing patterns:',history,'compatible tuples:',counts)

def verify():
    vs,T,m,high=local_charges()
    print('Exact charge:',m,'low patterns',len(T),'remaining charge >=',high)
    gluing(vs,T)
    volume=len(ball((0,0),12));assert volume==417
    lower=Fraction(m*volume+high-m,22*SCALE*volume)
    assert lower==Fraction(7297549583,22935000000) and lower>Fraction(7,22)
    print('Universal lower bound:',lower,float(lower))

if __name__=='__main__':verify()

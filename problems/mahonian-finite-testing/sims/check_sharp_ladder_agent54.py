#!/usr/bin/env python3
"""Sharp degree-11 two-lane ladder: 14-cycle witness and overlap bound.
No external dependencies. Universal arguments are analytic; this checks exact
witnesses, literal pattern coefficients, fiber invariance and finite diagnostics.
"""
from collections import Counter
from fractions import Fraction
from itertools import permutations, product
from random import Random

WORDS = sorted(set(permutations((0,0,1,1))))

def marker(w,i):
    return 0<i<len(w)-2 and max(w[i-1],w[i+2])<min(w[i],w[i+1])

def markers(w):
    return [i for i in range(1,len(w)-2) if marker(w,i)]

def sign(w,i):
    return 'F' if w[i-1]>w[i+2] else 'B'

def symbol(w,i):
    return WORDS.index(tuple(j for _,j in sorted((w[i+3*j+t],j) for j in (0,1) for t in (0,1))))

def rung_symbol(w,i):
    # The left marker exceeds its left guard; the right marker need not.
    if min(w[i+3:i+5])>w[i-1]: return symbol(w,i)
    if max(w[i+3:i+5])<w[i-1]: return 6
    return -1

def local_edges(w,a,b):
    i,j=a+1,b-2
    if b-a not in (6,9) or not marker(w,i) or not marker(w,j) or w[a]<w[b]:
        return []
    if b-a==6:
        if sign(w,i)!='F' or sign(w,j)!='B': return []
        r=rung_symbol(w,i)
        return [(i,j)] if r==6 else [(j,i)] if r==0 else []
    h=i+3
    if not marker(w,h): return []
    s0,s1,s2=map(lambda p:sign(w,p),(i,h,j))
    if (s0,s1,s2)==('F','B','F'):
        r,s=rung_symbol(w,i),symbol(w,h)
        if 0<=r<6 and s==r: return [(i,j)]
    if (s0,s1,s2)==('B','F','B'):
        r,s=symbol(w,i),rung_symbol(w,h)
        if s==r+1: return [(j,i)]
    return []

def graph(w):
    edges={}
    for span in (6,9):
        for a in range(len(w)-span):
            for i,j in local_edges(w,a,a+span):
                assert i not in edges
                edges[i]=j
    return edges

def cycles(edges):
    done=set(); out=[]
    for i in edges:
        path=[]; loc={}; j=i
        while j in edges and j not in done and j not in loc:
            loc[j]=len(path); path.append(j); j=edges[j]
        if j in loc: out.append(path[loc[j]:])
        done.update(path)
    return out

def inv(w):
    return sum(a>b for i,a in enumerate(w) for b in w[i+1:])

def transform(w,e):
    q=list(w)
    for i,j in e.items():
        if w[j]>w[j+1]: q[i],q[i+1]=q[i+1],q[i]
    return q

def coefficient(w):
    n=len(w); a=0
    for i in range(n):
        for j in range(i+1,min(n,i+10)):
            v=int(w[i]>w[j]); ee=local_edges(w,i,j) if j-i in (6,9) else []
            assert len(ee)<=1
            for u,t in ee: v+=(1-2*int(w[u]>w[u+1]))*int(w[t]>w[t+1])
            assert 0<=v<=2
            a+=v
        for j in range(i+10,n): a+=int(w[i]>w[j])
    return a

def next_pair(pair,typ,used):
    a,b=pair; word=WORDS[typ]; gaps=[sum(x==0 for x in word[:k]) for k,x in enumerate(word) if x==1]
    bounds=[min(used)-1,a,b,max(used)+1]; result=[]
    for g in gaps:
        lo=bounds[g]; hi=bounds[g+1]
        if result and gaps[0]==g: lo=result[-1]
        x=(lo+hi)/2
        while x in used: x=(x+hi)/2
        result.append(x); used.add(x)
    return tuple(result)

def standardize(w):
    assert len(set(w))==len(w)
    ranks={x:i+1 for i,x in enumerate(sorted(w))}
    return [ranks[x] for x in w]

def witness():
    syms=[x for i in range(6) for x in (i,i)]
    pairs=[(Fraction(0),Fraction(1))]; used=set(pairs[0])
    for typ in syms: pairs.append(next_pair(pairs[-1],typ,used))
    off=min(used)-1
    guards=[off-2*i-(0 if j==0 else 3) for i in range(7) for j in range(2)]+[off-14]
    pairs.append((off-14+Fraction(1,2),off-14+Fraction(3,2)))
    w=standardize([x for g,p in zip(guards,pairs) for x in (g,*p)]+[guards[-1]])
    assert len(w)==43
    assert markers(w)==list(range(1,41,3))
    assert [rung_symbol(w,i) for i in markers(w)[::2]]==list(range(7))
    assert [symbol(w,i) for i in markers(w)[1:-1:2]]==list(range(6))
    assert [sign(w,i) for i in markers(w)]==list('FB'*7)
    assert sorted(map(len,cycles(graph(w))))==[14]
    return w

def check_fiber(w, exhaustive=False):
    m=markers(w); e=graph(w); rng=Random(54)
    masks=range(1<<len(m)) if exhaustive else [rng.randrange(1<<len(m)) for _ in range(20)]
    before=Counter(); after=Counter()
    for mask in masks:
        z=list(w)
        for t,i in enumerate(m):
            if mask>>t&1:z[i],z[i+1]=z[i+1],z[i]
        assert markers(z)==m and graph(z)==e
        c=coefficient(z); f=inv(transform(z,e)); assert c==f
        before[inv(z)]+=1; after[f]+=1
    if exhaustive:
        C=min(before); ell=14
        assert sum(before.values())==sum(after.values())==2**ell
        assert all(after[C+j]==(2*before[C+j] if j%2==0 else 0) for j in range(ell+1))
        print('sharp degree-11 literal witness:', w, 'cycle', cycles(e))
        print('fiber exact orientations',len(masks),'C',C,'excess q=1/2',sum((after[j]-before[j])*Fraction(1,2)**j for j in set(before)|set(after)))

def main():
    w=witness(); check_fiber(w,True)
    # Exactly six canonical interface orders after the guard inequalities
    # forced by an active backward edge on a cycle.
    interface_types=set()
    for p in permutations(range(7)):
        if marker(p,1) and marker(p,4) and sign(p,1)=='B' and sign(p,4)=='F' and p[0]>p[6]:
            z=list(p); z[1:3]=sorted(z[1:3]); z[4:6]=sorted(z[4:6]); interface_types.add(tuple(z))
    assert len(interface_types)==6
    print('six canonical overlap states:', sorted(interface_types))
    rng=Random(54)
    for _ in range(300):
        t=rng.randrange(2,20); w=list(range(1,3*t+2)); rng.shuffle(w)
        check_fiber(w)
        ps=list(range(t+1,3*t+1)); rng.shuffle(ps); gs=list(range(0,t+1)); rng.shuffle(gs)
        w=standardize([x for i in range(t) for x in (gs[i],ps[2*i],ps[2*i+1])]+[gs[-1]])
        check_fiber(w)
        assert all(len(c)==14 for c in cycles(graph(w)))
    print('PASS 600 arbitrary/run inputs, 12000 orientation tests')

if __name__=='__main__':main()

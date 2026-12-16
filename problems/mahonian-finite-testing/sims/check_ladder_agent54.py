#!/usr/bin/env python3
"""Independent Q27 witness and degree-11 ladder construction diagnostic.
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

def local_edges(w,a,b):
    i,j=a+1,b-2
    if b-a not in (6,9) or not marker(w,i) or not marker(w,j) or w[a]<w[b]:
        return []
    if b-a==6:
        if sign(w,i)!='F' or sign(w,j)!='B': return []
        r=symbol(w,i)
        return [(i,j)] if r==5 else [(j,i)] if r==0 else []
    h=i+3
    if not marker(w,h): return []
    s0,s1,s2=map(lambda p:sign(w,p),(i,h,j))
    r,s=symbol(w,i),symbol(w,h)
    if (s0,s1,s2)==('F','B','F') and r<5 and s==r: return [(i,j)]
    if (s0,s1,s2)==('B','F','B') and s>0 and s==r+1: return [(j,i)]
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
    syms=[x for i in range(5) for x in (i,i)]+[5]
    pairs=[(Fraction(0),Fraction(1))]; used=set(pairs[0])
    for typ in syms: pairs.append(next_pair(pairs[-1],typ,used))
    off=min(used)-1
    guards=[off-2*i-(0 if j==0 else 3) for i in range(6) for j in range(2)]+[off-12]
    w=standardize([x for g,p in zip(guards,pairs) for x in (g,*p)]+[guards[-1]])
    assert len(w)==37
    assert markers(w)==list(range(1,35,3))
    assert [symbol(w,i) for i in markers(w)[:-1]]==syms
    assert [sign(w,i) for i in markers(w)]==list('FB'*6)
    assert sorted(map(len,cycles(graph(w))))==[12]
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
        C=min(before); ell=12
        assert sum(before.values())==sum(after.values())==2**ell
        assert all(after[C+j]==(2*before[C+j] if j%2==0 else 0) for j in range(ell+1))
        print('degree-11 literal witness:', w, 'cycle', cycles(e))
        print('fiber exact orientations',len(masks),'C',C,'excess q=1/2',sum((after[j]-before[j])*Fraction(1,2)**j for j in set(before)|set(after)))

def a17_witness(k=3):
    B=3*k; perms=list(permutations(range(k))); words=sorted(set(permutations(tuple(i for i in range(k-1) for _ in range(2)))))
    M=len(words); L=len(perms)*M-1
    z=[]
    for h in range((L+1)//2):
        z.append(h)
        if h!=L-1-h:z.append(L-1-h)
    blocks=[L,L]+z+[L,L]; N=len(blocks); G=k*N+1
    w=[]
    for m,t in enumerate(blocks):
        p=perms[t//M]; u=words[t%M]; g=[2+(N-1-m)*k+j for j in p]
        d=[[] for _ in range(k-1)]
        for j,label in enumerate(u):d[label].append(G+1+2*(k-1)*m+j)
        leader=[G+2*(k-1)*N+2*m+1,G+2*(k-1)*N+2*m+2]
        w.extend(x for a,b in zip(g,[leader]+d) for x in (a,*b))
    w.append(1)
    assert sorted(w)==list(range(1,len(w)+1))
    mset=set(markers(w)); types={}
    for i in mset:
        starts=[i+3*j for j in range(k)]
        if not set(starts)<=mset:continue
        if min(w[i:i+2])<=max(w[j+t] for j in starts[1:] for t in (0,1)):continue
        gs=[w[j-1] for j in starts]; p=tuple(x-1 for x in standardize(gs)); u=tuple(l for _,l in sorted((w[j+t],l) for l,j in enumerate(starts[1:]) for t in (0,1)))
        t=perms.index(p)*M+words.index(u)
        if t<L:types[i]=t
    e={}
    for i,t in types.items():
        a=i-2*B-1;b=i+3*B-1
        if a<0 or b>=len(w) or a+1 not in mset or b-2 not in mset or w[a]<w[b]:continue
        js=[j for j in (i-2*B,i-B,i+B,i+2*B) if types.get(j)==(t+1)%L]
        if js:e[i]=min(js)
    assert len(w)==352 and len(mset)==117 and len(types)==len(e)==35 and list(map(len,cycles(e)))==[35]
    print('independent A17 witness:',len(w),'markers',len(mset),'types',len(types),'cycle lengths',list(map(len,cycles(e))))

def main():
    a17_witness(); w=witness(); check_fiber(w,True)
    rng=Random(54)
    for _ in range(250):
        t=rng.randrange(2,20); w=list(range(1,3*t+2)); rng.shuffle(w)
        check_fiber(w)
        ps=list(range(t+1,3*t+1)); rng.shuffle(ps); gs=list(range(0,t+1)); rng.shuffle(gs)
        w=standardize([x for i in range(t) for x in (gs[i],ps[2*i],ps[2*i+1])]+[gs[-1]])
        check_fiber(w)
        assert all(len(c)==12 for c in cycles(graph(w)))
    count=0
    for n in range(1,5):
        for syms in product(range(6),repeat=2*n-1):
            e={}
            for i in range(n):
                r=syms[2*i]
                if r==5:e[2*i]=2*i+1
                elif i+1<n and syms[2*i+1]==r:e[2*i]=2*i+2
                if r==0:e[2*i+1]=2*i
                elif i>0 and r==syms[2*i-1]+1:e[2*i+1]=2*i-1
            assert not cycles(e);count+=1
    print('abstract no-cycle strings <=4 rungs:',count)
    print('PASS 500 arbitrary/run inputs, 10000 orientation tests')

if __name__=='__main__':main()

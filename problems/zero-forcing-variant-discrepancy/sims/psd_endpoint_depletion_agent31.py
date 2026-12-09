#!/usr/bin/env python3
"""Independent exact-rational diagnostics for PSD endpoint-depletion bound."""
from fractions import Fraction as F
from itertools import combinations
import random

B=F(26,5); K=F(52,21); M=F(5,26); C=F(21,5)

def bits(w):
    while w:
        v=w&-w;w^=v;yield v.bit_length()-1

def mask(vs):return sum(1<<v for v in vs)

def comps(a,w):
    while w:
        c=f=w&-w
        while f:
            v=f&-f;f^=v;z=a[v.bit_length()-1]&w&~c;c|=z;f|=z
        yield c;w^=c

def graph(n,edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a

def force(a,seed,psd):
    w=((1<<len(a))-1)^seed;trace=[]
    while w:
        cs=list(comps(a,w)) if psd else [w];targets={}
        for c in cs:
            x={}
            for u in bits(((1<<len(a))-1)^w):
                v=a[u]&c
                if v and not v&(v-1):x.setdefault(v.bit_length()-1,u)
            if psd and not x:return None
            targets[c]=x
        h=mask(v for x in targets.values() for v in x)
        if not h:return None
        trace.append((w,targets));w^=h
    return trace

def minimum(a,psd):
    for k in range(len(a)+1):
        x=[]
        for s in combinations(range(len(a)),k):
            b=mask(s);f=force(a,b,psd)
            if f is not None:x.append((b,f))
        if x:return x
    raise AssertionError

def nested_transfer(a,s,trace):
    if not trace:return s
    v=next(bits(trace[-1][0]));keep=[];sources=[]
    for w,ds in trace:
        c=next(c for c in ds if c>>v&1)
        x,u=next(iter(ds[c].items()));keep.append(x);sources.append(u)
    w=mask(keep);out=((1<<len(a))-1)^w
    assert out&s==s and out.bit_count()==len(a)-len(trace)
    for x,u in zip(keep,sources):
        assert not w>>u&1 and a[u]&w==1<<x
        w^=1<<x
    assert not w and force(a,out,False) is not None
    return out

def intervals(a,s):
    n=len(a);w=((1<<n)-1)^s;active=s;L=[None]*n;R=[None]*n
    paths=[[v] for v in bits(s)];which={v:i for i,v in enumerate(bits(s))}
    for v in bits(s):L[v]=0
    step=0
    while w:
        step+=1
        for u in bits(active):
            x=a[u]&w
            if x and not x&(x-1):break
        else:raise AssertionError('ordinary seed failed')
        v=x.bit_length()-1;L[v]=step;R[u]=step;paths[which[u]].append(v);which[v]=which[u]
        active^=1<<u;active|=x;w^=x
    for v in bits(active):R[v]=step
    for u in range(n):
        for v in bits(a[u]):assert max(L[u],L[v])<=min(R[u],R[v])
    for x in range(step+1):assert sum(l<=x<=r for l,r in zip(L,R))<=s.bit_count()+1
    return L,R,paths

def fragment_count(paths,w):
    return sum(bool(w>>v&1) and (i==0 or not w>>path[i-1]&1) for path in paths for i,v in enumerate(path))

def check(a,s,trace,ordinary):
    n=len(a);p=ordinary.bit_count();k=s.bit_count();L,R,paths=intervals(a,ordinary)
    def span(w):return min(L[v] for v in bits(w)),max(R[v] for v in bits(w))
    def ep(w,avail):
        lo,hi=span(w)
        return sum(lo<=x<=hi for u in bits(avail) for x in (L[u],R[u]))
    def child_weights(parent,avail,wp,ds):
        cs=list(ds);js={c:span(c) for c in cs};out=[]
        for c,(lo,hi) in js.items():
            al=min(sum(2*l<=x<=2*r for d,(l,r) in js.items() if d!=c) for x in range(2*lo,2*hi+1))
            sources=mask(ds[c].values());assert sources.bit_count()==len(ds[c]) and sources&avail==sources
            cov=sum(L[u]<=lo and hi<=R[u] for u in bits(sources));non=sources.bit_count()-cov
            w=wp*B**(-al-cov)
            assert non<=ep(c,avail)
            out.append((c,w,avail,sources,cov,non,mask(ds[c])))
        # Weighted endpoint branching lemma, at all endpoints of prior births.
        for u in bits(avail):
            for x in (L[u],R[u]):
                assert sum(w for c,w,*_ in out if js[c][0]<=x<=js[c][1])<=K*wp
        return out
    if not trace:return 0
    root=( (1<<n)-1,F(1),0,0,0,0,s )
    parents=[root];prevT=F(p+k);prevE=None;prevS=None;prevCov=None;prevNon=None
    u0=None;total=F(k);count=0
    for j,(white,ds) in enumerate(trace,1):
        children=[]
        for w,wp,avail,sources,cov,non,birth in parents:
            cdict={c:x for c,x in ds.items() if c&w==c}
            assert all(c&birth==0 for c in cdict)
            newavail=(avail&~sources)|birth
            assert newavail&white==0
            children+=child_weights(w,newavail,wp,cdict)
        assert len(children)==len(ds)
        Q=sum(w*fragment_count(paths,c) for c,w,*_ in children)
        S=sum(w*birth.bit_count() for c,w,avail,sources,cov,non,birth in children)
        Cov=sum(w*cov for c,w,avail,sources,cov,non,birth in children)
        Non=sum(w*non for c,w,avail,sources,cov,non,birth in children)
        E=sum(w*ep(c,avail) for c,w,avail,*_ in children)
        T=Q+S
        assert all(w>=B**(-p) for c,w,*_ in children)
        assert S==Cov+Non and Non<=E and Cov<=M*prevT and Q<=prevT
        if j==1:
            assert E<=2*K*k;u0=prevT+C*E
        else:
            assert E<=K*(prevE-prevNon+2*prevS)
            assert prevT+C*E<=B*lastU
        lastU=prevT+C*E
        prevT,prevE,prevS,prevCov,prevNon=T,E,S,Cov,Non
        total+=S;count+=len(children);parents=children
    assert T<=B*lastU
    assert n<=B**p*total<=B**p*(p+F(109,5)*k)*(B**(len(trace)+1)-1)/(B-1)
    return count

def main():
    import networkx as nx
    assert (1+M)+C*2*K*M<=B and 1+C*2*K<=B*C
    gs=[graph(len(g),list(g.edges())) for g in nx.graph_atlas_g() if len(g)]
    rnd=random.Random(3101809)
    for n in range(8,13):
        for _ in range(12):
            q=rnd.choice([.08,.25,.5,.75,.9]);gs.append(graph(n,[(u,v) for u,v in combinations(range(n),2) if rnd.random()<q]))
    cases=nodes=transfers=0
    for a in gs:
        ordinary=minimum(a,False)[0][0];p=ordinary.bit_count();ps=minimum(a,True)
        k=ps[0][0].bit_count();t=min(len(f) for _,f in ps);Lmax=max(len(f) for _,f in ps);d=len(a)-Lmax+t
        assert p<=len(a)-Lmax and len(a)<=29*d*B**d
        for s,tr in ps:
            aug=nested_transfer(a,s,tr);assert aug.bit_count()>=p;transfers+=1
            nodes+=check(a,s,tr,ordinary);cases+=1
    print('graphs',len(gs),'minimum PSD schedules',cases,'nested transfers',transfers,'component nodes',nodes,'PASS')

if __name__=='__main__':main()

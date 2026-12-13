#!/usr/bin/env python3
"""Exact diagnostics for nonsplit central extensions and filtered-module fibers.
The graded tensor helpers are in check_graded_torsion40.py (same directory).
No external packages. The Lie-ring tests use odd p; the flag tests also use p=2.
"""
from itertools import product, combinations
from collections import defaultdict
from math import prod
from random import Random
from check_graded_torsion40 import (add, mul, dot, subgroup, wedge, pairmod, scale,
    beta, map_data, source_tensor, quotient_support, logp)


def elems(ms): return list(product(*(range(h) for h in ms)))
def zero(ms): return (0,)*len(ms)

def all_subgroups(ms):
    V=elems(ms); z=frozenset({zero(ms)}); seen={z}; stack=[z]
    while stack:
        S=stack.pop()
        for v in V:
            if v not in S:
                T=subgroup(list(S)+[v],ms)
                if T not in seen:seen.add(T);stack.append(T)
    return sorted(seen,key=lambda x:(len(x),sorted(x)))

class Target:
    def __init__(self,p,e,us,ws,twists,rows):
        self.p=p;self.e=e;self.us=tuple(us);self.ws=tuple(ws)
        self.twists=tuple(map(tuple,twists));self.rows=list(zip(ws,map(tuple,rows)))
        self.U=elems(us);self.W=elems(ws);self.pm=pairmod(us)
        self.Z=elems(self.pm)
        assert len(twists)==len(us)
        for m,t in zip(us,twists): assert mul(p**e//m,t,ws)==zero(ws)
        for h,row in self.rows:
            assert all(m*a%h==0 for m,a in zip(self.pm,row))
        self.ds={b:{u:self.delta(u,b) for u in self.U if mul(p**b,u,us)==zero(us)} for b in range(1,e+1)}
        self.ks={b:{u for u,v in d.items() if not any(v)} for b,d in self.ds.items()}
        self.js={};self.gammas={}
        for b in range(1,e+1):
            mods=tuple(min(p**b,h) for h in ws);D=set(self.ds[b].values());J={}
            for z in self.Z:
                s=scale(z,self.pm,p**b);v=tuple(a%m for a,m in zip(beta(z,self.rows),mods))
                if v in D:
                    if s in J:assert J[s]==v
                    J[s]=v
            self.js[b]=set(J);self.gammas[b]=J
    def delta(self,u,b):
        assert mul(self.p**b,u,self.us)==zero(self.us)
        mods=tuple(min(self.p**b,h) for h in self.ws)
        return tuple(sum((self.p**b*a//m)*t[j] for a,m,t in zip(u,self.us,self.twists))%h
                     for j,h in enumerate(mods))
    def times(self,n,x):
        u,w=x
        return (mul(n,u,self.us),tuple((n*a+sum((n*v//m)*t[j] for v,m,t in zip(u,self.us,self.twists)))%h
                                     for j,(a,h) in enumerate(zip(w,self.ws))))
    def bracket(self,u,v): return beta(wedge(u,v,self.us),self.rows)
    def affine(self,u,s,b):
        if u not in self.ds[b] or s not in self.js[b]:return False
        mods=tuple(min(self.p**b,h) for h in self.ws)
        return not any(add(self.ds[b][u],self.gammas[b][s],mods))


def sources(p,e):
    out=[]
    for b1,b2 in product(range(1,e+1),repeat=2):
        for c in range(min(b1,b2)+1):
            zz=[]
            for b in (b1,b2): zz.append([0] if b==e else [z for z in range(p**c) if p**(e-b)*z%p**c==0])
            for z1,z2 in product(*zz):out.append(((b1,b2),c,(z1,z2)))
    return out

def literal(H,bs,c,zs):
    """Independent additive presentation count by direct generator-image pairs."""
    ans=0;p=H.p;e=H.e
    for u,v in product(H.U,repeat=2):
        br=H.bracket(u,v)
        if mul(p**c,br,H.ws)!=zero(H.ws):continue
        ns=[]
        for a,b,z in zip((u,v),bs,zs):
            if b==e:ns.append(len(H.W));continue
            n=0
            for w in H.W:
                x,y=H.times(p**b,(a,w))
                if x==zero(H.us) and add(y,mul(z,br,H.ws),H.ws)==zero(H.ws):n+=1
            ns.append(n)
        ans+=prod(ns)
    return ans

def mobius_interval(L,K,p,h):
    if not L<=K:return 0
    if any(mul(p,x,(h,h)) not in L for x in K):return 0
    d=logp(len(K)//len(L),p)
    return (-1)**d*p**(d*(d-1)//2)

def full_transform(H,bs,c,zs,Vs,labels,data,subgroups):
    p,e=H.p,H.e;pm=H.pm
    P={h:subgroup([(p**bs[0]%h,0),(0,p**bs[1]%h)],(h,h)) for h in labels}
    rels=[[] for _ in range(e)]
    if c<e:rels[e-1].append(p**c)
    for b,z in zip(bs,zs):
        if b<e:rels[b-1].append(z)
    # The zero tensor of a power relation is included in its support list.
    source_zs=[source_tensor(z,p,e,labels,b) for b,rr in enumerate(rels,1) for z in rr]
    allrecords=[(Ls,rec) for Ls,records in data.items() if all(P[h]<=L for h,L in zip(labels,Ls)) for rec in records]
    def good(u,v):
        d=wedge(u,v,H.us)[0]
        if mul(p**c,H.bracket(u,v),H.ws)!=zero(H.ws):return False
        for x,b,z in zip((u,v),bs,zs):
            if b<e and not H.affine(x,scale((z*d%pm[0],),pm,p**b),b):return False
        return True
    pred=0;fibers=mob=0
    for Ls,records in data.items():
        if not all(P[h]<=L for h,L in zip(labels,Ls)):continue
        Spre=quotient_support(source_zs,Vs,Ls,labels,p,e)
        inds={h:[i for i,x in enumerate(Vs[h]) if x in Spre[h]] for h in labels}
        def key(im):return tuple(tuple(im[h][i] for i in inds[h]) for h in labels)
        keys={key(im) for u,v,im in records}
        zkey=tuple(tuple(zero(tuple(m for m in H.us if m==h)) for _ in inds[h]) for h in labels)
        # For each D in T with D intersect S=0, compute all affine
        # extension fibers (including noninjective ones) then Mobius invert.
        choices=[]
        for h,L in zip(labels,Ls):
            choices.append([(K,mobius_interval(L,K,p,h)) for K in subgroups[h]
                            if L<=K and K&Spre[h]==L and mobius_interval(L,K,p,h)])
        total=defaultdict(int)
        for choice in product(*choices):
            Ks=tuple(K for K,mu in choice);mu=prod(mu for K,mu in choice)
            aff=defaultdict(int);N=0
            for ker,(u,v,im) in allrecords:
                if not all(K<=L for K,L in zip(Ks,ker)):continue
                ky=key(im)
                if ky==zkey and all(b==e or x in H.ks[b] for x,b in zip((u,v),bs)):N+=1
                if ky in keys and good(u,v):aff[ky]+=1
            assert N>=1
            # Affine solutions differ by the kernel with the same
            # prescribed restriction; beta terms must be fixed by key.
            for ky,n in aff.items():
                assert n==N,(H.us,H.ws,H.twists,H.rows,bs,c,zs,n,N)
                total[ky]+=mu*N;fibers+=1
            mob+=1
        direct=defaultdict(int)
        for u,v,im in records:
            if good(u,v):direct[key(im)]+=1
        assert all(total[k]==direct[k] for k in keys)
        pred+=sum(total.values())
    lift=prod(sum(mul(p**b,w,H.ws)==zero(H.ws) for w in H.W) for b in bs)
    return lift*pred,fibers,mob

def hom_tests():
    p,e=3,2
    setups=[((3,3),(3,),((1,),(0,)),((1,),)),
            ((3,3),(3,),((1,),(1,)),((2,),)),
            ((3,9),(3,),((1,),(0,)),((1,),)),
            ((3,9),(9,),((3,),(0,)),((3,),)),
            ((3,9),(3,9),((1,3),(0,0)),((1,),(3,))),
            ((3,3),(3,3),((1,0),(0,1)),((1,),(2,))),
            ((3,3),(3,),((0,),(0,)),((1,),))]
    checks=fibers=mob=0
    cache={}
    for us,ws,t,rows in setups:
        H=Target(p,e,us,ws,t,rows)
        if us not in cache:
            Vs,labels,data=map_data(p,e,us)
            cache[us]=(Vs,labels,data,{h:all_subgroups((h,h)) for h in labels})
        for bs,c,zs in sources(p,e):
            v,f,m=full_transform(H,bs,c,zs,*cache[us]);d=literal(H,bs,c,zs)
            assert v==d,(us,ws,t,rows,bs,c,zs,v,d)
            checks+=1;fibers+=f;mob+=m
    return checks,fibers,mob

def gluing_test():
    p,e=3,2
    H1=Target(p,e,(3,3),(3,),((1,),(0,)),((1,),))
    H2=Target(p,e,(3,3),(3,),((0,),(1,)),((2,),))
    us=(3,)*4;ws=(3,)*6
    # pair order (01,02,03,12,13,23); internal rows then four cross rows
    rows=((1,0,0,0,0,0),(0,0,0,0,0,2))+tuple(tuple(int(i==j) for i in range(6)) for j in (1,2,3,4))
    ts=((1,0,0,0,0,0),(0,)*6,(0,)*6,(0,1,0,0,0,0))
    G=Target(p,e,us,ws,ts,rows)
    n=0
    for b in range(1,e+1):
        expected={(a[0],0,0,0,0,c[0]) for a,c in product(H1.js[b],H2.js[b])}
        assert G.js[b]==expected
        for s in expected:
            a,c=(s[0],),(s[-1],)
            assert G.gammas[b][s]==H1.gammas[b][a]+H2.gammas[b][c]+(0,)*4
            for u in G.ds[b]:
                assert G.affine(u,s,b)==(H1.affine(u[:2],a,b) and H2.affine(u[2:],c,b))
                n+=1
    return n

class Flag:
    def __init__(self,p,e,ms,K):
        self.p=p;self.e=e;self.ms=tuple(ms);self.U=elems(ms);self.K={b:set(K[b]) for b in K}
        self.z=zero(ms)
        assert self.K[e]==set(self.U)
        for b in range(1,e+1):
            assert all(mul(p**b,x,ms)==self.z for x in self.K[b])
            if b<e:
                assert self.K[b]<=self.K[b+1]
                assert all(mul(p,x,ms) in self.K[b] for x in self.K[b+1])
    def image(self,x,images,target):
        return tuple(sum(a*v[j] for a,v in zip(x,images))%m for j,m in enumerate(target.ms))
    def homs(self,target):
        """Graded maps, every coordinate label determined by its cyclic height."""
        choices=[[v for v in target.U if all(x==0 for x,h in zip(v,target.ms) if h!=m)] for m in self.ms]
        for im in product(*choices):
            if all(self.image(x,im,target) in target.K[b] for b in range(1,self.e+1) for x in self.K[b]):yield im
    def minflag(self):
        return {b:{mul(self.p**(self.e-b),x,self.ms) for x in self.U} for b in range(1,self.e+1)}

def minimum(p,e,m):
    return Flag(p,e,(m,),{b:{(p**(e-b)*x%m,) for x in range(m)} for b in range(1,e+1)})

def direct_sum_flags(fs):
    p,e=fs[0].p,fs[0].e;ms=sum((f.ms for f in fs),())
    return Flag(p,e,ms,{b:{sum(xs,()) for xs in product(*(f.K[b] for f in fs))} for b in range(1,e+1)})

def flag_test():
    p,e=2,3;P1=minimum(p,e,2);P2=minimum(p,e,4)
    Y=Flag(p,e,(2,4),{1:{(0,0),(1,2)},2:{(0,0),(1,0),(0,2),(1,2)},3:set(elems((2,4)))})
    # Y cannot split: its two distinct height labels are each indecomposable,
    # and K1 is diagonal, not the sum of its intersections with the labels.
    assert Y.K[1]!={(x,y) for x in (0,1) for y in (0,2) if (x,0) in Y.K[1] and (0,y) in Y.K[1]}
    src=[P1,P2,Y];end=list(Y.homs(Y));nonunits=[im for im in end if len({Y.image(x,im,Y) for x in Y.U})<len(Y.U)]
    d=logp(len(end)//len(nonunits),p)
    # Omit zero maps (already always in image). The universal map is
    # built explicitly; all nonisomorphism endomorphisms are included.
    copies=[];ims=[]
    for X in src:
        for im in X.homs(Y):
            if not any(any(v) for v in im):continue
            if X is Y and im not in nonunits:continue
            copies.append(X);ims.extend(im)
    E=direct_sum_flags(copies)
    image=lambda x:E.image(x,ims,Y)
    assert {image(x) for x in E.U}==set(Y.U)
    ker={x for x in E.U if image(x)==Y.z}
    # Explicit kernel flag; compute homs using ambient coordinate images
    # restricted to the kernel, independently of composition counting.
    def khom(X):
        n=0
        choices=[[v for v in ker if all(x==0 for x,h in zip(v,E.ms) if h!=m)] for m in X.ms]
        for im in product(*choices):
            if all(X.image(x,im,E) in E.K[b] for b in range(1,e+1) for x in X.K[b]):n+=1
        return n
    diffs=[]
    for X in src:
        a=len(list(X.homs(Y)));b=prod(len(list(X.homs(F))) for F in copies);c=khom(X)
        diffs.append(logp(a,p)-logp(b,p)+logp(c,p))
    assert diffs==[0,0,d]
    # Any flag is realized by a direct sum of cyclic generators at
    # all levels; compute its torsion image by generators rather than
    # enumerating the potentially large additive extension.
    flagchecks=0
    for F in src+[E]:
        for b in range(1,e+1):
            img=subgroup([mul(p**max(c-b,0),x,F.ms) for c in range(1,e+1) for x in F.K[c]],F.ms)
            assert img==F.K[b];flagchecks+=1
    return {'endomorphisms':len(end),'nonunits':len(nonunits),'copies':len(copies),'kernel_order':len(ker),'length_difference':diffs,'flag_realization_checks':flagchecks}

if __name__=='__main__':
    print('nonsplit literal counts, affine fibers, Mobius terms:',hom_tests(),flush=True)
    print('block-gluing colour/affine tests:',gluing_test(),flush=True)
    print('explicit filtered universal-map diagnostic:',flag_test(),flush=True)
    print('PASS')

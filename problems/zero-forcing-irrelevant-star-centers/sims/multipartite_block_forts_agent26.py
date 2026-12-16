#!/usr/bin/env python3
"""Multipartite rooted profiles and equality diagnostics, deterministic exact integers."""
import itertools, random
import block_cycle_relevance_agent26 as base
from block_cycle_relevance_agent26 import adj, forts, get_counts, augment, randgraph, scans, join, full_profiles, IDP

def multi_core(sizes):
    part=[i for i,s in enumerate(sizes) for _ in range(s)]
    return adj(len(part),[(i,j) for i in range(len(part)) for j in range(i+1,len(part)) if part[i]!=part[j]])

IP=(0,0,0,1,0,0)
def merge_part(p,q):
    B,A,P,D,S,E=p; b,a,pp,d,s,e=q
    return (B+b,A+a,P+pp+A*a,D*d,S*d+D*s,E*d+D*e)
def part_stat(p):
    b,e,c,d=p; a=e+c
    return (b,a,0,d,a,e)
IT=(0,0,1,0,0,0,0,0,0,0,0,0)
def merge_across(p,q):
    B,P,D,T,S,R,E,F,U,V,W,L=p
    b,pp,d,t,s,r,e,f,u,v,w,l=q
    return (B+b,P+pp,D*d,T*d+D*t,S+s,R+r+S*s,E+e,F+f+E*e,U+u,V+v+U*u,W+w+V*u+U*v,L+l)
def across_stat(P,sz):
    b,a,p,d,s,e=P
    return (b,p,d,a,s,0,e,0,a if sz>=2 else 0,0,0,a if sz==1 else 0)

def multi_outputs(P, sizes):
    r=len(sizes)
    assert r>=2 and sum(sizes)==len(P)
    parts=[];stats=[];sc=[];j=0
    for s in sizes:
        pp=P[j:j+s];parts.append(pp);j+=s
        pre,suf=scans([part_stat(p) for p in pp],merge_part,IP)
        sc.append((pre,suf));stats.append(across_stat(pre[-1],s))
    AP,AS=scans(stats,merge_across,IT);out=[]
    for i,part in enumerate(parts):
        B,P2,D,T,S,R,E,F,U,V,W,L=merge_across(AP[i],AS[i+1])
        pre,suf=sc[i]
        triples=V if len(part)==1 else V+U*L
        for j in range(len(part)):
            b,a,p,d,s,e=merge_part(pre[j],suf[j+1])
            bo=B+b+a*D+P2+p+(R if r>=3 else F)+W+V*L+a*triples
            eo=D+a+(d*S if r>=3 else 0)+triples
            co=d*E if r==2 else 0
            do=d*T+(s*S if r>=3 else e*E)
            out.append((bo,eo,co,do))
    return out

def partitions(n,lo=1):
    if n==0:yield []
    for a in range(lo,n+1):
        for rest in partitions(n-a,a):yield [a]+rest

def rooted_tests():
    base.rng=random.Random(261204);rng=base.rng
    nt=0;shape=set()
    for k in range(2,8):
        for cuts in range(1,1<<(k-1)):
            sizes=[];s=1
            for i in range(k-1):
                if cuts>>i&1:sizes.append(s);s=1
                else:s+=1
            sizes.append(s)
            if sizes!=sorted(sizes):continue
            shape.add(tuple(sizes))
            for _ in range(16):
                Bs=[randgraph(rng.randrange(1,4)) for i in range(k)]
                if sum(map(len,Bs))>15:continue
                pp=[(b,e,a-e,d) for b,a,e,d in map(get_counts,Bs)]
                pred=multi_outputs(pp,sizes);H=multi_core(sizes)
                for x in range(k):
                    bb=Bs[:];bb[x]=[0]
                    b,a,e,d=get_counts(augment(H,bb),x)
                    assert pred[x]==(b,e,a-e,d),(sizes,pp,x,pred[x],(b,e,a-e,d))
                    nt+=1
    assert (len(shape),nt)==(37,2911)
    return len(shape),nt

def corona_tests():
    shapes=[sz for k in range(3,10) for sz in partitions(k) if len(sz)>=2 and not(len(sz)==2 and min(sz)==1)]
    N=0;minslack=10**9
    for sz in shapes:
        k=sum(sz)
        for mask in range(1<<k):
            P=[(0,0,1,1) if mask>>v&1 else IDP for v in range(k)]
            p=join(multi_outputs(P,sz)[0],P[0]);f=sum(p[:3]);n=k+mask.bit_count()
            assert 3*f>n,(sz,mask,f,n)
            minslack=min(minslack,3*f-n);N+=1
    assert (len(shapes),N,minslack)==(79,21912,1)
    return len(shapes),N,minslack

def random_mixed(n,rng):
    k=1;bs=[];es=[]
    while k<n:
        s=rng.randint(2,min(7,n-k+1));u=rng.randrange(k)
        vs=[u]+list(range(k,k+s-1));k+=s-1
        kinds=['clique','cycle','multi'] if s>=4 else ['clique'] if s==3 else ['edge']
        kind=rng.choice(kinds)
        if kind=='multi':
            sz=rng.choice([z for z in partitions(s) if len(z)>=2 and not(len(z)==2 and min(z)==1)])
            H=multi_core(sz);es.extend((vs[a],vs[b]) for a in range(s) for b in range(a+1,s) if H[a]>>b&1)
            bs.append((('multi',sz),vs))
        elif kind=='cycle':
            es.extend((vs[i],vs[(i+1)%s]) for i in range(s));bs.append((kind,vs))
        else:
            es.extend(itertools.combinations(vs,2));bs.append((kind,vs))
    return adj(n,es),bs

def mixed_tests():
    orig=base.block_out
    def block_out(kind,P):
        if isinstance(kind,tuple) and kind[0]=='multi':return multi_outputs(P,kind[1])
        return orig(kind,P)
    base.block_out=block_out
    rng=random.Random(261206);mark=eq=ng=0
    try:
        for i in range(500):
            A,B=random_mixed(rng.randrange(1,14),rng)
            Q,_=full_profiles(len(A),B)
            for u,q in enumerate(Q):
                b,a,e,d=get_counts(A,u)
                assert q==(b,e,a-e,d),(A,B,u,q,(b,e,a-e,d))
                mark+=1
            F=forts(A);n=len(A)
            assert 3*len(F)>=n
            if 3*len(F)==n:
                eq+=1
                assert all(not(x&y) for j,x in enumerate(F) for y in F[:j])
            ng+=1
    finally:
        base.block_out=orig
    assert (ng,mark,eq)==(500,3708,17)
    return ng,mark,eq

if __name__=='__main__':
    print("PASS rooted",rooted_tests(),"strict coronas",corona_tests(),"mixed",mixed_tests())

#!/usr/bin/env python3
"""Independent exact ranks and full radial profiles for rank-3 + AG factors."""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import Counter
from random import Random

def qi(k,q): return (q**k-1)//(q-1)
def qb(n,k,q):
    if not 0<=k<=n:return 0
    a=b=1
    for i in range(k):a*=q**(n-i)-1;b*=q**(i+1)-1
    assert a%b==0
    return a//b

def wrow(p,q):
    return [1]+[q**(p-min(j,p-j))*qb(p-1,min(j,p-j)-1,q) for j in range(1,p)]+[1]

def insert(v,basis):
    v={k:Q(x) for k,x in v.items() if x}
    while v:
        k=min(v);x=v[k]
        if k not in basis:
            basis[k]={i:c/x for i,c in v.items()};return
        for i,c in basis[k].items():
            v[i]=v.get(i,0)-x*c
            if not v[i]:del v[i]

def rankcols(cols):
    b={}
    for c in cols:insert(dict(enumerate(c)),b)
    return len(b)

def ag_lattice(p,q):
    # Prime fields suffice for the independent finite diagnostic.
    pts=list(product(range(q),repeat=p-1));n=len(pts);idx={v:i for i,v in enumerate(pts)}
    def span(gens):
        base=gens[0];S={base}
        for v in gens[1:]:S={tuple((a+c*(b-d))%q for a,b,d in zip(u,v,base)) for u in S for c in range(q)}
        return sum(1<<idx[v] for v in S)
    levels=[{0}];cl={};bases={0:()}
    for j in range(p):
        nxt=set()
        for m in levels[-1]:
            for i,v in enumerate(pts):
                if m>>i&1:continue
                gens=bases[m]+(v,);s=span(gens);assert s.bit_count()==q**j
                nxt.add(s);bases[s]=gens;cl[m,i]=s
        levels.append(nxt)
    assert [len(z) for z in levels]==[1]+[q**(p-j)*qb(p-1,j-1,q) for j in range(1,p+1)]
    return n,levels,cl

def core_lattice(n,longs):
    allm=(1<<n)-1;covered=set();lines=[]
    for L in longs:
        inds=[i for i in range(n) if L>>i&1];pairs=set(combinations(inds,2));assert not covered & pairs
        covered|=pairs;lines.append(L)
    lines.extend((1<<i)|(1<<j) for i,j in combinations(range(n),2) if (i,j) not in covered)
    levels=[{0},{1<<i for i in range(n)},set(lines),{allm}];cl={}
    for j in range(3):
        for m in levels[j]:
            for i in range(n):
                if m>>i&1:continue
                cand=[v for v in levels[j+1] if (v&m)==m and v>>i&1];assert len(cand)==1;cl[m,i]=cand[0]
    return n,levels,cl

def step(basis,hi,lo,matrices):
    idx={x:j for j,x in enumerate(hi)};nb={}
    for M in matrices:
        mat=[(i,idx[z],c) for i,z,c in M]
        for vec in basis.values():
            out={}
            for i,j,w in mat:
                if j in vec:out[i]=out.get(i,0)+w*vec[j]
            insert(out,nb)
            if len(nb)==len(lo):break
        if len(nb)==len(lo):break
    return nb

def check_ag(p,q):
    m,a,ac=ag_lattice(p,q);basis={0:{0:Q(1)}};w=[1];v=[0]
    for k in range(p,0,-1):
        hi=sorted(a[k]);lo=sorted(a[k-1]);mats=[[] for _ in range(m)];rad=[]
        for i,x in enumerate(lo):
            for e in range(m):
                if x>>e&1:continue
                z=ac[x,e];mats[e].append((i,z,1));rad.append((i,z,1))
        v.append(len(step(basis,hi,lo,[rad])))
        basis=step(basis,hi,lo,mats);w.append(len(basis))
    assert w==wrow(p,q),(p,q,w,wrow(p,q))
    assert v==[0]+[min(w[j-1],w[j]) for j in range(1,p+1)],(p,q,v,w)
    return w,v

def formula(n,lines,p,q):
    av=[n-l.bit_count() for l in lines]
    U=[[int(not(l>>e)&1) for l in lines] for e in range(n)]
    A={};B={}
    for u in U:insert(dict(enumerate(u)),A);insert(dict(enumerate(u)),B)
    assert len(A)==n
    insert(dict(enumerate([1]*len(av))),A);insert(dict(enumerate([1]*len(av))),B)
    w=wrow(p,q)
    def W(j):return w[j] if 0<=j<=p else 0
    h=[W(k)+n*W(k-1)+n*W(k-2)+W(k-3) for k in range(p+4)];hb=h[:]
    for j in range(p+1):
        if j:
            gam=q**(p-1)-(q**(p-j-1) if j<p else 0)
            r=[Q(1,x+gam) for x in av]
            insert(dict(enumerate(r)),A);insert(dict(enumerate(r)),B)
            for u in U:insert(dict(enumerate([x*y for x,y in zip(u,r)])),B)
        v=min(W(j),W(j-1));hb[j+1]+=(W(j)-v)*(len(A)-n)+v*(len(B)-n)
    return h,hb

def exact(n,longs,p,q):
    _,a,ac=core_lattice(n,longs);m,b,bc=ag_lattice(p,q);r=p+3
    levels=[sorted((x,y) for i in range(4) if 0<=k-i<=p for x in a[i] for y in b[k-i]) for k in range(r+1)]
    h=[]
    for weighted in [False,True]:
        basis={0:{0:Q(1)}};profile=[1]
        for k in range(r,0,-1):
            hi,lo=levels[k],levels[k-1];mats=[[] for _ in range(n+m+int(weighted))]
            for i,(x,y) in enumerate(lo):
                rad=Counter()
                for e in range(n+m):
                    if e<n and not(x>>e&1):z=ac[x,e],y
                    elif e>=n and not(y>>(e-n)&1):z=x,bc[y,e-n]
                    else:continue
                    mats[e].append((i,z,1));rad[z]+=1
                if weighted:mats[-1].extend((i,z,Q(c,n+m-x.bit_count()-y.bit_count())) for z,c in rad.items())
            basis=step(basis,hi,lo,mats);profile.append(len(basis))
        h.append(profile)
    return tuple(h),sorted(a[2])

def shape(h,hb):
    assert all(b>=a for a,b in zip(h,hb))
    assert all(hb[j]**2>=hb[j-1]*hb[j+1] for j in range(1,len(hb)-1))
    d=[b-a for a,b in zip(h,hb)];k=max(range(len(d)),key=d.__getitem__)
    assert all(d[i]<=d[i+1] for i in range(k)) and all(d[i]>=d[i+1] for i in range(k,len(d)-1))

if __name__=='__main__':
    count=0
    for p,q in [(1,2),(2,2),(2,3),(2,5),(3,2),(3,3),(3,5),(4,2),(4,3),(5,2)]:
        w,v=check_ag(p,q);count+=1;print('AG ranks PASS',p,q,w,v,flush=True)
    cores=[(4,[]),(5,[7]),(6,[7,25]),(8,[15,56])]
    ncases=0
    for n,longs in cores:
        for p,q in [(2,3),(3,2),(3,3),(4,2)]:
            e,lines=exact(n,longs,p,q);f=formula(n,lines,p,q);assert e==f,(n,longs,p,q,e,f)
            shape(*f);ncases+=1;print('product PASS',ncases,n,p,q,f,flush=True)
    print('PASS',count,'AG rank pairs and',ncases,'independent exact full profiles')

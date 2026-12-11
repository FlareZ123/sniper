#!/usr/bin/env python3
"""Independent full product-flat rational matrices versus exact PMD formula."""
from fractions import Fraction as Q
from itertools import product,combinations
import random
from rank3_pendant_profile_agent61 import Basis,from_rank,from_long,random_lines,graph_rank,rank_binary
from sinclair_k4_check import insert

def qint(k,q): return (q**k-1)//(q-1)
def qbin(p,j,q):
    if not 0<=j<=p:return 0
    v=u=1
    for k in range(j):v*=q**(p-k)-1;u*=q**(k+1)-1
    assert v%u==0
    return v//u

def formula(n,lines,p,q):
    a=[n-l.bit_count() for l in lines]
    U=[[int(not(l>>e)&1) for l in lines] for e in range(n)]
    A=Basis();B=Basis()
    for u in U:A.add(u);B.add(u)
    A.add([1]*len(a));B.add([1]*len(a))
    w=[qbin(p,j,q) for j in range(p+1)]
    def W(j):return w[j] if 0<=j<=p else 0
    h=[W(k)+n*W(k-1)+n*W(k-2)+W(k-3) for k in range(p+4)];hb=h[:]
    for j in range(p+1):
        if j and j<=len(set(a)):
            gam=qint(p,q)-qint(p-j,q);v=[Q(1,x+gam) for x in a]
            A.add(v);B.add(v)
            for u in U:B.add([x*y for x,y in zip(u,v)])
        i=min(W(j),W(j-1));hb[j+1]+=(W(j)-i)*(len(A)-n)+i*(len(B)-n)
    return h,hb

def pg_lattice(p,q):
    # Prime fields suffice for the independent small replay.
    pts=[(0,)*k+(1,)+z for k in range(p) for z in product(range(q),repeat=p-k-1)]
    def span(gens):
        S={(0,)*p}
        for v in gens:S={tuple((a+c*b)%q for a,b in zip(u,v)) for u in S for c in range(q)}
        return S
    levels=[{0}];cl={};bases={0:()}
    for j in range(p):
        nxt=set()
        for m in levels[-1]:
            for i,v in enumerate(pts):
                if m>>i&1:continue
                gens=bases[m]+(v,);s=span(gens);k=sum(1<<l for l,w in enumerate(pts) if w in s)
                nxt.add(k);bases[k]=gens;cl[m,i]=k
        levels.append(nxt)
    assert [len(z) for z in levels]==[qbin(p,j,q) for j in range(p+1)]
    return len(pts),levels,cl

def core_lattice(n,lines):
    levels=[{0},{1<<i for i in range(n)},set(lines),{(1<<n)-1}];cl={}
    for j in range(3):
        for m in levels[j]:
            for i in range(n):
                if m>>i&1:continue
                cand=[v for v in levels[j+1] if (v&m)==m and v>>i&1];assert len(cand)==1;cl[m,i]=cand[0]
    return n,levels,cl

def exact(n,lines,p,q):
    _,a,ac=core_lattice(n,lines);m,b,bc=pg_lattice(p,q);r=p+3
    levels=[sorted((x,y) for i in range(4) if 0<=k-i<=p for x in a[i] for y in b[k-i]) for k in range(r+1)]
    h=[]
    for weighted in [False,True]:
        basis={0:{0:Q(1)}};profile=[1]
        for k in range(r,0,-1):
            hi,lo=levels[k],levels[k-1];idx={X:j for j,X in enumerate(hi)};mats=[[] for _ in range(n+m+int(weighted))]
            for i,(x,y) in enumerate(lo):
                rad={}
                for e in range(n+m):
                    if e<n and not(x>>e&1):z=ac[x,e],y
                    elif e>=n and not(y>>(e-n)&1):z=x,bc[y,e-n]
                    else:continue
                    j=idx[z];mats[e].append((i,j,Q(1)));rad[j]=rad.get(j,0)+1
                if weighted:mats[-1].extend((i,j,Q(c,n+m-x.bit_count()-y.bit_count())) for j,c in rad.items())
            nb={}
            for M in mats:
                for vec in basis.values():
                    out={}
                    for i,j,w in M:
                        if j in vec:out[i]=out.get(i,0)+w*vec[j]
                    insert(out,nb)
                    if len(nb)==len(lo):break
                if len(nb)==len(lo):break
            basis=nb;profile.append(len(basis))
        h.append(profile)
    return tuple(h)

if __name__=='__main__':
    rng=random.Random(6106);count=0
    cores=[from_rank(graph_rank(4,list(combinations(range(4),2)))),from_rank(rank_binary(list(range(1,8)))),(6,random_lines(6,rng)),(8,from_long(8,[15,56]))]
    for n,lines in cores:
        for p,q in [(2,2),(3,2),(3,3)]:
            e=exact(n,lines,p,q);f=formula(n,lines,p,q);assert e==f,(n,lines,p,q,e,f)
            count+=1;print('PASS',count,n,p,q,f,flush=True)
    print('PASS all twelve exact comparisons')

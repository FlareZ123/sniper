#!/usr/bin/env python3
"""Exact integer verifier for flagged four-vertex Ramsey certificates.
No optimization, floating-point arithmetic, or non-stdlib package required.
Usage: python verify_psd41.py psd_certificate.txt exceptional_certificate.txt
"""
from itertools import combinations, permutations
from pathlib import Path
import sys

def edges(n): return list(combinations(range(n),2))
def digits(x,b,n):
    out=[]
    for _ in range(n): out.append(x%b);x//=b
    assert x==0
    return tuple(out)
def code(es,hs):
    return sum(c*3**i for i,c in enumerate(es))+3**len(es)*sum(h*4**i for i,h in enumerate(hs))
def decode(s,n):
    m=n*(n-1)//2;return digits(s%3**m,3,m),digits(s//3**m,4,n)
def transform(es,hs,p,cp):
    n=len(hs);d=dict(zip(edges(n),es))
    return code([cp[d[tuple(sorted((p[i],p[j])))]] for i,j in edges(n)],[cp[hs[i]] for i in p])
def orbit_maps(n,kind=0,exceptional=False):
    ps=[p for p in permutations(range(n)) if kind==0 or (kind==1 and set(p[:2])=={0,1}) or (kind==2 and p[0]==0)]
    cs=[c+(3,) for c in permutations(range(3)) if (kind==0 and not exceptional) or c[0]==0]
    total=3**(n*(n-1)//2)*4**n;mp=[-1]*total;reps=[]
    for i in range(total):
        if mp[i]>=0:continue
        es,hs=decode(i,n)
        if kind==1 and (es[0]==0 or hs[0]==0 or hs[1]==0):continue
        orb={transform(es,hs,p,c) for p in ps for c in cs}
        assert min(orb)==i
        idx=len(reps);reps.append(i)
        for v in orb: assert mp[v]<0;mp[v]=idx
    if kind==0:assert all(x>=0 for x in mp)
    return mp,reps

def read_standard(path):
    rows=Path(path).read_text().splitlines();P,Q=map(int,rows[0].split());assert 0<P<Q
    W={};S=[]
    for line in rows[1:]:
        tag,*ls=line.split();vals=list(map(int,ls))
        if tag=='w':
            i,w=vals;assert 0<=i<656 and w>0 and i not in W;W[i]=w
        else:
            assert tag=='s';ty,w,*v=vals;assert 0<=ty<16 and w>0 and len(v)==36 and any(v);S.append((ty,w,v))
    assert W and S
    return P,Q,W,S

def verify_standard(path):
    P,Q,W,S=read_standard(path)
    pm,pr=orbit_maps(3,1);vm,vr=orbit_maps(3,2);fm,fr=orbit_maps(4)
    hh=[i for i,r in enumerate(vr) if decode(r,3)[1][0]==0];ll=[i for i,r in enumerate(vr) if decode(r,3)[1][0]!=0]
    assert (len(pr),len(hh),len(ll),len(fr),len(fm))==(180,121,355,1585,186624)
    vrrow={j:len(pr)+i for i,j in enumerate(hh+ll)}
    sq={t:[] for t in range(16)}
    for t,w,v in S:sq[t].append((w,v))
    allcp=[c+(3,) for c in permutations(range(3))]
    mn=None;mx=None
    for r in fr:
        es,hs=decode(r,4);d=dict(zip(edges(4),es))
        def color(i,j):return d[tuple(sorted((i,j)))]
        def root(p,c,kind):
            ee=[(color(p[i],p[j])-c)%3 for i,j in edges(3)];hf=[3 if hs[i]==3 else (hs[i]-c)%3 for i in p];idx=(pm if kind==1 else vm)[code(ee,hf)];assert idx>=0;return idx
        val=0
        for z in range(4):
            U=[i for i in range(4) if i!=z]
            for i,j in combinations(U,2):
                k=next(k for k in U if k not in (i,j))
                for c in range(3):
                    if c==color(i,j) or c==hs[i] or c==hs[j]:continue
                    idx=root([i,j,k],c,1);val+=W.get(idx,0)*(P-Q*int(color(i,z)==c==color(j,z)))
            for i in U:
                for c in range(3):
                    idx=vrrow[root([i]+[j for j in U if j!=i],c,2)]
                    I=int(color(i,z)==c);val+=W.get(idx,0)*(Q+P-2*Q*I if hs[i]==c else P-Q*I)
        for i,j in permutations(range(4),2):
            k,l=[v for v in range(4) if v not in (i,j)]
            for cp in allcp:
                if cp[color(i,j)]!=0:continue
                ty=4*cp[hs[i]]+cp[hs[j]]
                fk=12*cp[color(i,k)]+4*cp[color(j,k)]+cp[hs[k]]
                fl=12*cp[color(i,l)]+4*cp[color(j,l)]+cp[hs[l]]
                val-=sum(2*w*v[fk]*v[fl] for w,v in sq[ty])
        assert val>0,(r,val)
        mn=val if mn is None else min(mn,val);mx=val if mx is None else max(mx,val)
    C=sum(w*max(abs(x) for x in v)**2 for t,w,v in S)
    N=4+48*C//mn
    print('STANDARD',P,Q,'orbits',len(fr),'labeled',len(fm),'weights',len(W),'squares',len(S),'margin',mn,'max',mx,'C',C,'n>=',N)
    return P,Q,N,mn,C

def verify_exceptional(path,P,Q):
    rows=Path(path).read_text().splitlines();assert tuple(map(int,rows[0].split()))==(1,8)
    W={};g=None
    for line in rows[1:]:
        tag,*ls=line.split();vs=list(map(int,ls))
        if tag=='g':
            assert g is None;g,=vs;assert g>0
        else:
            assert tag=='w';kind,key,w=vs;assert kind in (0,1) and 0<=key<5184 and w>0 and (kind,key) not in W;W[kind,key]=w
    assert W and g
    fm,fr=orbit_maps(4,exceptional=True);assert len(fr)==4678 and len(fm)==186624
    CP=[(0,1,2,3),(0,2,1,3)]
    cache={}
    def root(es,hs,c,kind):
        k=(code(es,hs),c,kind)
        if k not in cache:
            ps=[(0,1,2),(1,0,2)] if kind==0 else [(0,1,2),(0,2,1)]
            cache[k]=min(1728*cp[c]+transform(es,hs,p,cp) for cp in CP for p in ps)
        return cache[k]
    mn=None;mx=None
    for r in fr:
        es,hs=decode(r,4);d=dict(zip(edges(4),es))
        def color(i,j):return d[tuple(sorted((i,j)))]
        def ann(p,c,kind):return root([color(p[i],p[j]) for i,j in edges(3)],[hs[i] for i in p],c,kind)
        val=g*(4*(Q-P)-Q*hs.count(0))
        for z in range(4):
            U=[i for i in range(4) if i!=z]
            for i,j in combinations(U,2):
                k=next(k for k in U if k not in (i,j))
                for c in range(3):
                    if c==color(i,j) or c==hs[i] or c==hs[j]:continue
                    val+=W.get((0,ann([i,j,k],c,0)),0)*(P-Q*int(color(i,z)==c==color(j,z)))
            for i in U:
                for c in range(3):
                    if c==0 and hs[i]!=0:continue
                    I=int(color(i,z)==c)
                    val+=W.get((1,ann([i]+[j for j in U if j!=i],c,1)),0)*(Q+P-2*Q*I if hs[i]==c else P-Q*I)
        assert val>0,(r,val)
        mn=val if mn is None else min(mn,val);mx=val if mx is None else max(mx,val)
    N=1+4*g*(3*Q-4*P)//mn
    print('EXCEPTIONAL',P,Q,'orbits',len(fr),'labeled',len(fm),'weights',len(W),'global',g,'margin',mn,'max',mx,'n>=',N)
    return N,mn,g

if __name__=='__main__':
    assert len(sys.argv)==3
    P,Q,N,M,C=verify_standard(sys.argv[1]);N2,M2,g=verify_exceptional(sys.argv[2],P,Q)
    print('CERTIFIED: all n=2a+m+1 >=',max(N,N2),'with m=ceil(2Pa/(Q-P))+2 and 1<=m<=a; asymptotic upper',2*Q,'/',Q-P)

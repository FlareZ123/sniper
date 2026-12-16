#!/usr/bin/env python3
"""Exact residue-two certificate. Python3 and a C++17 compiler only."""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from itertools import combinations
from collections import Counter
from functools import lru_cache
from math import prod
P=17
base=Path(__file__).resolve().parent


def make_catalog(raw, out):
    pows=[[pow(x,j,P) for j in range(17)] for x in range(P)]
    roots={h:[x for x in range(P) if x*x%P==h] for h in range(P)}
    roots[0]=[0,0]
    signed=set(); ns=[]; counts=Counter()
    for line in raw.read_text().splitlines():
        kind,d,c,*a=line.split();a=list(map(int,a));d=int(d);c=int(c)
        counts[kind,d,c]+=1
        if kind=='nonsquare':ns.append(tuple(a));continue
        if kind=='ordinary':
            assert a==[1]*17 or any(a==[(b*(1+e*pow((x-t)%17,8,17)))%17 for x in range(17)] for t in range(17) for e in (1,16) for b in (1,9))
        for u in range(1,17):
            for v in range(17):signed.add(tuple(a[(u*x+v)%17] for x in range(17)))
    assert len(signed)==5509 and len(ns)==167
    assert counts['ordinary',0,0]==1 and counts['ordinary',8,8]==34 and counts['ordinary',8,36]==34
    assert all(d==9 for k,d,c in counts if k in ('minus1','minus11'))
    assert all(d in (8,9) and (d!=8 or c==21) for k,d,c in counts if k=='minus2')
    rows=[]
    for a in signed:
        C=[(-sum(a[x]*pows[x][16-d] for x in range(P)))%P for d in range(1,10)]
        d=max((d for d,c in enumerate(C,1) if c),default=0)
        cost=sum(x*(x-1)//2 for x in a);neg=sum(-x for x in a if x<0)
        rows.append((17,d,cost,neg,*C,*a))
    all_s=list(signed)+[tuple(17*(x==y) for x in range(P)) for y in range(P)]
    for h in range(P):
        profiles=[]
        if roots[h]:
            for s in all_s:
                a=list(s)
                for x in roots[h]:a[x]+=1
                if min(a)>=0 and max(a)<=19:profiles.append(tuple(a))
        else:
            u=next(u for u in range(1,P) if 3*u*u%P==h);inv=pow(u,-1,P)
            profiles=[tuple(a[x*inv%P] for x in range(P)) for a in ns]
        hist=Counter()
        for a in set(profiles):
            assert sum(a)==19
            mom=[sum(a[x]*pows[x][j] for x in range(P))%P for j in range(17)]
            virt=[0 if j%2 else 2*pow(h,j//2,P)%P for j in range(17)]
            c=[(virt[16-d]-mom[16-d])%P for d in range(1,17)]
            d=max((d for d,x in enumerate(c,1) if x),default=0)
            assert d<=9
            cost=sum(x*(x-1)//2 for x in a)
            lb=sum(max(x-16,0) for x in a)
            if lb<=6:rows.append((h,d,cost,lb,*c[:9],*a));hist[d]+=1
        if not roots[h]:assert hist=={8:11,9:156}
    assert len(rows)==5509+3198
    out.write_text(''.join(' '.join(map(str,row))+'\n' for row in sorted(rows)))
    print('signed and virtual catalog PASS',len(rows))


def orbits(n):
    seen=set()
    for s in combinations(range(P),n):
        m=sum(1<<x for x in s)
        if m in seen:continue
        yield s
        for a in range(1,P):
            for b in range(P):seen.add(sum(1<<((a*x+b)%P) for x in s))


def weights(z):return tuple(pow(prod((x-y)%P for y in z if y!=x)%P,-1,P) for x in z)


def cases(h):
    for z in orbits(9):
        w=weights(z)
        for miss in combinations(range(9),h):
            clean=[i for i in range(9) if i not in miss];a=w[clean[0]]
            if all(w[i] in (a,(-a)%P) for i in clean):yield z,w,miss,a


@lru_cache(None)
def costs(mass,lead,free):
    out=set()
    for l in range(17) if free else [0]:
        for c in range(17):
            r=[(c+l*x+lead*pow(x,8,17))%17 for x in range(17)]
            sm=sum(r);bc=sum(x*(x-1)//2 for x in r)
            if (mass-sm)%17:continue
            goal=(mass-sm)//17
            dp={(0,0,0,0)} # mass shift (units 17), collision LB, negative magnitude, cost diff
            for x in r:
                add=[]
                if x<=5:add.append((1,x+1,0,136+17*x))
                if x>=15:add.append((-1,0,17-x,153-17*x))
                if add:dp|={(m+u,j+v,n+w,k+z) for m,j,n,k in dp for u,v,w,z in add if j+v<=6 and n+w<=2}
            for m,j,n,k in dp:
                if m==goal:out.add(bc+k)
    return frozenset(out)


def minC(mass,ratio,free,mode):
    n0,nA,nB=(1,17,0) if mode==0 else (8,8,2)
    opts=[]
    for n,lead in [(n0,0),(nA,ratio),(nB,9*ratio%P)]:opts+=[costs(mass,lead,free)]*n
    reach={0};b=mass*(mass-1)//2;cap=b+17*9
    for op in opts:
        reach={x+y for x in reach for y in op if x+y<=cap}
        if not reach:return 99
    return next((C for C in range(10) if b+17*C in reach),99)


def heavy9():
    for h in (1,2):
        cs=list(cases(h));assert len(cs)==(1 if h==1 else 9)
        n=0
        for z,w,miss,a in cs:
            for masses in [(34,)] if h==1 else [(17,34),(34,17)]:
                vals=[sum(minC(mass,w[i]*pow(a,-1,17)%17,h==2,mode) for i,mass in zip(miss,masses)) for mode in (0,1)]
                assert min(vals)>6+2*h+1;n+=1
        print('heavy9 PASS',h,n)


def clean10():
    COST={0:0,1:8,16:8,9:36,8:36}
    count=Counter()
    def possible(patterns):
        p=sorted(set(patterns),key=lambda p:-sum(p))
        if not p:return False
        def dfs(i,r,k):
            if not any(r):return True
            if i==len(p) or k<=0:return False
            a=p[i];m=min([k]+[x//y for x,y in zip(r,a) if y])
            return any(dfs(i+1,tuple(x-j*y for x,y in zip(r,a)),k-j) for j in range(m+1))
        return dfs(0,(136,)*len(p[0]),18)
    for z in orbits(10):
        w=weights(z)
        for h in range(10):
            count['cases']+=1;p=[]
            for a in range(P):
                for b in range(P):
                    if a==b==0:continue
                    v=[w[i]*(a+b*z[i])%P for i in range(10) if i!=h]
                    if all(x in COST for x in v):p.append(tuple(COST[x] for x in v))
            count['patterns']+=len(set(p));count['nonempty']+=bool(p)
            assert not possible(p)
    assert count=={'cases':750,'patterns':61,'nonempty':60}
    print('clean10 PASS',count)


def main():
    with TemporaryDirectory() as tmp:
        t=Path(tmp)
        for src,exe in [('ResidueTwoProfiles20468.cpp','profiles'),('ResidueTwoCoupled20468.cpp','coupled')]:
            run(['g++','-O3','-std=c++17',str(base/src),'-o',str(t/exe)],check=True)
        with (t/'raw.txt').open('w') as f:run([str(t/'profiles')],stdout=f,check=True)
        make_catalog(t/'raw.txt',t/'catalog.txt')
        for mode in ('signed9','9','10'):run([str(t/'coupled'),str(t/'catalog.txt'),mode],check=True)
    clean10();heavy9();print('residue-two certificate PASS')

if __name__=='__main__':main()

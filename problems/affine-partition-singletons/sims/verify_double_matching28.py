"""Exact certificate for the d=2 incidence exception after cap seven.
Run weighted_pencils30.cpp (or the cap-five specialization
WeightedPencils28.cpp) in modes (1,12),(1,11),(1,10),(2,12),(3,12)
and save stdout to unit.out, unit11.out, unit10.out, double.out, full2.out.
Usage: python verify_double_matching28.py OUTPUT_DIR
Only the standard library is needed; no LP solver or floating arithmetic.
"""
from pathlib import Path
from itertools import combinations
from math import comb
import sys

BASE = Path(sys.argv[1]) if len(sys.argv) > 1 else Path('.')
K = 5
PAIR = list(combinations(range(K), 2))
Y = (321595,-80515,-120773,-120773,-20734,158730,17576,73416,90775,41253,-168067,32884,41494,34797,13904,77282,60521,16468,75986,18611,-33727,-383142,-102150,10704647,483092,285820,-5279,-282486,-408163,100000000,-100000000,-100000000,-100000000,-69627981,-100000000,-1458236,-1880441,41991104,-1079109,8379,-11025,-2531002,-33709,-34054,-23148,-5062003,-67418,-3565,0,-7593005,-101127,27962,27562,-10124006,-134836,259421,321928,-12500000,235964)

def profiles(total, slots=18, k=K):
    if total < 0 or slots < 0:
        return
    if k == 1:
        if total <= slots:
            yield (total,)
        return
    for n in range(min(total//k, slots)+1):
        for p in profiles(total-n*k, slots-n, k-1):
            yield p+(n,)

def read(name, k=K):
    out = set()
    for line in (BASE/(name+'.out')).read_text().splitlines():
        if line.startswith('P '):
            p = tuple(map(int, line.split()[1:7]))
            if not any(p[k:]):
                out.add(p[:k])
    return out

unit = [read('unit'), read('unit11'), read('unit10')]
partial = read('double')
residual = read('full2', 4)
full = {(18-sum(p), *p) for p in residual}
full |= {(0, *p) for p in profiles(28, 18, 4) if sum(p)==18}
doubles = full | partial
assert list(map(len, unit)) == [182,43,9]
assert (len(partial),len(residual),len(full),len(doubles)) == (8,13,27,35)

def features(t,p,q):
    return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in PAIR),
            *(int(t==i) for i in range(3)),*(t*x for x in p),
            sum(q),comb(sum(q),2),*q[1:],*(t*x for x in q[1:]),
            *(p[i]*q[j] for i in range(K) for j in range(1,K)))

def columns():
    for t in range(3):
        pp = (list(profiles(12)) if t==0 else
              sorted(unit[0] | {p for p in profiles(29) if sum(p)==18}) if t==1
              else sorted(doubles))
        for p in pp:
            assert sum((i+1)*p[i] for i in range(K)) == 12+17*t and sum(p)<=18
            if t==0 and sum(p)<3:
                continue
            for mark in range(K):
                # mark=0 means no incident marked line; the sole mark has w>=2.
                if mark and not p[mark]:
                    continue
                q = tuple(int(mark!=0 and j==mark) for j in range(K))
                n=sum(q)
                if t==1:
                    p2=tuple(p[i]-q[i]+(q[i+1] if i<K-1 else 0) for i in range(K))
                    assert sum((i+1)*p2[i] for i in range(K))==29-n
                    if sum(p2)!=18 and p2 not in unit[n]:
                        continue
                yield features(t,p,q)

def normal_histograms():
    # Sum i H_i=250 and sum i(6-i) H_i=540.
    E=540
    for h5 in range(51):
        for h4 in range((250-5*h5)//4+1):
            R=250-5*h5-4*h4
            D=5*R-(E-5*h5-8*h4)
            if D<0: continue
            for h3 in range(min(R//3,D//6)+1):
                r=D-6*h3
                if r%2: continue
                h2=r//2; h1=R-3*h3-2*h2
                if h1<0: continue
                h=(h1,h2,h3,h4,h5)
                assert sum((i+1)*x for i,x in enumerate(h))==250
                assert sum((i+1)*(5-i)*x for i,x in enumerate(h))==E
                if sum(h)>=56 and sum(h[1:])>=1:
                    yield h

def rhs(h,bv):
    return (307,*(18*x for x in h),*(comb(x,2) for x in h),
            *(h[i]*h[j] for i,j in PAIR),261,44,2,
            *((i+3)*h[i] for i in range(K)),18,0,*(18*x for x in bv[1:]),
            *((i+3)*bv[i] for i in range(1,K)),
            *(h[i]*bv[j]+(17*bv[j] if i==j else 0) for i in range(K) for j in range(1,K)))

def dot(x):
    assert len(x)==len(Y)==59
    return sum(a*b for a,b in zip(x,Y))

C=list(columns()); H=list(normal_histograms())
lo=min(map(dot,C)); hi=None; N=0; witness=None
for h in H:
    for j in range(1,K):
        if h[j]:
            bv=tuple(int(i==j) for i in range(K))
            val=dot(rhs(h,bv)); N+=1
            if hi is None or val>hi: hi,witness=val,(h,bv)
assert (len(C),len(H),N,lo,hi)==(671,3086,11864,0,-184403)
print('PASS: columns',len(C),'normal histograms',len(H),'marked RHS',N,
      'min column',lo,'max RHS',hi,'max witness',witness)

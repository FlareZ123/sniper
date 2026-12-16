"""Exact extended marked-incidence certificates, mass221 e1 (Agent91).

Replay with the pinned WeightedPencils28.cpp blob 67b2df11989b435900eb14ff73571f48fe24bf69:
  g++ -O3 -std=c++17 WeightedPencils28.cpp -o pencils
  ./pencils 1 12 > unit.out
  ./pencils 1 11 > unit11.out
  ./pencils 1 10 > unit10.out
  ./pencils 2 12 > double.out
  python3 verify_mass221_weighted91.py .
Only integer arithmetic in this verifier; no LP dependency.
"""
from pathlib import Path
from itertools import combinations, product
from math import comb
import sys
BASE = Path(sys.argv[1]) if len(sys.argv)>1 else Path(".")
K = 5
PAIR = list(combinations(range(K), 2))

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

def read(name):
    out=set()
    for line in (BASE/(name+".out")).read_text().splitlines():
        if line.startswith("P "):
            p=tuple(map(int,line.split()[1:7]))
            assert len(p)==6 and p[5]==0
            out.add(p[:5])
    return out

unit=[read("unit"),read("unit11"),read("unit10")]
partial=read("double")
assert list(map(len,unit))==[182,43,9] and len(partial)==8

def features(t,p,q):
    return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in PAIR),
            *(int(t==i) for i in range(3)),*(t*x for x in p),
            sum(q),comb(sum(q),2),*q[1:],*(t*x for x in q[1:]),
            *(p[i]*q[j] for i in range(K) for j in range(1,K)))

def normal_histograms(v,b):
    # b=d-1; allowed marked weights are b-3,...,4.
    E=608-34*v
    for h5 in range(1,51):
        for h4 in range((250-5*h5)//4+1):
            R=250-5*h5-4*h4
            D=5*R-(E-5*h5-8*h4)
            if D<0:
                continue
            for h3 in range(min(R//3,D//6)+1):
                q=D-6*h3
                if q%2:
                    continue
                h2=q//2
                h1=R-3*h3-2*h2
                if h1<0:
                    continue
                h=(h1,h2,h3,h4,h5)
                assert sum((i+1)*x for i,x in enumerate(h))==250
                assert sum((i+1)*(5-i)*x for i,x in enumerate(h))==E
                if sum(h)>=56 and sum(h[b-4:4])>=b:
                    yield h

def rhs(v,h,bv):
    return (307,*(18*x for x in h),*(comb(x,2) for x in h),
            *(h[i]*h[j] for i,j in PAIR),259+v,48-2*v,v,
            *((i+3)*h[i] for i in range(K)),18*sum(bv),comb(sum(bv),2),
            *(18*x for x in bv[1:]),*((i+3)*bv[i] for i in range(1,K)),
            *(h[i]*bv[j]+(17*bv[j] if i==j else 0)
              for i in range(K) for j in range(1,K)),h[4],6*h[4])

def cols(v,b):
    for t in range(3):
        if t==2 and v==0:
            continue
        pp=list(profiles(12)) if t==0 else sorted(unit[0]) if t==1 else sorted(partial)
        for p in pp:
            assert sum((i+1)*p[i] for i in range(K))==12+17*t and sum(p)<=18
            if t==0 and sum(p)<3:
                continue
            if t>0 and sum(p)==18:
                continue
            for mid in product(*(range(min(p[j],b)+1) if j+1>=b-3 else range(1)
                                 for j in range(1,4))):
                q=(0,*mid,0)
                n=sum(q)
                if n>min(b,1 if t==0 else 2 if t==1 else 0):
                    continue
                # For b=7, every mark has mass six, supplied exactly
                # by its six intersections with the other marks.
                if b==7 and t==1 and n==1:
                    continue
                if t==0 and n==0 and p[4]:
                    lo=(*p[:4],p[4]-1)
                    odd=[i+1 for i,a in enumerate(lo) if a%2]
                    if len(odd)!=1 or odd[0]%2==0:
                        continue
                if t==1:
                    p2=tuple(p[i]-q[i]+(q[i+1] if i<K-1 else 0) for i in range(K))
                    assert sum((i+1)*p2[i] for i in range(K))==29-n
                    if p2 not in unit[n]:
                        continue
                z=p[4]*n if t==0 else -p[4] if t==2 else 0
                clean=int(t==0 and n==0 and p==(7,0,0,0,1))
                yield (*features(t,p,q),z,z+clean)
    yield (0,)*59+(-1,0)
    yield (0,)*59+(0,-1)

def rset(v,b):
    for h in normal_histograms(v,b):
        for b3 in range(min(b,h[2])+1) if b==6 else (0,):
            b4=b-b3
            if b4>h[3]:
                continue
            yield rhs(v,h,(0,0,b3,b4,0))

def dot(a,b):
    assert len(a)==len(b)==61
    return sum(x*y for x,y in zip(a,b))

Y06=[552,-5,10,111,200,250,15,28,1,-41,-167,20,21,5,28,27,11,45,-24,-30,-43,-1000,-730,-1000,111,53,49,-76,-250,-261,220,-1000,248,500,-1000,-1000,-1000,-500,-1000,-1000,-19,-28,-1000,-1000,-17,-41,-1000,-1000,28,-13,-1000,-1000,24,-74,-1000,-1000,223,110,-1000,0,-277]
Y07=[1203,-60,96,116,252,500,29,15,56,27,-333,30,46,42,56,32,18,18,40,1,-68,-2000,-1031,-2000,222,222,-157,-400,-500,-1000,-2000,-2000,-2000,598,-2000,-2000,-2000,-533,-2000,-2000,-2000,34,-2000,-2000,-2000,67,-2000,-2000,-2000,143,-2000,-2000,-2000,133,-2000,-2000,-2000,353,-2000,0,-271]
# Scaled, rounded, and constant-corrected version of A28's v=1,b=5 cut;
# the exact checks below are independent of how any vector was found.
Y1=[98,-38,-24,5,51,84,19,36,13,-19,-95,27,16,25,20,10,7,6,10,-12,2,-192,-378,3588,225,240,192,-154,-216,556,-203,-556,-60,-556,-50000,-1043,-226,-521,-50000,-41,-59,-28,-50000,-32,-62,7,-50000,39,-93,-8,-50000,32,-192,21,-50000,286,2,196,-50000,0,-253]
for v,b,nc,nr,lo,hi,y in [
        (0,6,336,27317,0,-818,Y06),
        (0,7,249,3831,0,-611,Y07),
        (1,6,344,21522,0,-1619,Y1),
        (1,7,257,3066,0,-2692,Y1)]:
    C=list(cols(v,b))
    R=list(rset(v,b))
    assert (len(C),len(R))==(nc,nr)
    assert min(dot(y,c) for c in C)==lo==0
    assert max(dot(y,r) for r in R)==hi<0
    print("mass221 weighted e1 PASS",v,b,nc,nr,lo,hi)

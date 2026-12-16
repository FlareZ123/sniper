from fractions import Fraction as F
from itertools import combinations
from math import prod
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
s=spec_from_file_location('token',Path(__file__).with_name('affine-token-agent15.py'));m=module_from_spec(s);s.loader.exec_module(m)

def weights(rec,N,g):
    dz=da=0; w=F(1)
    for b,up,M,l in rec:
        k=M[-1] if M else up
        dz+=sum(up)-sum(k); da+=sum(k)-sum(l)
        w*=prod(x+1 for x in k)
        for x,y in zip(k,l):
            for h in range(y+1,x+1): w*=g(h)/(h+1)
    return dz,da,w/N**dz

def test():
    gs=[lambda h:F(h),lambda h:F(h+1),lambda h:min(F(h+1),F(3*h,2)),lambda h:max(F(h),F(2*(h+1),3)),lambda h:F(2*h)+F(3*(h+1))]
    for g in gs:
        for h in range(1,100):assert g(h)/(h+1)<=g(h+1)/(h+2) and g(h)/h>=g(h+1)/(h+1)
    cases=shift=bad=0;minS=minB=None
    for N in (1,2):
      for r in (1,2,3):
       for J in combinations(range(2,5),r-1):
        I0=(0,)+J; I1=(1,)+J
        for T in combinations(range(1,5),r):
         if T[-1]>3:continue
         seen=set();ordinary=set(m.paths(I1,T,N));cases+=1
         for old in m.paths(I0,T,N):
            new,mark=m.lift(old,T,N)
            assert new in ordinary and (new,mark) not in seen;seen.add((new,mark));shift+=1
            for g in gs:
                z,a,w=weights(old,N,g);Z,A,W=weights(new,N,g)
                ratio=W/w/(g(1)/2);assert (Z,A)==(z,a+1) and ratio>=F(3,2)
                minS=ratio if minS is None else min(minS,ratio)
         for j in range(r-1):
          for old in m.paths(I1,T,N,bad=j):
            new,mark=m.lift(old,T,N,bad=j)
            assert new in ordinary and (new,mark) not in seen;seen.add((new,mark));bad+=1
            for g in gs:
                z,a,w=weights(old,N,g);Z,A,W=weights(new,N,g)
                ratio=W/w;assert (Z,A)==(z,a) and ratio>=F(3,2)
                minB=ratio if minB is None else min(minB,ratio)
    print('PASS',cases,'configurations,',shift,'shifted-source and',bad,'bad-sink ensembles, five sandwich sequences; min ratios',minS,minB)
if __name__=='__main__':test()

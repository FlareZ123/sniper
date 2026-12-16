#!/usr/bin/env python3
"""Uniform partition certificates for six near-saturated suffix repair ranks."""
from pathlib import Path
from runpy import run_path
P = run_path(str(Path(__file__).with_name("rook-square-higher-fixed-ranks-agent26.py")))
tri,target,threshold,partitions,polynomial,exact_threshold,max_p,lower = (
    P[x] for x in ("tri","target","threshold","partitions","polynomial","exact_threshold","max_p","lower")
)
EX = {
    24: {(12,8,4,1)}, 27: {(12,9,5,2)}, 31: {(12,10,6,3,1)},
    42: {(17,13,8,4,1),(15,12,9,5,2)},
    46: {(17,14,9,5,2),(15,12,10,6,3,1)}, 51: {(17,15,10,6,3,1)}
}
def main():
    total_symbolic=total_finite=0
    for r,ex in EX.items():
        k,s,h=target(r)
        N=max(16,tri(k+1)+1,max(threshold(c)[1] for c in range(1,r+2)))
        coeffs=[]; found=set()
        for p in partitions(r+1,k+1):
            if p in ex:
                found.add(p); continue
            A,B,C=polynomial(p)
            A-=k; B+=s; C+=h
            assert (A,B,C)>(0,0,0),(r,p,A,B,C)
            coeffs.append((A,B,C))
        assert found==ex
        while not all(A>=0 and 2*A*N+B>=0 and A*N*N+B*N+C>0
                      for A,B,C in coeffs):
            N+=1
        finite=0
        for n in range(16,N):
            d=k*n*n-s*n-h
            cs=[0]+[exact_threshold(n,c) for c in range(1,r+2)]
            for p in partitions(r+1,max_p(n,d)):
                finite+=1
                assert p in ex or lower(n,cs,p)>d,(r,n,p)
        total_symbolic+=len(coeffs); total_finite+=finite
        print(r,(k,s,h),N,len(coeffs),finite,flush=True)
    assert total_symbolic==24608
    assert total_finite==730067
    print("PASS:",total_symbolic,"strict symbolic partitions;",
          total_finite,"finite-width checks; eight analytic exceptional patterns")
if __name__=="__main__":
    main()

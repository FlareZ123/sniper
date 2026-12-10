"""Reproducible complete quadrilateral exclusions for p=11,17,19.
Use -O3 C++ angle census quad_census_ordered.cpp for the all-rank angle list.
This program independently enumerates every multiplicity of the listed tuples.
"""
from itertools import product,combinations
from functools import lru_cache
from quad_seam_polynomial_certificate import Certificate,check,S,PREC,ceildiv
import sys
CASES={11:((3,4,9,10),(4,5,7,10),(4,6,7,9),(5,6,7,8)),
       17:((4,5,14,15),(4,6,13,15),(4,7,13,14),(4,9,10,15),(4,9,11,14),(4,10,11,13),(7,8,10,13)),
       19:((3,4,17,18),(4,5,15,18),(4,6,15,17),(4,7,13,18),(4,7,14,17),(4,9,11,18),(4,9,14,15),(4,10,11,17),(4,10,13,15),(4,11,13,14),(5,8,14,15),(5,11,12,14))}
ORDERS=((0,1,2,3),(0,1,3,2),(0,2,1,3))
def rows_for(p,a):
    return [(r,q) for q in (1,2) for r in product(range(p),repeat=4)
            if sum(r)>=q+1 and sum(x*y for x,y in zip(r,a))==p*q]
def multisets(p,rows):
    def rec(i,rem,v):
        if i==len(rows):
            if not any(rem):yield v
            return
        r,q=rows[i]
        for k in range(min(rem[j]//x for j,x in enumerate(r) if x)+1):
            yield from rec(i+1,tuple(x-k*y for x,y in zip(rem,r)),v+(k,))
    for v in rec(0,(p,)*4,()):
        T=sum(n for (r,q),n in zip(rows,v) if q==1)
        if 2<=T<=2*p-12 and T%2==0:yield T,v

def certify_case(p,a,mode='both'):
    rows=rows_for(p,a);ms=list(multisets(p,rows));Tmax=max(T for T,v in ms)
    surv=[(T,v) for T,v in ms if sum(n for (r,q),n in zip(rows,v)
            if q==2 and len(set(x%2 for x in r))>1)<=2*T]
    print('CASE',p,a,'Tmax',Tmax,'multisets',len(ms),'distinct survivors',len(surv),flush=True)
    if surv:
        t=[r for r,q in rows if q==1];assert len(t)==1 and sorted(t[0])==[0,0,1,1]
        uv=tuple(i for i in range(4) if t[0][i]);i,j=tuple(i for i in range(4) if not t[0][i])
        demands=[sum(n for (r,q),n in zip(rows,v) if q==2 and (r[i]+r[j])%2) for T,v in surv]
        assert min(demands)>0
        print('OPPOSITE COLOR DEMAND',min(demands),flush=True)
    for cyc in ORDERS:
        aa=tuple(a[i] for i in cyc)
        if mode in ('both','equal'):
            C=Certificate(p,aa);l,u=C.dom;grid=1<<(PREC-128);C.dom=(l//grid*grid,ceildiv(u,grid)*grid)
            for i,j in combinations(range(4),2):
                h=tuple(int(k==i)-int(k==j) for k in range(4));k=next(k for k in range(4) if k not in (i,j));C.certify(h,k,Tmax+2)
            print('EQUAL PASS',p,aa,Tmax,C.counts,flush=True)
        if mode in ('both','seam') and surv:
            u,v=sorted(cyc.index(i) for i in uv)
            if (v-u)%2:check(p,aa,Tmax)
            else:print('OPPOSITE PASS',p,aa,flush=True)
    print('CASE PASS',p,a,mode,flush=True)
if __name__=='__main__':
    p=int(sys.argv[1]);mode=sys.argv[2] if len(sys.argv)>2 else 'both'
    cases=CASES[p] if len(sys.argv)<4 else (CASES[p][int(sys.argv[3])],)
    for a in cases:certify_case(p,a,mode)

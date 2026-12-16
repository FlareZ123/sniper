#!/usr/bin/env python3
"""Exact scalar certificate for the half-quadratic stabilization extension.
No external libraries or floating point. Python 3.8+.
"""
from functools import lru_cache
from math import comb

@lru_cache(None)
def partitions(n, lo=1):
    if n == 0:
        return ((),)
    return tuple((d,) + tail for d in range(lo, n + 1)
                 for tail in partitions(n - d, d))

@lru_cache(None)
def polynomial(p):
    if not p:
        return (1,)
    a, d = polynomial(p[:-1]), p[-1]
    return tuple(sum(a[max(0, j-d):min(len(a), j+1)])
                 for j in range(len(a) + d))

def formula(D,u):
    k=next(k for k in range(2,D+1) if comb(k,2)>=u)
    if 3<=k<D and u==comb(k-1,2)+1:
        return polynomial((1,)*(D-k-1)+(2,k-1))
    return polynomial((1,)*(D-k)+(k,))

def endpoints(D,r):
    m=r+1
    for d in range(2,D+1):
        for k in range(1,d+1):
            if k==d==2:
                continue # squarefree quadratic cannot be nonlinear in every variable
            q=d-1 if k==d else d
            M=m-k
            core=d*(k-1)+1 if k>=3 else k
            assert M>=q-1
            for t in (0,M-q+1,M):
                u=M-t
                # q times continuous piecewise-concave lower bound minus budget.
                gap=q*(core+d*u+2*t+t*u+comb(t,2)-(D+1)*r)+max(0,u*(u-q+1))
                yield d,k,t,gap,q

def repeated(D,r):
    c=[comb(r,j) for j in range(D+1)]
    for h in range(2,D):
        adv=sum(c[j]*max(0,min(comb(D,j),2**h*comb(D-h,j))-1)
                for j in range(D-h+1))
        assert adv<c[D], (D,r,h,adv,c[D])
        yield 2,adv,c[D]
    for p in partitions(D):
        if len(p)==D:
            continue # path has no child overlap
        emax=min(comb(D,2),sum(comb(d,2) for d in p)+p[-1])
        k=next(k for k in range(2,D+1) if comb(k,2)>=emax)
        a=polynomial(p)
        b=polynomial((1,)*(D-k)+(k,))
        adv=sum(c[j]*max(0,min(a[j],2*comb(D-1,j))-b[j]) for j in range(D))
        assert adv<c[D], (D,r,p,emax,adv,c[D])
        yield 1,adv,c[D]

def weighted(c,p):
    return sum(a*b for a,b in zip(c,p))

def main():
    affine_count=repeat_count=partition_count=boundary_parts=0
    for D in range(5,33):
        R=comb(D+1,2)
        gaps=list(endpoints(D,R))
        assert all(g>0 for _,_,_,g,_ in gaps), (D,gaps)
        affine_count+=len(gaps)
        mins=min(g*1000//q for _,_,_,g,q in gaps)
        rows=list(repeated(D,R))
        repeat_count+=sum(h==2 for h,_,_ in rows)
        partition_count+=sum(h==1 for h,_,_ in rows)
        max_adv=max((a*1000+b-1)//b for _,a,b in rows)
        print(f'D={D:2d} minimum affine gap >= {mins}/1000, repeated adverse bound <= {max_adv}/1000 of top term')
        r=R-1
        c=[comb(r,j) for j in range(D+2)]
        star=sum(c)
        old=weighted(c,formula(D,1))
        if D>=11:
            assert star>old, (D,r,star,old)
        else:
            assert star<old, (D,r,star,old)
            boundary=list(endpoints(D,r))
            nonpositive=[(d,k,t,g,q) for d,k,t,g,q in boundary if g<=0]
            assert nonpositive==([(4,3,0,0,4)] if D==5 else []), (D,nonpositive)
            affine_count+=len(boundary)
            for h,a,b in repeated(D,r):
                repeat_count+=h==2
                partition_count+=h==1
            for p in partitions(D):
                E=sum(comb(d,2) for d in p)
                val=weighted(c,polynomial(p))
                for u in range(max(1,E-D),E+1):
                    assert val<=weighted(c,formula(D,u)), (D,r,p,u)
                    boundary_parts+=1
            assert sum(c[:-1])>comb(r+D-1,D-1), (D,r)
    print(f'PASS: {affine_count} affine endpoint cases, {repeat_count} multiple-repeat cases, {partition_count} one-repeat partitions, {boundary_parts} feasible distinct-label boundary comparisons; 28 boundary star checks.')
if __name__=='__main__':
    main()

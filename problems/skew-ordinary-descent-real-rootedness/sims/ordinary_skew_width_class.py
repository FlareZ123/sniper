#!/usr/bin/env python3
"""Exact parameter-discriminant classification of ordinary two-row descents."""
import argparse
import sympy as S
from ordinary_skew_check import formula, real_count_squarefree
s,x,y=S.symbols('s x y')
def variations(seq):
    z=[int(S.sign(a)) for a in seq if a]
    return sum(a!=b for a,b in zip(z,z[1:]))
def polynomial(b,h):
    return sum((S.prod(s-i for i in range(k))/S.factorial(k)*S.binomial(b,k)-S.prod(s+b-h+1-i for i in range(k))/S.factorial(k)*S.binomial(h-1,k))*x**(k-1) for k in range(1,b+1))
def classify(b,h):
    p=S.Poly(polynomial(b,h),x).primitive()[1]
    D=S.Poly(S.discriminant(p,x),s)
    assert not D.is_zero and D.eval(b)!=0
    ds=S.Poly(D.as_expr().subs(s,y+b),y)
    v=variations(ds.all_coeffs())
    if v<=1:
        intervals=[]
        if v:
            assert D.eval(b)*D.LC()<0
            lo,hi=b,b+1
            while D.eval(lo)*D.eval(hi)>0:
                lo,hi=hi,2*hi
            assert D.eval(hi)!=0
            while hi-lo>1:
                m=(lo+hi)//2
                assert D.eval(m)!=0
                if D.eval(lo)*D.eval(m)<0:hi=m
                else:lo=m
            intervals=[(lo,hi)]
    else:
        intervals=[]
        for (lo,hi),mult in D.intervals(eps=S.Rational(1,16),inf=b):
            if lo==hi:
                if lo.is_Integer:intervals.append((int(lo),int(lo)))
                else:intervals.append((int(S.floor(lo)),int(S.ceiling(lo))))
                continue
            while S.floor(lo)!=S.floor(hi):
                k=S.ceiling(lo)
                if D.eval(k)==0:
                    lo=hi=k;break
                lo,hi=D.refine_root(lo,hi,eps=(hi-lo)/2)
            if lo==hi and lo.is_Integer:intervals.append((int(lo),int(lo)))
            else:intervals.append((int(S.floor(lo)),int(S.floor(lo)+1)))
    def pairs(a):
        r,d=real_count_squarefree(formula(a,b,b-h));return (d-r)//2
    checks=[(b,pairs(b))]
    for lo,hi in intervals:
        if lo==hi:
            checks.append((lo,'integer discriminant zero'))
            checks.append((hi+1,pairs(hi+1)))
        else:checks.append((hi,pairs(hi)))
    return {'b':b,'h':h,'degD':D.degree(),'variations':v,'intervals':intervals,'root_pairs':checks}
def main():
    q=argparse.ArgumentParser();q.add_argument('--min',type=int,default=2);q.add_argument('--max',type=int,default=8);a=q.parse_args()
    for b in range(a.min,a.max+1):
        for h in range(1,b+1):print(classify(b,h),flush=True)
if __name__=='__main__':main()

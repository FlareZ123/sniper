#!/usr/bin/env python3
"""Scalar recurrence for exact order equality in threshold distance inertia."""
from fractions import Fraction

def boundary_counts(Q):
    """yield (j,C_j,A,B) where A/B is min return variable at cost C_j."""
    yield 0,0,0,1
    if Q<1:return
    c,a,b=4,1,2
    for j in range(1,Q+1):
        yield j,c,a,b
        if j==Q:break
        d=5 if 3*a<2*b else 6
        if a*a+3*a*b<=2*b*b:
            a,b=a+b,(b-a)<<(d-3)
        else:
            a,b=(2*b+a)<<1,(2*b-a)<<(d-3)
        c+=d

def min_gap_word(j):
    if j<0:raise ValueError('negative gap count')
    if j==0:return []
    a,b=1,2
    gaps=[4]
    for _ in range(1,j):
        d=5 if 3*a<2*b else 6
        if a*a+3*a*b<=2*b*b:
            a,b=a+b,(b-a)<<(d-3)
            gaps.append(d)
        else:
            a,b=(2*b+a)<<1,(2*b-a)<<(d-3)
            gaps[-1]+=1
            gaps.append(d-1)
    return gaps

def witness(h,p):
    """An exact equality signature of length 2h, order 6p-4, or None."""
    if not (h>=1 and 1<=p<=h+1):return None
    q=h+1-p
    if q==0:return [3]*(2*h-1)+[5]
    gaps=min_gap_word(q-1)
    excess=2*h-2*q-sum(gaps)
    if excess<0:return None
    word=[3]*excess
    for k in gaps:
        word += [1,1,2]+[3]*(k-2)+[2]
    word += [1,1]
    assert len(word)==2*h and sum(word)==6*p-4
    return word

def rotation_bounds(Q):
    lo,hi=Fraction(0),Fraction(1); cert_lo=cert_hi=None
    for j,c,a,b in boundary_counts(Q+1):
        if j<2:continue
        t=j-1; carry=c-4-5*t
        l,u=Fraction(carry,t),Fraction(carry+1,t)
        if l>lo:lo=l;cert_lo=(j,c)
        if u<hi:hi=u;cert_hi=(j,c)
    return lo,hi,cert_lo,cert_hi

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('--rotation',type=int,default=20000);ap.add_argument('--check',action='store_true');args=ap.parse_args()
    if args.check:
        # Exact gap-prefix DP over sufficient caps: all gaps have k>=4,
        # all gaps 6 are viable forever, so cap 6j includes an optimum.
        for target in range(1,21):
            ds={0:Fraction(0)}
            for i in range(1,target+1):
                nd={}
                cap=6*target-4*(target-i)
                for c,y in ds.items():
                    for k in range(4,cap-c+1):
                        z=(1+y)/(1-y)/2**(k-3)
                        if z<1 and (c+k not in nd or z<nd[c+k]):nd[c+k]=z
                ds=nd
            _,c,a,b=list(boundary_counts(target))[-1]
            assert min(ds)==c and ds[c]==Fraction(a,b)
            assert all(y==Fraction(a,b)/2**(k-c) for k,y in ds.items())
            gaps=min_gap_word(target);assert sum(gaps)==c
            y=Fraction(0)
            for k in gaps:
                y=(1+y)/(1-y)/2**(k-3);assert y<1
            assert y==Fraction(a,b)
        print('exact gap DP cross-check through 20 passed')
    lo,hi,cert_lo,cert_hi=rotation_bounds(args.rotation)
    print('rho in',lo,hi,'witnesses',cert_lo,cert_hi)
    print('decimal enclosure',float(lo),float(hi))

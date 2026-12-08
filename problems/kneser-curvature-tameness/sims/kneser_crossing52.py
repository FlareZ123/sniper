#!/usr/bin/env python3
"""Independent exact regression for the Kneser Hall-crossing and threshold theorem.

Usage: python3 kneser_crossing52.py [--max-t 42] [--max-p 7]
The proof is analytic; this scans all parameter residues in the stated ranges.
"""
import argparse
from math import comb


def weights(t, s, m):
    return [comb(m, i) * comb(s+t, t-i) for i in range(min(t,m)+1)]


def literal_deficiency(w, a, r, H):
    if r < a:
        return 0
    return max(0, *(sum(w[i:r+1])-sum(w[a:min(r,H-i)+1])
                    for i in range(a,r+1)))


def even_cut(w, r, e):
    if 2*r <= e:
        return 0, None
    lo = e//2+1
    # Locate the first STRICT reflected excess; an initial equality can
    # precede negative excesses. The predicate is monotone by the theorem.
    a,b = lo,r+1
    while a < b:
        i = (a+b)//2
        if w[i] > w[e-i]:
            b = i
        else:
            a = i+1
    if a > r:
        return 0, None
    return max(0, sum(w[a:r+1])-sum(w[:e-a+1])), a


def odd_cut(w, a, r, H):
    L = sum(w[i] for i in range(a,r+1) if 2*i<H)
    R = sum(w[i] for i in range(a,r+1) if 2*i>H)
    return max(0,R-L)


def binomial_signed(t,e,num,den):
    return sum((1 if 2*i>t+e else -1)*comb(t,i)*num**i*den**(t-i)
               for i in range(e+1,t) if 2*i!=t+e)


def run(T,P):
    even = odd1 = odd2 = narrow = e0 = mixed = bracket = 0
    for t in range(1,T+1):
        for p in range(1,P+1):
            for e in range(t):
                s = p*t-e
                seen_bad = False
                for B in range(1,t+1):
                    m=(p-1)*t+B
                    w=weights(t,s,m)
                    r=min(e,B-1,m,t)
                    d, c = even_cut(w,r,e)
                    assert d == literal_deficiency(w,0,r,e), (t,p,e,B,d,c)
                    signs=[w[i]>w[e-i] for i in range(e//2+1,r+1)]
                    assert signs == sorted(signs), (t,p,e,B,signs)
                    if seen_bad:
                        assert d>0, (t,p,e,B)
                    seen_bad |= d>0
                    if e==0 or B<=e//2+1:
                        assert d==0
                    if e>0 and B>=e+1:
                        assert d>0
                    if p==1:
                        assert (d>0)==(e>0 and B>e)
                    if d and c is not None and c>e//2+1:
                        mixed+=1
                    even+=1
        # All delta=1 pairs, including p=0 and q=1.
        for p in range(P+1):
            for e in range(t) if p else (0,):
                s=p*t-e
                for B in range(1,t+1):
                    m=p*t+B
                    w=weights(t,s,m)
                    a,r=e+1,min(t-1,m,B-1)
                    d=odd_cut(w,a,r,t+e)
                    assert d == literal_deficiency(w,a,r,t+e)==0,(t,p,e,B)
                    odd1+=1
                # Several successive delta>=2 layers and far beyond.
                ms=sorted(set(range((p+1)*t+1,(p+3)*t+1))|
                          {max((p+1)*t+1, j*(s+t)) for j in (2,3,5,10,20)})
                seen_bad=False
                for m in ms:
                    w=weights(t,s,m)
                    a,r=e+1,t-1
                    d=odd_cut(w,a,r,t+e)
                    assert d==literal_deficiency(w,a,r,t+e),(t,p,e,m)
                    if seen_bad: assert d>0,(t,p,e,m)
                    seen_bad |= d>0
                    if e==0:
                        assert (d>0)==(t>=3)
                        e0+=1
                    if t-e<=2: assert d==0
                    elif t<=24:
                        # Compare exact signed-binomial evaluations at the
                        # two extreme adjacent odds; no floating roots.
                        up=binomial_signed(t,e,m-e-1,s+e+2)
                        dn=binomial_signed(t,e,m-t+2,s+t-1)
                        if up<=0: assert d==0
                        if dn>0: assert d>0
                        bracket+=1
                    if t-e==3:
                        assert (d>0)==(2*(m-t+2)>(t-1)*(s+t-1))
                        narrow+=1
                    if t-e==4:
                        assert (d>0)==(6*(m-t+3)*(m-t+2)>(t-2)*(t-1)*(s+t-2)*(s+t-1))
                        narrow+=1
                    odd2+=1
    # Strictly interior maximizing cut: central deficiency is negative here.
    t,p,e,B=19,2,18,16
    w=weights(t,p*t-e,(p-1)*t+B);r=B-1
    d,c=even_cut(w,r,e)
    assert (d,c)==(7075758580800,14)
    assert sum(w[e//2+1:r+1])-sum(w[:e-e//2])<0
    print(f'PASS even={even} odd_delta1={odd1} odd_delta_ge2={odd2} '
          f'narrow={narrow} e0={e0} positive_noncentral={mixed} bracket={bracket}; '
          f'interior_cut={c},deficiency={d}')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-t',type=int,default=42)
    parser.add_argument('--max-p',type=int,default=7)
    args=parser.parse_args()
    run(args.max_t,args.max_p)

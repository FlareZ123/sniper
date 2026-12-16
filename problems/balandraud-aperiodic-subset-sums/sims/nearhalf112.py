#!/usr/bin/env python3
"""Independent exact checks for #4913, and partial-fiber p^2 base certificate.
Only integer and Fraction arithmetic; no group enumeration or imported author code.
"""
from fractions import Fraction as R
from math import isqrt
from collections import Counter


def T(n):
    return n*(n+1)//2


def F(m):
    return 1+T(m//2)+T((m+1)//2)


def w(n):
    return n*n//4


def layers(c, n):
    k,r=divmod(c,n)
    return 1+n*(F(k)-1)+r*((k+2)//2)


def primary():
    counts=Counter()
    min_triangle=None
    for p,D in [(11,3),(13,3),(17,3),(19,3),(11,4)]:
        M=p**D; k=isqrt(M)
        for m in range(1,2*k+2):
            if 2*F(m)<=M+1 or m*m>=4*M:
                continue
            counts['m']+=1
            for j in range(1,D):
                N=p**j; q=M//N
                a=max(a for a in range(m+1) if F(a)<N and q*F(a)<F(m))
                assert a==isqrt(4*min(N-1,(F(m)-1)//q)-1)-1
                for s in range(m//2-1,k):
                    counts['projection']+=1
                    c=max(0,s-a); e=min(c,p-2)
                    if max(c+1,layers(c,N//p+p-2),layers(c-e,N//p)+e)>=q:
                        continue
                    counts['nonexcluded']+=1
                    assert j==1 and D==3
                    for t in range(a+1):
                        counts['triangle']+=1
                        B=max(F(t),(p+1)//2)
                        if B>=p or B>2**t or w(t)>p-2:
                            continue
                        counts['feasible']+=1
                        e=min(s-t,p-2-w(t))
                        gap=B*(F(s-t-e)+e)-T(s)-1
                        assert gap>=0,(p,D,m,j,s,t,gap)
                        min_triangle=gap if min_triangle is None else min(min_triangle,gap)
                if m in [2*k-1,2*k]:
                    counts['endpoint']+=1
                    c=max(0,k-1-a); e=min(c,p-2)
                    assert max(c+1,layers(c,N//p+p-2),layers(c-e,N//p)+e)>=q
    assert counts=={'m':212,'projection':7023,'nonexcluded':186,'triangle':872,'feasible':296,'endpoint':19},counts
    print('primary',dict(counts),'min_triangle_margin',min_triangle)


def extraction():
    rows=0; margin=None
    for p in (11,13,17,19):
        m=next(m for m in range(1,2*p*p) if 2*F(m)>p**3+1)
        for a in range(p):
            if F(a)>=p: break
            d=p-F(a); h=next(h for h in range(1,p+1) if w(h)>=d)
            cases=[]
            if p<=13: cases.append((p,a+h))
            cases.extend([(3,20),(6,16)] if p==11 and a==0 else [(h-1,a+2*d)])
            for C,l in cases:
                assert C<=p and m>=l
                A=p-C; B=2*p*(m-l)+2*p*C-2*C*(m+1)
                K=p*(m-l)*(m-l+2*C)+4*p*C-C*(m*m+2*m+4)
                assert min(A,B,K)>=0,(p,m,a,C,l,A,B,K)
                margin=K if margin is None else min(margin,K)
                rows+=1
    assert rows==40
    print('extraction',rows,'min_delta',margin)


def tail():
    assert R(11,4)*R(2419,4000)**2>1
    z=R(7,10)-R(12,169)-(R(7,5)+R(2,169))/13
    assert R(13,4)*z*z+z/2>1
    z=R(7,10)-R(12,169)-(R(7,5)+R(2,169))/39
    assert R(13,4)*z*z>1
    z=R(7,10)-R(88,437)-(R(7,5)+R(8,437))/23
    assert R(23,4)*z*z>1
    print('tail rational checks PASS')


def partial_base():
    rows=0; hist=Counter(); minmargin=None; minrow=None; fail=[]
    for p in range(11,144,2):
        r=max(j for j in range(p) if j*(j+1)<=p-1)
        for m in range(2*(p-r)+1,2*p-1):
            for a in range(min(m,p-1)+1):
                b=max((p+1)//2,F(a))
                if b>=p or 2**a<b or p*b>=F(m):
                    continue
                c=m-a; d=p-b
                for n in range(1,min(p,c)+1):
                    if (p-1)*n<c: continue
                    g=max(w(n),c-(p-1)+w(n)-n+1)
                    best=0; bestt=0
                    for t in range(1,min(d,g)+1):
                        if w(n)>=t:
                            cost=isqrt(4*t-1)+1
                        else:
                            cost=n+2*(t-w(n))
                        y=max(0,c-cost)
                        score=(b+t)*min(p,layers(y,n))
                        if score>best: best,bestt=score,t
                    rows+=1
                    gap=best-F(m)
                    if gap<0: fail.append((p,m,a,b,c,n,d,g,best,bestt,gap))
                    if minmargin is None or gap<minmargin: minmargin,minrow=gap,(p,m,a,b,c,n,bestt)
                    hist['full' if bestt==d else 'partial']+=1
    assert not fail,fail[:20]
    print('partial base',rows,'rows; chosen targets',dict(hist),'min_margin',minmargin,'at',minrow)


if __name__=='__main__':
    primary(); extraction(); tail(); partial_base()

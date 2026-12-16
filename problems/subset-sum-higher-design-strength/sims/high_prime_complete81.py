#!/usr/bin/env python3
"""Exact finite diagnostics for the analytic high-prime obstruction.

No finite bound on the theorem is assumed. The cyclic groups are fully
covered within the listed ranges; for noncyclic groups every nonzero
hole-direction and every target are tested in the listed examples.
"""
from itertools import product
from math import gcd, prod


def row_and_inside_checks():
    row = gap = parity = 0
    for e in range(3, 42, 2):
        for d in range(3, 42, 2):
            for L in range(121):
                for delta in range(min(e-2,L)+1):
                    # Extremal possible counts in the long and short rows.
                    assert (L+d-1)//d - (L-delta)//d <= (e+2)//3
                    row += 1
    for e in range(3,501):
        for k in range(e,501):
            assert ((k+e-1)//e)*((e+2)//3) <= k
            gap += 1
    for d in range(3,102,2):
        for k in range(d+1,501):
            for j in range(d):
                l=(k-j)//d+1
                jp=k-j-(l-1)*d
                assert l*abs(j-jp)<k
                if k%2==0:
                    # k(2c-l)=l(j-jp) would force both sides 0,
                    # hence j=jp and l even, which is impossible.
                    assert j!=jp or l%2==1
                parity += 1
    return row,gap,parity


def large_prime_factor(g,k):
    """At most one factor >k since g<=k(k+1)/2; exact trial division."""
    q=2
    while q*q<=g:
        if g%q==0:
            if q>k:return q
            while g%q==0:g//=q
        q+=1
    return g if g>k else None


def group_checks(ds,max_k):
    G=list(product(*(range(d) for d in ds)))
    ids={x:i for i,x in enumerate(G)}
    m=len(G)
    add=[[ids[tuple((a+b)%d for a,b,d in zip(x,y,ds))] for y in G] for x in G]
    mul=[[ids[tuple(i*a%d for a,d in zip(x,ds))] for x in G] for i in range(max(max_k,m)+1)]
    neg=mul[m-1]
    directions=([b for b in range(1,m) if gcd(b,m)==b]
                if len(ds)==1 else list(range(1,m)))
    triples=gcd_surv=inside_surv=endpoint_surv=raw_surv=quotient_checks=0
    for b in directions:
        D=next(i for i in range(1,m+1) if mul[i][b]==0)
        B={mul[i][b] for i in range(D)}
        # Quotient representatives in <t,b>/B with primitive image.
        W={}
        for t in range(m):
            if t not in B:
                e=next(i for i in range(1,m+1) if mul[i][t] in B)
                W[t]=(e,sorted({add[mul[r][t]][u] for r in range(1,e) if gcd(r,e)==1 for u in B}))
        S=[[0]*m for _ in range(m)]  # indexed by target t, complementary point w
        for k in range(1,max_k+1):
            # Adding the diagonal i+j=k to the raw triangle.
            for i in range(1,k+1):
                jb=mul[k-i][b]
                for w,iw in enumerate(mul[i]):
                    S[add[iw][jb]][w]+=1
            if k<3:continue
            for t in range(m):
                triples+=1
                if t in W:
                    e,ws=W[t]
                    if e>k:assert 1<=S[t][t]<=k
                    else:assert max(S[t][w] for w in ws)-min(S[t][w] for w in ws)<=k
                    quotient_checks+=1
                if D>=k:continue
                g=0
                for w in range(m):
                    if w not in (0,b):g=gcd(g,S[t][w])
                assert g>0
                p=large_prime_factor(g,k)
                if p is None or m%p==0:continue
                gcd_surv+=1
                for T in range(1,k):
                    delta=add[t][neg[mul[T][b]]]
                    # Endpoint counts at the two incomplete fibers.
                    a=sum(mul[i][neg[b]]==delta for i in range(1,T+1))
                    c=sum(mul[i][b]==delta for i in range(1,k-T+1))
                    r0=(k-T) if delta==0 else 0
                    r1=T if delta==0 else 0
                    if S[t][0]-r0!=(p-1)*a or S[t][b]-r1!=(p-1)*c:continue
                    inside_surv+=1
                    good=True
                    for w in range(m):
                        if w in (0,b):continue
                        f0=sum(mul[i][w]==delta for i in range(1,k-T+1))
                        wb=add[w][neg[b]]
                        f1=sum(mul[i][wb]==delta for i in range(1,T+1))
                        if f0!=f1 or p*f0!=S[t][w]:
                            good=False;break
                    if not good:continue
                    endpoint_surv+=1
                    # Independently calculate every actual high-coordinate raw count.
                    R=[[0]*p for _ in range(m)]
                    for i in range(1,k+1):
                        inv=pow(i,-1,p)
                        for j in range(k-i+1):
                            v=(T-j)*inv%p
                            jb=mul[j][b]
                            for w,iw in enumerate(mul[i]):
                                if add[iw][jb]==t:R[w][v]+=1
                    uniform=True
                    for w in range(m):
                        vals={R[w][v] for v in range(p) if (v,w) not in ((0,0),(1,b))}
                        if len(vals)!=1:uniform=False;break
                    raw_surv+=uniform
                    assert not uniform,(ds,b,t,k,p,T)
    return triples,quotient_checks,gcd_surv,inside_surv,endpoint_surv,raw_surv


if __name__=='__main__':
    print('arithmetic row, product, inside-gap checks:',row_and_inside_checks())
    groups=[(m,) for m in range(3,52,2)] + [(3,3),(3,9),(5,5),(3,3,3)]
    totals=[0]*6
    for ds in groups:
        r=group_checks(ds,80)
        totals=[a+b for a,b in zip(totals,r)]
    print('groups:',len(groups),'cyclic sizes 3..51 odd; noncyclic:',groups[-4:])
    print('direction-target-k triples, quotient bound checks, gcd survivors, incomplete endpoints, complete endpoints, raw survivors:',tuple(totals))

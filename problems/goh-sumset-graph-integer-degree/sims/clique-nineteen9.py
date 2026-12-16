#!/usr/bin/env python3
"""Exact scalar and normalized finite placement certificate for clique19."""
from itertools import combinations
from math import gcd


def divisors(q):
    return [j for j in range(1, q+1) if q % j == 0]


def ceildiv(x, j):
    return (x+j-1)//j


def profiles():
    for q in range(3, 180):
        if q % 4 == 0 or any(q % p == 0 for p in (3,5,7,11,13,17)):
            continue
        ds = divisors(q)
        assert len(ds) == 2 or (len(ds) == 4 and q % 2 == 0)
        for c in range(1, (q+1)//4+1):
            for b in range(1, (q+3-4*c)//2+1):
                dmin = max(2*c-1, min((2*ceildiv(c,j)-1)*j for j in ds))
                if dmin+2*(b+c-1) > q:
                    continue
                dis = [(2*ceildiv(b,j)-1)*j+(ceildiv(b,k)+ceildiv(c,k)-1)*k
                       for j in ds[:-1] for k in ds[:-1]
                       if gcd(j,k)==1 and 2*j!=q and 2*k!=q]
                if q % 2 == 0:
                    dis.append(q//2+2*b-1)
                base = 2*b+c-1
                lo = max(base, min(b+2*c, min(dis)))
                hi = min(q-2*c+1, max(209*b*c//(12*q),209*b*(c-1)//(12*q-57)))
                if lo <= hi:
                    yield q,b,c,lo,hi,q-(2*b+4*c-3),base


def sumset(X,Y,q):
    return {(x+y)%q for x in X for y in Y}


def diff(X,Y,q):
    return {(x-y)%q for x in X for y in Y}


def check(B,C,q,hi):
    if B&C:
        return None
    S = sumset(B|C,B,q)
    if len(S)>hi or sumset(C,C,q)&S:
        return None
    return len(S)


def canonical(B,C,q):
    return min((tuple(sorted(u*(x-v)%q for x in B)),
                tuple(sorted(u*(x-v)%q for x in C)))
               for v in B for u in range(1,q) if gcd(u,q)==1)


def parity(row):
    q,b,c,lo,hi,slack,base = row
    p=q//2
    def K(x,y):
        return min(p,x+y-1) if x and y else 0
    for b0 in range(b+1):
        b1=b-b0
        for c0 in range(c+1):
            c1=c-c0
            a0,a1=b0+c0,b1+c1
            d=[max(K(c0,c0),K(c1,c1)), K(c0,c1)]
            e=[max(K(c0,b0),K(c1,b1)), max(K(c0,b1),K(c1,b0))]
            s=[max(K(a0,b0),K(a1,b1)), max(K(a0,b1),K(a1,b0))]
            if any(d[i]+2*e[i]>p or s[i]+d[i]>p for i in range(2)):
                continue
            if sum(s)>hi or sum(e)>(q-max(2*c-1,sum(d)))//2:
                continue
            yield b0,c0,d,e,s


def run():
    rows=list(profiles())
    assert len(rows)==60
    cnt=dict(critical=0,ap=0,literal=0,parity=0,parity_critical=0,balanced=0)
    survivors=set()
    for row in rows:
        q,b,c,lo,hi,slack,base=row
        assert min(b,c)>=2 and hi<=q-2
        if q%2:
            if hi==base:
                cnt['critical']+=1
                continue  # Vosper for A+B, boundary contradiction
            if slack==0:
                # Vosper for C-B: same-step APs
                C=set(range(c))
                pairs=((set((x+i)%q for i in range(b)),C) for x in range(q))
                mode='ap'
            else:
                # Literal normalization of a pair of C-points to 0,1
                pairs=((set(B),C) for R in combinations(range(2,q),c-2)
                       for C in [{0,1,*R}]
                       for B in combinations(sorted(set(range(q))-diff(sumset(C,C,q),C,q)),b))
                mode='literal'
            for B,C in pairs:
                cnt[mode]+=1
                ss=check(B,C,q,hi)
                if ss is not None:
                    survivors.add((q,ss,canonical(B,C,q)))
        else:
            p=q//2
            def K(x,y): return min(p,x+y-1) if x and y else 0
            def crt(a,x): return x if x%2==a else x+p
            for b0,c0,d,e,s in parity(row):
                cnt['parity']+=1
                b1,c1=b-b0,c-c0
                if sum(s)==hi and s[0]<=p-2 and any(
                    bi>=2 and ci>=2 and K(bi+ci,bi)==s[0]
                    for bi,ci in ((b0,c0),(b1,c1))):
                    cnt['parity_critical']+=1
                    continue  # Vosper on one even A_i+B_i
                assert slack<=1 and b0==b1 and c0==c1 and min(b0,c0)>=2
                L=b0+c0-1
                assert p>=2*L-1 and L<=p-2
                # Exactly one parity E_i is critical. Its two components
                # are the same interval; all four steps agree up to sign.
                C0=set(range(c0))
                for x in range(p):
                    C1={(x+i)%p for i in range(c1)}
                    C={crt(0,i) for i in C0}|{crt(1,i) for i in C1}
                    for y in range(p):
                        B0={(y+i)%p for i in range(b0)}
                        for z in {(y+x)%p,(y-x)%p}:
                            B1={(z+i)%p for i in range(b1)}
                            B={crt(0,i) for i in B0}|{crt(1,i) for i in B1}
                            cnt['balanced']+=1
                            ss=check(B,C,q,hi)
                            if ss is not None:
                                survivors.add((q,ss,canonical(B,C,q)))
    print('profiles',len(rows),'counts',cnt,'survivors',sorted(survivors))
    assert survivors=={(19,11,((0,1,2),(6,7,8,9)))}
    assert cnt==dict(critical=30,ap=756,literal=149379,parity=18,parity_critical=12,balanced=11638),cnt


if __name__=='__main__':
    run()

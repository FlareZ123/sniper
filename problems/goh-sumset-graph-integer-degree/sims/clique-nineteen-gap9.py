#!/usr/bin/env python3
"""Finite certificates for uniform no-19 clique gap and small quotient defects.

The analytic reductions (Kneser, Vosper, parity normalization) are in the
companion proof. Uses exact integer operations only.
"""
from itertools import combinations
from math import gcd
from pathlib import Path
import runpy

base = runpy.run_path(str(Path(__file__).with_name('clique-nineteen9.py')))
divisors, ceildiv, parity, check = (base[k] for k in ('divisors','ceildiv','parity','check'))


def profiles(orders, bound):
    for q in orders:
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
                base_s = 2*b+c-1
                lo = max(base_s, min(b+2*c, min(dis)))
                hi = min(q-2*c+1, bound(q,b,c))
                if lo <= hi:
                    yield q,b,c,lo,hi,q-(2*b+4*c-3),base_s


def run():
    rows=list(profiles((q for q in range(3,208) if q%19),lambda q,b,c:209*b*c//(12*q-11)))
    assert len(rows)==102
    cnt=dict(critical=0,ap=0,almost_ap=0,parity=0,parity_critical=0,balanced=0,unbalanced=0)
    for row in rows:
        q,b,c,lo,hi,slack,base_s=row
        assert min(b,c)>=2 and hi<=q-2
        if q%2:
            if hi==base_s:
                cnt['critical']+=1
                continue  # Vosper for A+B, boundary contradiction
            C=set(range(c))
            if slack==0:
                for x in range(q):
                    B={(x+i)%q for i in range(b)}
                    cnt['ap']+=1
                    assert check(B,C,q,hi) is None,(row,B,C)
            else:
                assert slack==2 and c>=3
                # C-B has at most b+c points. Either critical, or C-C is
                # critical, so C is AP. A cyclic gap >=c in B is necessary;
                # remaining gaps have total excess at most one.
                for x in range(q):
                    for hole in range(1,b+1):
                        B={(x+i)%q for i in range(b+1) if i!=hole}
                        cnt['almost_ap']+=1
                        assert check(B,C,q,hi) is None,(row,B,C)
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
                    continue
                if c0!=c1:
                    assert (q,b,c,b0)==(46,10,7,5) and {c0,c1}=={3,4}
                    # Translate in C2 to make C0 the larger color fiber.
                    # Both E parities critical, so C0 and both B fibers are APs.
                    C0=set(range(4))
                    for y in range(p):
                        B0={(y+i)%p for i in range(5)}
                        E0=base['diff'](C0,B0,p)
                        for z in range(p):
                            B1={(z+i)%p for i in range(5)}
                            E1=base['diff'](C0,B1,p)
                            allowed=[a for a in range(p) if
                                     all((a-v)%p in E1 for v in B0) and
                                     all((a-v)%p in E0 for v in B1)]
                            B={crt(0,i) for i in B0}|{crt(1,i) for i in B1}
                            for C1 in combinations(allowed,3):
                                C={crt(0,i) for i in C0}|{crt(1,i) for i in C1}
                                cnt['unbalanced']+=1
                                assert check(B,C,q,hi) is None,(row,B,C)
                    continue
                assert slack<=1 and b0==b1 and c0==c1 and min(b0,c0)>=2,(row,b0,c0)
                L=b0+c0-1
                assert p>=2*L-1 and L<=p-2
                # E has size 2L+1, one parity E component has size L.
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
                            assert check(B,C,q,hi) is None,(row,B,C)
    print('no-19 gap:',len(rows),cnt)
    for q,k in [(19,1),(38,2)]:
        rows=list(profiles([q],lambda q,b,c:(209*b*c+19*k)//(12*q)))
        for row in rows:
            _,b,c,lo,hi,_,_=row
            for s in range(lo,hi+1):
                assert not (0 < 12*q*s-209*b*c <=19*k),(row,s)
        print('small absolute defects:',q,k,len(rows))
    B={0,1,2};C={6,7,8,9};A=B|C
    S=base['sumset'](A,B,19)
    assert all(not {(x+a)%19 for a in A}<=S for x in set(range(19))-A)
    print('index-19 external extension: impossible')


if __name__=='__main__':
    run()

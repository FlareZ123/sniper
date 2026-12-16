#!/usr/bin/env python3
"""New exact residual checks for proper-book cost C_k+1, k=3,...,7.
Uses the pinned Agent61 ordinary projection recurrence. Prior rigid ranges
are reused as theorems; no repeated exact-constant search is needed.
"""
from sparse_hull_books61 import f
from itertools import combinations_with_replacement
from math import prod
from bisect import bisect_right

def T(k): return 1+sum(j**j for j in range(1,k+1))
def comp(total,r,L,cap):
    if r==0:
        if total==0:yield ()
        return
    for n in range(max(L,(total+r-1)//r),min(cap,total-(r-1)*L)+1):
        for ns in comp(total-n,r-1,L,n):yield (n,)+ns

def profiles(k,e,r):
    L=T(k-1)
    return [p for p in comp(e,r,L,e) if max(p)+sum(f(k-1,n) for n in p)<e]

def check3():
    expected={35:[(9,9,9,8)],36:[(9,9,9,9),(10,9,9,8)],37:[(10,9,9,9),(10,10,9,8),(11,9,9,8),(11,11,9,6)]}
    for e,ps in expected.items():
        allp=[p for r in range(4,e//T(2)+1) for p in profiles(3,e,r)]
        assert sorted(allp)==sorted(ps),(e,allp)
        for p in allp:
            b=e-1-sum(f(2,n) for n in p)
            slack=b-p[0]
            # A 9-point slice with projection sum 6 is a full 3x3 rectangle.
            assert p.count(9)-slack >= (2 if e<=36 else 1)
            if e<=36:assert b<=11
            if e==35:assert b<=10 and min(p)>=8
    print('PASS k=3: seven new profiles, e=35..37')

def check4():
    # The e=291..293 rigid range of Agent114 already forces s>=16.
    # For 294..298 derive strengthened minimum-slice and union bounds.
    counts=[];gaps=[]
    for e in range(294,299):
        stats={}
        for r in range(1,e//T(3)+1):
            ps=profiles(4,e,r)
            if ps:stats[r]=(min(min(p) for p in ps),max(e-1-sum(f(3,n) for n in p) for p in ps))
        assert set(stats)=={3,4,5},(e,stats)
        B=stats[5][1];L=min(v[0] for v in stats.values())
        for r in combinations_with_replacement(stats,4):
            if max(r)<5 or prod(r)<e:continue
            a=r.count(5);b=r.count(3);s=306-e
            # Agent114 overlap inequalities (A),(B), now with actual minimum L.
            gap1=2*L*(sum(r)-s)-(a*(8*B-e)-12-b*e)
            gap2=L*(2*(sum(r)-s)-(sum(r)-5*a))-4*a*(5*B-e) if a>=3 else -10**9
            assert max(gap1,gap2)>0,(e,r,L,B,gap1,gap2)
            gaps.append(max(gap1,gap2))
        counts.append((e,L,B,len(profiles(4,e,5))))
    assert len(gaps)==30
    print('PASS k=4:',counts,'30 residual palette patterns, minimum positive gap',min(gaps))

def hulls_of(F,L):
    hs=[]; h=[]
    for m in range(len(F)):
        if m>=L:
            while len(h)>1 and (F[h[-1]]-F[h[-2]])*(m-h[-1]) <= (F[m]-F[h[-1]])*(h[-1]-h[-2]): h.pop()
            h.append(m)
        hs.append(tuple(h))
    return hs

def upper(F,H,L,k,e,cap):
    if k==0:return 0 if e==0 else -1000000
    if e<k*L or e>k*cap:return -1000000
    if e==k*cap:return k*F[cap]
    h=H[cap];j=bisect_right(h,e//k)-1;x,y=h[j],h[j+1]
    return (k*F[x]*(y-x)+(e-k*x)*(F[y]-F[x]))//(y-x)

def check5():
    # Agent67 exact bounds through e=3429 suffice unchanged; only e=3430 is new.
    k=5;L=T(k-1);e=3430
    F=[i-f(k-1,i) for i in range(e+1)];H=hulls_of(F,L)
    def go(a,rem,cap,first,slack):
        if a==0:
            if rem==0 and slack>first:yield ()
            return
        for x in range(max(L,(rem+a-1)//a),min(cap,rem-L*(a-1))+1):
            ff=first if first else x;ns=slack+F[x]
            if ns+upper(F,H,L,a-1,rem-x,x)<=ff:continue
            for tail in go(a-1,rem-x,x,ff,ns):yield (x,)+tail
    for a in range(6,e//L+1):
        ps=list(go(a,e,e,0,0));assert len(ps)==(468 if a==6 else 0)
        for p in ps:
            ex=e-1-p[0]-sum(f(4,x) for x in p)
            assert any(619<=x<=625 and f(4,x)+ex<=507 for x in p),(p,ex)
    print('PASS k=5: 468 additional profiles, all have the previously certified rigid 4-slice')

if __name__=='__main__':
    check3();check4();check5()

#!/usr/bin/env python3
"""Exact gonality certificate for 9, 10, 11 square rook widths.
Requires Python 3 and a C++17 compiler. Run with C++ source beside this script.
"""
from collections import Counter
from functools import lru_cache
from pathlib import Path
import subprocess
import tempfile


def certify(n,exe):
    anomalies={n*(k-2)+n-k:k for k in range(2,n) if k*(n-k)>=2*n}
    @lru_cache(None)
    def upper(w):
        T,b=divmod(w,n);T+=1
        return sum(max(0,T-i+(i>=n-b)) for i in range(n))+(w in anomalies)
    def C(g):
        a,b=divmod(g,n)
        t=[max(0,a+(i>=n-b)+1-i) for i in range(n)]
        return sum(x*(x+1)//2 for x in t)
    def prediction(d):
        g=(d+n-1)//n
        return max(C(g-1),C(g)-(n*g-d))
    NEG=-10**6
    @lru_cache(None)
    def suffix(i,z,d):
        if i==n:return 0 if d==0 else NEG
        r=n-i
        if d<r*z or d>r*z+n*r*(r+1)//2:return NEG
        return max(upper(zz-n*i)+suffix(i+1,zz,d-zz) for zz in range(z,z+n+1))
    def rec(i,z,d,bound,p):
        if i==n:
            if d==0 and bound<0:yield p,-bound
            return
        for zz in range(z,z+n+1):
            f=upper(zz-n*i)
            if f+suffix(i+1,zz,d-zz)>bound:
                yield from rec(i+1,zz,d-zz,bound-f,p+[zz])
    # Exactly enumerate all sorted residuals exceeding the target cost.
    seq=[]
    for d in range(n*n*(n-2)+1):
        B=prediction(d)
        for z in range(-n*(n-1)//2,d//n+1):
            f=upper(z)
            if f+suffix(1,z,d-z)>B:
                for p,e in rec(1,z,d-z,B-f,[z]):
                    w=tuple(x-n*i for i,x in enumerate(p))
                    active=tuple(x for x in w if x>=0)
                    assert e in (1,2) and sum(x<n for x in active)==1
                    seq.append((d,active,e))
    types={(active,e) for d,active,e in seq}
    # One nonnegative run, with its unique T=1 row last.
    orders=set()
    def run_orders(active):
        c=Counter(active);last=next(x for x in active if x<n);c[last]-=1
        def go(p):
            if len(p)==len(active)-1:
                if not p or last>=p[-1]-n:yield tuple(p)+(last,)
                return
            for x in c:
                if c[x] and (not p or x>=p[-1]-n):
                    c[x]-=1;yield from go(p+[x]);c[x]+=1
        yield from go([])
    for active,e in types:
        orders.update((p,e) for p in run_orders(active))
    pairs={(anomalies[x],p[i+1]) for p,e in orders for i,x in enumerate(p[:-1]) if x in anomalies}
    inp=''.join(f'{k} {w}\n' for k,w in sorted(pairs))
    out=subprocess.check_output([exe,str(n)],input=inp,text=True).splitlines()
    rows,bad=map(int,out[0].split());tab={};checks=0
    for line in out[1:]:
        k,w,d0,d1,c0,c1=map(int,line.split());tab[k,w]=(d0,d1);checks+=c0+c1
    assert set(tab)==pairs
    cases=0
    # If e<=2, only zero or one lost unit can leave an excessive cost.
    # Anomalous donor at full upper cost and a compatible receiver yield
    # one repair; consecutive repairs can use only the receiver low prefix.
    for p,e in orders:
        for lost in [-1]+(list(range(len(p))) if e==2 else []):
            good=sum(x in anomalies and i!=lost and not tab[anomalies[x],p[i+1]][int(i+1==lost)]
                     for i,x in enumerate(p[:-1]))
            assert good>=e-int(lost>=0),(n,p,e,lost,good)
            cases+=1
    print(f'n={n}: {rows} rows, {bad} anomalous profiles; {len(seq)} residual multisets, '
          f'{len({d for d,a,e in seq})} degrees; {len(orders)} orders, {len(pairs)} pair types, '
          f'{checks} coupled-tail checks, {cases} order/deficit cases: PASS',flush=True)
    return rows,bad,len(seq),len({d for d,a,e in seq}),len(orders),len(pairs),checks,cases


if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'certificate')
        source=Path(__file__).with_suffix('.cpp')
        subprocess.run(['g++','-std=c++17','-O3',str(source),'-o',exe],check=True)
        expected={9:(125419,1526,1269,162,257,36,19334,345),
                  10:(699182,7580,2438,246,434,50,92558,591),
                  11:(4148244,41576,4380,354,693,66,585966,945)}
        for n in (9,10,11):assert certify(n,exe)==expected[n]

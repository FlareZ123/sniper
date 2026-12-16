#!/usr/bin/env python3
"""Exact degree-six Bernstein certificate for the ten depth-five macro codes.
Run from anywhere inside the repository: python .../sims/taylor_bernstein120.py.
No external libraries or floating arithmetic. --local reads two newline-delimited
word-list files for use when the repository JSON files are not mounted.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import comb, factorial, prod
from pathlib import Path
import argparse, json, hashlib


def comps(n, k):
    if n < 0: return
    if k == 1:
        yield (n,); return
    for a in range(n+1):
        for v in comps(n-a, k-1): yield (a,) + v


def M(v):
    return factorial(sum(v)) // prod(map(factorial,v)) if min(v,default=0)>=0 else 0


def sub(u,v): return tuple(a-b for a,b in zip(u,v))
def add(u,v): return tuple(a+b for a,b in zip(u,v))


def sp(code):
    C=set(code)
    if len(C)!=len(code) or '' in C: return False
    R={v[len(u):] for u in C for v in C if len(u)<len(v) and v.startswith(u)}
    seen=set()
    while R-seen:
        r=(R-seen).pop(); seen.add(r)
        if r in C:return False
        for w in C:
            if w.startswith(r): R.add(w[len(r):])
            if r.startswith(w): R.add(r[len(w):])
    return '' not in R


def hist(code,k):return Counter(tuple(w.count(str(i)) for i in range(k)) for w in code)


def stock(H,g):return M(g)-sum(n*M(sub(g,w)) for w,n in H.items())


def homogenized_demands(H,k,D):
    """D[e][h] is coeff of a^e[:-1] b^e[-1] X^h in the homogeneous F(a+bX)."""
    out=defaultdict(Counter)
    for w,n in H.items():
        for h in product(*(range(v+1) for v in w)):
            u=sub(w,h)+(sum(h),)
            c=n*prod(comb(v,j) for v,j in zip(w,h))
            for f in comps(D-sum(w),k+1):
                out[add(u,f)][h]+=c*M(f)
    return out


def bridge5_bound(a,E):
    """Exact upper bound (Pr[type a]/Pr[any E])^5 via Holder and AM-GM."""
    e=sum(a[i] for i in E); assert 2<=e<=5
    return Fraction(M(a)**5*prod(x**(4*x) for x in a),e**(4*e)*(5-e)**(4*(5-e)))*Fraction((4*e-5)**(4*e-5)*(20-4*e)**(20-4*e),15**15)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--local',nargs=2,type=Path);args=ap.parse_args()
    if args.local:
        A,B=[[line.split() for line in p.read_text().splitlines() if line.strip()] for p in args.local]
    else:
        root=Path(__file__).resolve().parent/'depth5-agent35'
        A=[v['code'] for v in json.loads((root/'witnesses.json').read_text())]
        B=[v['code'] for v in json.loads((root/'repeated-witnesses.json').read_text())]
    assert list(map(len,A+B))==[78,80,69,78,75,58,48,25,49,49]
    E=[range(5),range(5),range(1,5),range(1,5),range(1,5),[2,3,4],[2,4],[0,1],[0,2,3],[0,1,2]]
    b=[Fraction(1,60),Fraction(1,60),Fraction(1,60),Fraction(1,30),Fraction(1,60),Fraction(1,60),Fraction(1,60)]+[Fraction(1,30)]*3
    c=[Fraction(1,5),Fraction(7,30),Fraction(1,6),Fraction(1,5),Fraction(1,5),Fraction(1,15),Fraction(1,30)]+[Fraction(1,5)]*3
    expected_bad={0:1,1:1,3:2,6:1}
    total=0; bridgecells=0
    for j,C in enumerate(A+B):
        assert sp(C); k=1+max(int(z) for w in C for z in w);H=hist(C,k)
        assert max(map(len,C))==5
        g5={g:stock(H,g) for g in comps(5,k)}; bridgecells+=len(g5)
        N=[g for g,v in g5.items() if v<0]; assert len(N)==1
        a=N[0]; assert Fraction(g5[a],M(a))==-b[j]
        for g,v in g5.items():
            if g==a:continue
            assert v>=0
            if any(g[i] for i in E[j]):assert Fraction(v,M(g))>=c[j]
        assert bridge5_bound(a,E[j])<Fraction(2,3)**5
        assert c[j]>=2*b[j]
        d=homogenized_demands(H,k,6);bad=[];ncell=0
        for r in range(6):
            gs=list(comps(r,k))
            for e in comps(6,k+1):
                row={}
                for g in gs:
                    z=M(e)*M(g)-sum(v*M(sub(g,h)) for h,v in d[e].items() if sum(h)<=r)
                    if r==5:
                        # Remove b^5 Z_C, homogenizing it by multiplying by S=sum a+b.
                        z-=g5[g]*M(sub(e,(0,)*k+(5,)))
                    row[g]=z; ncell+=1
                negative=[g for g,z in row.items() if z<0]
                if negative:
                    assert r==4 and len(negative)==1
                    g=negative[0]; assert sum(g)==4 and max(g)==1
                    assert 12*row[g]>=-M(g)
                    assert all(2*z>=M(v) for v,z in row.items() if v!=g)
                    bad.append((e,g,row[g]))
        assert len(bad)==expected_bad.get(j,0)
        digest=hashlib.sha256(' '.join(C).encode()).hexdigest()
        print(j,len(C),k,'bridge',a,'cells',ncell,'bad rows',bad,'sha256',digest)
        total+=ncell
    assert Fraction(1,2)*(1-Fraction(3,8))-Fraction(1,12)*Fraction(3,8)==Fraction(9,32)
    print('PASS:',total,'Bernstein integer cells;',bridgecells,'degree-five stock cells; 5 compensated r=4 rows')


if __name__=='__main__':main()

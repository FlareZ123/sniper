"""Exact constrained-sector and termwise pole-bound check.
Usage: g++ -O3 -std=c++17 monodromy_types_agent16.cpp -o /tmp/types16
       python monodromy_poles_agent16.py /tmp/types16 6
Uses the prior exact sparse Laurent-log integration operations.
"""
from collections import defaultdict
from fractions import Fraction as Q
from subprocess import check_output
from sys import argv
from monodromy_diagonals_agent16 import integral, bin_theta, simple, clean

def main(executable, kmax):
    bys=[{0:{(0,0,-1,0):Q(1)}}]
    words=types=suffixes=0
    for s in range(1,kmax+1):
        A=defaultdict(lambda:defaultdict(Q))
        for line in check_output([executable,str(s)],text=True).splitlines():
            h,f,n0,*rest=map(int,line.split())
            mult=rest.pop(); params=tuple(zip(rest[::2],rest[1::2])); c=h+s-f
            words+=mult; types+=1
            assert sum(n for e,n in params)+n0==h+s+1
            if c:
                g=0
                assert c+n0>=c//2+3
                for e,n in reversed(params):
                    g+=1+e-n; suffixes+=1
                    assert c+n0-g>=c//2+3,(s,c,h,n0,params)
            sign=(-1)**(h+sum(e for e,n in params))
            for (p,j),v in integral(params).items():
                A[c][-h,h-f,p-n0,j]+=sign*mult*v
        bys.append({c:clean(B) for c,B in A.items()})
    print('PASS',words,'split skeletons,',types,'parameter types,',suffixes,'nonempty constrained suffix checks')
    for k in range(kmax+1):
        total=defaultdict(Q)
        for c in sorted({c for s in range(k+1) for c in bys[s]}):
            R=defaultdict(Q)
            for s in range(k+1):
                for (a,b,p,j),v in bin_theta(bys[s].get(c,{}),k-s).items():
                    R[a+s,b-p,j]+=v
            den,A=simple(clean(R)); assert den==0
            if not A:continue
            for key,v in A.items():total[key]+=v
            mn=min(p for p,j in A)
            leading={j:v for (p,j),v in A.items() if p==mn}
            if c: assert mn+k>=c//2+3
            if k>=3 and c==0:assert mn+k>=4
            if k>=3 and c==1:
                assert mn+k==3 and leading=={0:Q(1,(k-1)*(k-2))}
        T=clean(total)
        if k>=3:
            mn=min(p for p,j in T); assert mn==3-k
            assert {j:v for (p,j),v in T.items() if p==mn}=={0:Q(1,(k-1)*(k-2))}
    print('PASS constrained-sector exact Laurent-log coefficients through k=',kmax)

if __name__=='__main__':main(argv[1],int(argv[2]) if len(argv)>2 else 6)

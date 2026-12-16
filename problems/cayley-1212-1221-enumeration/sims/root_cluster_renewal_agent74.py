#!/usr/bin/env python3
"""Exact rational renewal from connected-cluster histograms."""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from math import factorial, comb
import argparse, importlib.util, re, subprocess

def load(binary,limit):
    D={}
    for d in range(1,limit+1):
        output=subprocess.check_output([binary,str(d)],text=True)
        for line in output.splitlines():
            mat=re.fullmatch(r'd=(\d+) m=(\d+) denom=(\d+) total=(\d+) hist=([\d,]+) endpoints=(\d+) eligible=(\d+) marker=(\d+) rankDP=(\d+)',line)
            assert mat,line
            di,m,den,total=map(int,mat.groups()[:4]);row=list(map(int,mat[5].split(',')))
            assert di==d and den==factorial(m+d) and total==sum(row)
            assert m<=2*d+1 and not any(row[:m-1])
            for e,c in enumerate(row):
                if c:D[m,d,e]=Q(c,den)
    return D

def renewal(D,N,limit):
    # X=z+D; F=X+(1+t)XF. All coefficients are factorial-normalized.
    X={(1,0,0):Q(1),**D};F=defaultdict(Q)
    for m in range(1,N+1):
        for d in range(min(limit,N-m)+1):
            for (p,q,e),v in X.items():
                if p==m and q==d:F[m,d,e]+=v
                if p<m and q<=d:
                    for j in range(2*N+1):
                        w=F.get((m-p,d-q,j),0)
                        if w:
                            F[m,d,e+j]+=v*w;F[m,d,e+j+1]+=v*w
    return F

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--binary',required=True);ap.add_argument('--literal');ap.add_argument('--limit',type=int,default=4);ap.add_argument('--N',type=int,default=12);args=ap.parse_args()
    D=load(args.binary,args.limit);F=renewal(D,args.N,args.limit)
    T=[Q(1),Q(4,3)]
    for d in range(2,args.limit+1):T.append(Q(4,3)*T[-1]+T[-2]/45)
    for d in range(1,args.limit+1):assert sum(v for (m,j,e),v in D.items() if m==2*d+1 and j==d)==T[d]
    for n in range(1,args.N+1):
        for d in range(min(args.limit,n-1)+1):
            m=n-d
            assert F[m,d,0]==Q(2*m,3*d+2*m)*comb(3*d+2*m,d)
            if d==2 and m>=4:
                expect=Q(13520*m*m+23785*m-33881,2880)*2**m
                assert sum(v for (j,h,e),v in F.items() if j==m and h==d)==expect
    if args.literal:
        spec=importlib.util.spec_from_file_location('literal',args.literal);literal=importlib.util.module_from_spec(spec);spec.loader.exec_module(literal)
        for k in range(2,min(6,args.limit+2)+1):
            hist=Counter()
            for w in literal.endpoints(k):
                out=literal.placements(w,k)
                if out is not None:
                    m,e,c=out;hist[m,e]+=c
            expected={(m,e):int(v*factorial(k-1)) for (m,d,e),v in F.items() if m+d==k-1 and v}
            assert dict(hist)==expected,(k,hist,expected)
            print('literal PASS',k,sum(hist.values()))
    for d in range(1,args.limit+1):
        totals=[sum(v for (j,q,e),v in D.items() if j==m and q==d) for m in range(1,2*d+2)]
        print('D',d,','.join(str(v) for v in totals))
    print('PASS: support boundary, rank-two recurrence, exact t=0 and d=2 formulas')
if __name__=='__main__':main()

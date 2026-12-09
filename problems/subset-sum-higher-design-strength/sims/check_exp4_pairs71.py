#!/usr/bin/env python3
"""Exact ordered-coset average pair-incidence contrasts in exponent four."""
from fractions import Fraction
from math import comb
from itertools import combinations, product
from functools import lru_cache
import argparse

def check(r,s):
    n=1<<(2*r+s); M=n//4; N=n//2; K=N-1
    low=sum(1<<(2*i) for i in range(r)); h=1<<r
    add=lambda x,y:(x^y)^(((x&y)&low)<<1)
    neg=lambda x:x^((x&low)<<1)
    H=[sum(2<<(2*i) for i in range(r) if t>>i&1) for t in range(h)]
    coset=lambda x:tuple(sorted(add(x,b) for b in H))
    U=[y for y in range(n) if y not in (0,2)]
    shift={y:[add(x,neg(y)) for x in range(n)] for y in U}
    p=[[0]*n for _ in range(K+1)];p[0][0]=1
    for y in U:
        for k in range(K,0,-1):
            prev,row=p[k-1],p[k]
            for x,z in enumerate(shift[y]): row[x]+=prev[z]
    @lru_cache(None)
    def inc(y):
        rows=[[0]*n]
        for k in range(1,K+1):
            prev,old=p[k-1],rows[-1]
            rows.append([prev[z]-old[z] for z in shift[y]])
        return rows
    def pair(y,w):
        prev=inc(y); rows=[[0]*n]
        for k in range(1,K+1):
            old=rows[-1]
            rows.append([prev[k-1][z]-old[z] for z in shift[w]])
        return rows
    @lru_cache(None)
    def totals(C,D):
        pairs=list(combinations(C,2)) if C==D else list(product(C,D))
        out=[[0]*n for _ in range(K+1)]
        for y,w in pairs:
            vals=pair(y,w)
            for k in range(K+1):
                for x,v in enumerate(vals[k]): out[k][x]+=v
        return out,len(pairs)
    count=0
    for k in range(3,K+1,2):
        for x in range(n):
            positive=(r==1 and x in (0,2)) or (k==K and (x in (0,2) or (x&low)<<1==2))
            if not positive: continue
            if x in H:
                C=coset(1); D=coset(4)
                pred=Fraction(-2*(-1)**((k-3)//2)*comb(N-4,(k-3)//2),h)
                if r>=2:
                    m=M-4; L=m//2; mid=comb(m,L); prev=comb(m,L-1) if L else 0
                    pred+=Fraction(4*(3*mid-prev),h)*(Fraction(h//2-1,h-1)-Fraction(h,4))
            else:
                u=4; C=coset(u); D=coset(add(u,x))
                pred=Fraction(2*(-1)**((k-3)//2)*comb(N-4,(k-3)//2),h)
            assert set(C)<=set(U) and set(D)<=set(U) and C!=D
            S,sc=totals(C,C); T,tc=totals(C,D)
            val=Fraction(S[k][x],sc)-Fraction(T[k][x],tc)
            assert val==pred and val!=0, (r,s,k,x,val,pred)
            count+=1
    return count

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--max-log2-n',type=int,default=6);args=parser.parse_args()
    count=0
    for r in range(1,args.max_log2_n//2+1):
        for s in range(max(0,1 if r==1 else 0),args.max_log2_n-2*r+1):
            c=check(r,s);count+=c
            print(f'r={r}, s={s}, n={1<<(2*r+s)}: PASS {c}',flush=True)
    print(f'PASS {count} exact pair-average contrasts')

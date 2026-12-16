#!/usr/bin/env python3
"""Independent exact diagnostics for equal-arm single swaps; no proof premise."""
from collections import Counter
from math import gcd
from itertools import product
import argparse

def rank_mod(columns, prime=1000000007):
    pivots={}
    for col in columns:
        v=[x%prime for x in col]
        for i in sorted(pivots):
            c=v[i]
            if c:v=[(x-c*y)%prime for x,y in zip(v,pivots[i])]
        j=next((i for i,x in enumerate(v) if x),None)
        if j is not None:
            inv=pow(v[j],-1,prime)
            pivots[j]=[(x*inv)%prime for x in v]
    return len(pivots)

def incidence_rows(m):
    n=2*m+2
    rows=[[0]*(m+2) for _ in range(n+1)]
    rows[1][1]+=1
    for a in range(m):
        for b in range(a,m):
            for i in range(a,b+1):rows[b-a+1][i+2]+=1
    for p,a,b in product(range(2),range(m+1),range(m+1)):
        s=1+p+a+b
        rows[s][0]+=1
        rows[s][1]+=p
        for i in range(a):rows[s][i+2]+=1
    return rows[1:]

def weights_direct(m):
    n=2*m+2;out={}
    for i in range(1,m+1):
        for j in range(i+1,m+1):
            same=[0]*(n+1);opp=[0]*(n+1)
            for l in range(1,i+1):
                for r in range(j,m+1):same[r-l+1]+=1
            for p,a,b in product(range(2),range(m+1),range(m+1)):
                s=1+p+a+b
                same[s]+=a>=j
                opp[s]+=(a>=i and b>=j)
            out[i,j]=out[j,i]=[x-y for x,y in zip(same,opp)]
    return out

def weights_factored(m,i,j):
    if i>j:i,j=j,i
    out=[0]*(2*m+3)
    for a,b,c in product(range(i),range(m+1-j),(0,i,i+1)):
        out[j-i+1+a+b+c]+=1
    return out

def spectrum(z,p,u,v):
    out=Counter();out[1,p]+=1
    def prefixes(w):
        a=[0]
        for x in w:a.append(a[-1]+x)
        for i in range(len(w)):
            for j in range(i+1,len(w)+1):out[j-i,a[j]-a[i]]+=1
        return a
    a=prefixes(u);b=prefixes(v)
    for i,j,h in product(range(len(a)),range(len(b)),range(2)):
        out[1+i+j+h,z+a[i]+b[j]+h*p]+=1
    return out

def witness(m,d):
    M=m+1;g=gcd(M,d);k=M//g
    a=(1,)+(0,)*(g-2);b=a[::-1]
    u=list((a+(0,))*(k-1)+a)
    v=list((b+(0,))*(k-1)+b)
    v[d-1]=1
    u2=u[:];v2=v[:]
    u2[d-1],v2[d-1]=v2[d-1],u2[d-1]
    assert sorted((u,v))!=sorted((u2,v2))
    assert spectrum(0,0,u,v)==spectrum(0,0,u2,v2)

def main(limit):
    cases=bases=collisions=pair_checks=0
    for m in range(2,limit+1):
        M=m+1;rows=incidence_rows(m)
        assert rank_mod(list(zip(*rows)))==m+2
        W=weights_direct(m)
        for i in range(1,m+1):
            for j in range(i+1,m+1):
                assert W[i,j]==weights_factored(m,i,j)
                pair_checks+=1
        for d in range(1,m+1):
            g=gcd(M,d);coords=[i for i in range(1,m+1) if i!=d]
            cols=[W[i,d] for i in coords];dim=(g-1)//2
            assert rank_mod(cols)==len(coords)-dim
            for r in range(1,(g+1)//2):
                v=[int(i%g==r)-int(i%g==g-r) for i in coords]
                assert any(v)
                assert all(sum(a*b for a,b in zip(row,v))==0 for row in zip(*cols))
                bases+=1
            if dim:witness(m,d);collisions+=1
            cases+=1
    print(f'PASS m=2..{limit}; {cases} depth cases; {bases} exact independent kernel basis vectors; '
          f'{pair_checks} directly counted pair weights; {collisions} full-spectrum witnesses')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--limit',type=int,default=30)
    main(ap.parse_args().limit)

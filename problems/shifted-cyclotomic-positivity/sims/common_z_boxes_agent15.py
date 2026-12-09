#!/usr/bin/env python3
"""Exact identity and lower-half checks for the common-Z decomposition.
The optional CSV and default pinned record generator are as in common_n_boxes_agent15.py.
"""
from collections import Counter
from math import gcd,lcm
import csv
from common_n_boxes_agent15 import records,represented


def quotient(M,shift,numerators,denominators):
    p=[0]*(M+1)
    if shift>M:return p
    p[shift]=1
    for w in denominators:
        for t in range(w,M+1):p[t]+=p[t-w]
    for w in numerators:
        assert w>0
        for t in range(M,w-1,-1):p[t]-=p[t-w]
    return p


def check(row):
    C,a,b,c,h,d,mc,mh,md,x,y=row
    g=gcd(a,b);L=C-c;N=C-h;D=C-a;E=C-b;Z=C-d;K=2*L-a-b+c
    k=Z//h;M=5*C//2-a-b-c-h-d
    assert Z%h==Z%c==0 and k>=2 and N==Z-h+d
    assert h>max(a,b,c) and 2*max(a,b,c,h,d)<C
    assert all(gcd(g,w)==1 for w in (c,h,d)) and L==lcm(a,b)
    s=gcd(c,h)
    i=0 if C%s==0 else next(w for w in (a,b) if (C-w)%s==0)
    assert represented(L-i,c,h)
    assert 2*(M-(Z-h+c)-L)<2*(L-2*i) if i else True
    B1=quotient(M,Z-h,[L,K,Z],[a,b,h])
    B2=quotient(M,Z-h+c,[L,L-a,L-b,Z],[a,b,c,h])
    assert min(B1)>=0 and min(B2)>=0
    if md&6:
        i=a if D%d==0 else b;j=a+b-i;T=C-i;U=C-j
        assert T%d==0
        assert represented(U-c,a,b) and represented(U-c+N,a,b) and represented(U-c+i,a,b)
        assert (Z-c)+(Z-2*h)+d>M-U
        A=quotient(M,0,[L,U,Z,(k-1)*h,T],[a,b,c,h,d])
        parts=[A,B1,B2];case='internal'
    elif md&8:
        assert Z%d==0 and represented(L,c,d)
        assert Z-2*h>M-K and represented(K-h,a,b)
        A1=quotient(M,0,[L,K,Z,(k-1)*h],[a,b,d,h])
        A2=quotient(M,c,[L,L-a,L-b,Z,(k-1)*h],[a,b,c,d,h])
        parts=[A1,A2,B1,B2];case='Z'
    else:
        # No such previously uncovered row in the pinned diagnostic.
        assert md&1
        return 'N',0
    assert all(min(p)>=0 for p in parts),row
    orig=quotient(M,0,[L,N,D,E,Z],[a,b,c,h,d])
    assert orig==[sum(v) for v in zip(*parts)],row
    return case,(M+1)*len(parts)


def main():
    cnt=Counter()
    for line in csv.reader(records().splitlines()):
        row=list(map(int,line));C,a,b,c,h,d,mc,mh,md,x,y=row
        if not (md and mc&8 and mh&8):continue
        case,degrees=check(row);cnt[case]+=1;cnt['degrees']+=degrees
    assert cnt['internal']==164 and cnt['Z']==32 and not cnt['N']
    print(dict(sorted(cnt.items())),'PASS')


if __name__=='__main__':main()

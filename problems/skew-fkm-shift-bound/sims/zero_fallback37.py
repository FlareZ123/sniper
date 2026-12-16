#!/usr/bin/env python3
from near5_37 import *
from itertools import groupby
import sys

def run_cap(w):
 l=[len(list(g)) for _,g in groupby(w)]
 return max((sum(l[:j+1])-(l[j-1] if j else 0) for j in range(len(l))),default=0)
def prior(a):
 w=word(a);p=sum(a)
 return min(run_cap(w),run_cap(w[::-1]))<=p

def check_fails(path):
 cc=Counter();bad=[]
 for n,line in enumerate(open(path),1):
    p,*a,z=map(int,line.split());a=tuple(a)
    if prior(a):cc['prior-run']+=1;continue
    j=max(range(5),key=lambda j:a[j]);g=quotient(a,j)
    c=carry(g,p)
    if c is not None:cc['quotient-carry']+=1
    else:
        f=rankpoly(word(a));c=carry(f,p)
        if c is not None:cc['full-carry']+=1
        else:
            ok,A=try_cert(g,p);cc['factor-carry' if ok else 'fail']+=1
            if not ok:bad.append((p,a,z,g));print('FAIL',bad[-1],flush=True)
    if p<=12:
        x=rankpoly(word(a))
        for s in rise(a[j]):x=div1(x,s)
        assert x==g
 print(cc,'bad',len(bad),flush=True);return cc,bad
if __name__=='__main__':
 cc,bad=check_fails(sys.argv[1])
 assert not bad

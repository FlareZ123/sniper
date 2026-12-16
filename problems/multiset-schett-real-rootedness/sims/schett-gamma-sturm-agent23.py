#!/usr/bin/env python3
"""Verify exceptional rows and totals from exact C++ census, standard library only."""
from fractions import Fraction as Q
from pathlib import Path
import sys
import re

def trim(p):
    while p and not p[-1]: p.pop()
    return p

def rem(a,b):
    a=a[:]
    while len(a)>=len(b):
        q=a[-1]/b[-1];i=len(a)-len(b)
        for j,c in enumerate(b): a[i+j]-=q*c
        trim(a)
    return a

def changes(s):
    s=[v for v in s if v];return sum(a*b<0 for a,b in zip(s,s[1:]))

def check(a):
    p=list(map(Q,a));s=[p,[Q(i)*p[i] for i in range(1,len(p))]]
    while len(s[-1])>1:
        q=[-v for v in rem(s[-2],s[-1])]
        assert q, 'repeated root'
        s.append(q)
    minus=changes([q[-1]*(-1)**(len(q)-1) for q in s]);zero=changes([q[0] for q in s])
    assert minus-zero==len(a)-1,(a,minus,zero)

lines=Path(sys.argv[1]).read_text().splitlines();seen=set();fails={};totals=[0,0,0,0]
for l in lines:
    if l.startswith('FAIL'):
        m=re.fullmatch(r'FAIL comp=([0-9,]+) h=(\d+) gamma=([0-9,]+)',l);assert m,l
        comp=tuple(map(int,m[1].strip(',').split(',')));n=sum(comp);h=int(m[2]);a=list(map(int,m[3].strip(',').split(',')))
        assert 1<=h<=(n+1)//2 and len(a)==(h-n%2)//2+1 and all(v>0 for v in a)
        key=(comp,h);assert key not in seen;seen.add(key)
        f=sum(a[i]**2<=4*a[i-1]*a[i+1] for i in range(1,len(a)-1));assert f
        fails[n]=fails.get(n,0)+f;check(a)
    elif l and l[0].isdigit():
        n,c,s,r,f=map(int,l.split());assert c==2**(n-1) and s==c*((n+1)//2)
        assert r==c*sum(max(0,(h-n%2)//2-1) for h in range(1,(n+1)//2+1))
        assert f==fails.get(n,0);totals=[a+b for a,b in zip(totals,[c,s,r,f])]
    elif l.startswith('zero gamma coefficients:'):
        assert l.endswith(': 0')
print('Sturm certificates:',len(seen),'exceptional rows; census totals',totals)

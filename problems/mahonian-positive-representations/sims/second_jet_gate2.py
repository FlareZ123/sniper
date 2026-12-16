#!/usr/bin/env python3
"""Exact joint signed-jet congruence gate for the narrow MAK correction lattice.
Input is the plain text emitted by SignedSecondJet2.cpp.  No numerical solver.
"""
from itertools import combinations
from math import gcd
import sys
D=32

def read(path):
    with open(path) as f:
        h=f.readline().split(); assert h[0]=='residue' and len(h)==2
        r=int(h[1]); rows=[]
        while line:=f.readline():
            v=line.split(); assert v[::2]==['n','count','J0','J1','J2']
            n,N,C0,C1,C2=map(int,v[1::2]); assert n==len(rows)+4
            from math import factorial
            assert N==factorial(n)
            def row(tag):
                s=f.readline().split(); assert len(s)==D+1 and s[0]==tag
                return list(map(int,s[1:]))
            L,B=row('L'),row('B'); Q=[row('Q') for _ in range(D)]
            assert all(Q[i][j]==0 for i in range(D) for j in range(i))
            rows.append((n,C0,C1,C2,L,B,Q))
    return r,rows

def toggle(s,m):
    if m in s:s.remove(m)
    else:s.add(m)

def primitive(poly):
    """Integer polynomial dictionary monomial -> coefficient, retaining x_i^2
    before dividing by content. Then reduce mod 2 with z_i^2=z_i."""
    g=gcd(*poly.values())
    out=set()
    if g:
        for mon,c in poly.items():
            if c//g%2:
                m=0
                for i in mon:m|=1<<i
                toggle(out,m)
    return out,g

def gates(row):
    n,C0,C1,C2,L,B,Q=row
    f={():C1,**{(i,):2*L[i] for i in range(D)}}
    s={():C2,**{(i,):4*B[i] for i in range(D)},**{(i,i):4*Q[i][i] for i in range(D)},**{(i,j):8*Q[i][j] for i,j in combinations(range(D),2)}}
    return primitive(f),primitive(s)

def chars(q,d):
    """Sum (-1)^q(z) over F2^d, using pair elimination (arbitrary d)."""
    q=set(q);factor=1
    assert all(m.bit_count()<=2 and m>>d==0 for m in q)
    while True:
        m=next((m for m in sorted(q) if m.bit_count()==2),None)
        if m is None:
            if any(q-{0}):return 0
            return factor*(-1 if 0 in q else 1)*(1<<d)
        i=m&-m;j=m^i
        a=set();b=set();c=set()
        for t in q-{m}:
            if t&i:a.add(t^i)
            elif t&j:b.add(t^j)
            else:c.add(t)
        # Product of the affine forms a,b, with Boolean x_i^2=x_i.
        for u in a:
            for v in b:toggle(c,u|v)
        q=c;factor*=2;d-=2
        # d counts remaining variables, not the numerical bit labels.

def joint(qs,d=D):
    """Count the common zeros of the quadratic/affine equations."""
    qs=list(qs);total=0;current=set();prev=0
    for k in range(1<<len(qs)):
        gray=k^(k>>1)
        if k:
            changed=(gray^prev).bit_length()-1
            current^=qs[changed]
        total+=chars(current,d);prev=gray
    assert total%(1<<len(qs))==0
    return total>>len(qs)

def evalp(p,x):return sum((m&x)==m for m in p)%2

def check_small():
    # Complete Boolean quadratic truth-table check in four variables.
    mons=[0]+[1<<i for i in range(4)]+[(1<<i)|(1<<j) for i,j in combinations(range(4),2)]
    for mask in range(1<<len(mons)):
        q={m for k,m in enumerate(mons) if mask>>k&1}
        assert chars(q,4)==sum(1-2*evalp(q,x) for x in range(16))
    assert joint([{1,2},{3,0},{4,8}],4)==2

def analyze(path):
    r,rows=read(path);print('residue',hex(r))
    if any(c0 for n,c0,*_ in rows):print('parity fails');return
    fs=[];ss=[]
    for row in rows:
        n=row[0];(f,g),(s,h)=gates(row)
        if f and f not in fs:fs.append(f)
        if n>=6 and s and s not in ss:ss.append(s)
        print('n',n,'first-content',g,'second-content',h,'first terms',len(f),'second terms',len(s),'second mixed',sum(m.bit_count()==2 for m in s))
    print('first only:',joint(fs))
    for i in range(1,len(ss)+1):print('second gates',i,'survivors:',joint(fs+ss[:i]))
    return rows,fs,ss

if __name__=='__main__':
    check_small()
    analyze(sys.argv[1])

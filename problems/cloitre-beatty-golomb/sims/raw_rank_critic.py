#!/usr/bin/env python3
"""Exact rank obstruction for literal gap substitutions of quadratic rotations.
Independent arithmetic reconstruction. No floats or third-party packages.
"""
from fractions import Fraction
from math import isqrt
from functools import cmp_to_key
import sys

def sign(n):return (n>0)-(n<0)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[0],x[1]-y[1]

def check(r):
    assert isqrt(r)**2!=r
    def sgn(x):
        a,b=x
        if a==0 or b==0 or sign(a)==sign(b):return sign(a or b)
        return sign(a)*sign(a*a-r*b*b)
    def cmp(x,y):return sgn(sub(x,y))
    def lt(x,y):return cmp(x,y)<0
    def mn(x,y):return x if lt(x,y) else y
    def mx(x,y):return y if lt(x,y) else x
    def mod(x):
        a,b=x;f=isqrt(b*b*r) if b>=0 else -isqrt(b*b*r)-1
        return a-r*((a+f)//r),b
    lo=(0,0);hi=(r,0);strip=(r,-1)
    bp=sorted([mod((0,j)) for j in range(r)],key=cmp_to_key(cmp))+[hi]
    i=max(j for j in range(r) if cmp(bp[j],strip)<=0)
    C=sub(strip,(i,0))
    for j in range(i+1,r):C=mn(C,sub(bp[j],(j,0)))
    J=[]
    for i in range(r):
        a=bp[i];b=mn(bp[i+1],add(C,(i,0)))
        if lt(a,b):
            if J and J[-1][1]==a:J[-1]=(J[-1][0],b)
            else:J.append((a,b))
    assert J
    # Boundaries: all left endpoints in the zero orbit; right endpoints
    # with nonzero rational residues are singleton orbits.
    def interior(x):return any(lt(a,x) and lt(x,b) for a,b in J)
    def adjacent(e,d):
        j=1
        while not interior(mod(add(e,(0,d*j)))):j+=1
        return j
    splits=[(adjacent(e,-1),adjacent(e,1)) for _,e in J if e[0]%r]
    # Compute full first-return alphabet using disjoint exact interval cuts.
    remaining=J[:];letters=[];k=0
    while remaining:
        k+=1;target=[]
        for a,b in J:
            aa=mod(add(a,(0,-k)));bb=mod(add(b,(0,-k)))
            if lt(aa,bb):target.append((aa,bb))
            else:
                if lt(aa,hi):target.append((aa,hi))
                if lt(lo,bb):target.append((lo,bb))
        target.sort(key=cmp_to_key(lambda x,y:cmp(x[0],y[0])))
        new=[];hit=False
        for a,b in remaining:
            cur=a
            for u,v in target:
                left=mx(cur,u);right=mn(b,v)
                if lt(left,right):
                    hit=True
                    if lt(cur,left):new.append((cur,left))
                    cur=right
            if lt(cur,b):new.append((cur,b))
        if hit:letters.append(k)
        remaining=new
        assert k<100*r
    # All local split words really belong to the gap alphabet.
    assert all(a in letters and b in letters and a+b in letters for a,b in splits),(r,letters,splits)
    # All boundary orbits, including the multiple-breakpoint zero orbit.
    endpoints={}
    for a,b in J:
        for e in (a,b):endpoints.setdefault(e[0]%r,[]).append(e)
    edits=[]
    for group in endpoints.values():
        e=group[0];times=[f[1]-e[1] for f in group]
        l=min(times)-1;u=max(times)+1
        while not interior(mod(add(e,(0,l)))):l-=1
        while not interior(mod(add(e,(0,u)))):u+=1
        germs=[[],[]]
        for j in range(l,u+1):
            v=mod(add(e,(0,j)))
            for k,inside in enumerate((interior(v) or any(v==b or (v==lo and b==hi) for a,b in J),interior(v) or any(v==a for a,b in J))):
                if inside:germs[k].append(j)
        blocks=[tuple(b-a for a,b in zip(w,w[1:])) for w in germs]
        assert all(w and sum(w)==u-l and all(g in letters for g in w) for w in blocks),(r,blocks,letters)
        assert blocks[0]!=blocks[1],(r,group,blocks)
        edits.append(blocks)
    rows=[]
    for a,b in edits:
        row=[Fraction(a.count(x)-b.count(x)) for x in letters]
        for pivot,old in rows:
            coef=row[pivot]
            row=[u-coef*v for u,v in zip(row,old)]
        if any(row):
            i=next(i for i,v in enumerate(row) if v)
            c=row[i];row=[v/c for v in row];rows.append((i,row))
    measure=(sum(b[0]-a[0] for a,b in J),sum(b[1]-a[1] for a,b in J))
    codim=len(letters)-len(rows)
    assert codim>=1
    return letters,splits,measure,codim,len(J)

if __name__=='__main__':
    top=int(sys.argv[1]) if len(sys.argv)>1 else 120
    n=rankobs=duplicate=0;first=[];extra=[]
    for r in range(2,top+1):
        s=isqrt(r)
        if s*s==r:continue
        n+=1;letters,splits,measure,d,k=check(r)
        dup=len(splits)!=len(set(splits));obs=d==1 and measure[1]!=0
        duplicate+=dup;rankobs+=obs
        if obs and len(first)<12:first.append((r,letters,measure,d,splits))
        if obs and not dup:extra.append(r)
        near=(r==s*s+1 or r==(s+1)**2-1 or r==6)
        assert dup!=near,(r,letters,splits)
        if near:assert not obs,(r,letters,splits,measure)
    print('PASS orders',n,'duplicate',duplicate,'rank obstruction',rankobs,'rank only',extra)
    print('first rank witnesses:',first)

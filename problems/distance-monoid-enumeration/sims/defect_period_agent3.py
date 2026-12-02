#!/usr/bin/env python3
"""Exact parametric polyhedron stabilization and period bound for d<=3.
Input rows (a,b_1,...,b_d,c) represent a*ell+sum b_i*t_i+c>=0.
All arithmetic integer/rational. No numerical vertices.
"""
from itertools import combinations
from fractions import Fraction
from math import gcd,lcm,floor,ceil
from functools import lru_cache
import json,sys,time

def det(M):
    n=len(M)
    if n==0:return 1
    if n==1:return M[0][0]
    if n==2:return M[0][0]*M[1][1]-M[0][1]*M[1][0]
    if n==3:
        a,b,c=M
        return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
    return sum((-1)**j*M[0][j]*det([r[:j]+r[j+1:] for r in M[1:]]) for j in range(n))

@lru_cache(None)
def solve(rows):
    A=[r[1:-1] for r in rows];D=det(A)
    if D==0:return None
    u=[];v=[]
    for i in range(len(rows)):
        u.append(det([a[:i]+(-r[0],)+a[i+1:] for a,r in zip(A,rows)]))
        v.append(det([a[:i]+(-r[-1],)+a[i+1:] for a,r in zip(A,rows)]))
    if D<0:D=-D;u=[-x for x in u];v=[-x for x in v]
    return D,tuple(u),tuple(v)

def check_cell(rows,d,min_ell):
    # Append the full real domain explicitly, even if integer-set simplification
    # has removed a bound as redundant on integer points.
    E=lambda a,b,c:(a,)+tuple(b)+(c,)
    Z=[0]*d
    domain=[E(1,Z,-min_ell)]
    for i in range(d):
        u=[int(j==i) for j in range(d)]
        domain.extend([E(0,u,0),E(1,[-x for x in u],0)])
        if i+1<d:
            domain.append(E(0,[int(j==i+1)-int(j==i) for j in range(d)],0))
    rows=tuple(sorted(set(rows)|set(domain)))
    threshold=min_ell;period=1;num_rays=0;num_finite=0;slopes=set()
    for sub in combinations(rows,d):
        s=solve(sub)
        if s is None:continue
        D,u,v=s
        lo=Fraction(min_ell);hi=None
        for row in rows:
            a,b,c=row[0],row[1:-1],row[-1]
            L=a*D+sum(x*y for x,y in zip(b,u))
            M=c*D+sum(x*y for x,y in zip(b,v))
            if L>0:
                if -M*lo.denominator>L*lo.numerator:lo=Fraction(-M,L)
            elif L<0:
                if hi is None or -M*hi.denominator>L*hi.numerator:hi=Fraction(-M,L)
            elif M<0:break
            if hi is not None and hi<lo:break
        else:
            if hi is None:
                threshold=max(threshold,floor(lo)+1)
                period=lcm(period,D//gcd(D,*u));num_rays+=1
                slopes.add(tuple(Fraction(x,D) for x in u))
            else:
                threshold=max(threshold,floor(hi)+1);num_finite+=1
    return threshold,period,num_rays,num_finite,slopes

def analyze(cells,d,min_ell):
    T=min_ell;P=1;nr=nf=0;slopes=set();maxrows=0;denoms=set();tops=[]
    for j,c in enumerate(cells):
        rows=tuple(map(tuple,c));maxrows=max(maxrows,len(rows))
        t,p,r,f,s=check_cell(rows,d,min_ell)
        if t>T:tops=[(j,t,p,rows)];T=t
        elif t==T and len(tops)<2:tops.append((j,t,p,rows))
        P=lcm(P,p);nr+=r;nf+=f;slopes.update(s);denoms.add(p)
    return {'threshold_ell':T,'period':P,'vertices_unbounded':nr,'vertices_bounded':nf,'slopes':[[str(x) for x in s] for s in sorted(slopes)],'cell_periods':sorted(denoms),'maxrows':maxrows,'worst_cells':tops}

if __name__=='__main__':
    data=json.load(open(sys.argv[1]));d=data['d'];m=data['min_ell'];start=time.monotonic()
    out={}
    for name in ['cells','marked_cells']:
        if not data[name]:continue
        r=analyze(data[name],d,m);out[name]=r;print(name,r,'elapsed',round(time.monotonic()-start,3),flush=True)
    json.dump(out,open(sys.argv[1].replace('_cells.json','_period.json'),'w'),separators=(',',':'))

#!/usr/bin/env python3
"""Independent exact local diagnostics for the all-m cactus amplifier.

Checks every literal generator-column (with monomial multipliers) under
both retractions, the seed seam, and finite graded Smith examples.
The manuscript and symbolic Lean identities, not this finite test, prove
universality. Requires SymPy for Smith tests only.
"""
from collections import defaultdict, Counter
from itertools import product
import argparse


def box(caps):
    return list(product(*(range(a) for a in caps)))


def edges(m, pairs):
    for g,h in pairs:
        for u,v in ((0,1),(0,2),(1,2)):
            col=[]
            for i in range(m):
                ex=[0,0,0];ex[u]=i;ex[v]=m-1-i
                col.append((tuple(ex)+(g,h),1))
            yield col


def columns(caps, relations):
    for terms in relations:
        for shift in box(caps):
            col=defaultdict(int)
            for q,c in terms:
                ex=tuple(q[i]+shift[i] for i in range(3))
                if all(ex[i]<caps[i] for i in range(3)):
                    col[ex+q[3:]]+=c
            col={q:c for q,c in col.items() if c}
            if col:yield col


def amp_table(r):
    return {(r-1,1,0,0):r,(r,0,0,0):-r,(r-1,0,1,0):-1,
            (r,1,0,0):-r,(r+1,0,0,0):r,(r,0,1,0):1,
            (r-1,r+1,0,0):-r,(r,r,0,0):r,
            (r-1,r,0,1):r,(r,r-1,0,1):-r}


def amp_data(m,b):
    r=m-2; pairs=list(product(range(2),repeat=2))
    rel=list(edges(m,pairs))
    for h in range(2):
        rel.extend([[((0,r+1,0,0,h),1),((0,r,0,1,h),-r)],
                    [((0,r+1,0,1,h),1)]])
    for g in range(2):
        rel.extend([[((0,0,0,g,1),b)],
                    [((0,0,1,g,1),1),((0,0,2,g,0),1)]])
    return (r+1,m,m),pairs,rel


def amp_check(m,b):
    r=m-2; table=amp_table(r);caps,pairs,rel=amp_data(m,b)
    count=0
    for col in columns(caps,rel):
        d=sum(next(iter(col))); assert all(sum(q)==d for q in col)
        if r<=d<=2*r:
            c=sum(a*table.get(q[1:],0) for q,a in col.items())
            assert c==0 or (d==2*r and c%(r*b)==0),(m,b,col,c)
        count+=1
    assert table[r-1,0,1,0]==-1
    return count


def seed_image(r,q):
    x,y,z,_,_=q
    if y==r-1 and z==0:return (1,x,0)
    if y==r and z==0:return (-1,x+1,0)
    if y==r-1 and 1<=z<=r:return (-1,x+z-1,1)
    if y==r and 1<=z<r:return (1,x+z,1)
    return (0,0,0)


def seed_reduce(r,col):
    v=defaultdict(int)
    for q,a in col.items():
        c,k,g=seed_image(r,q)
        if g==0 and k==r+1:c*=r;k=r;g=1
        if (g==0 and k<=r) or (g==1 and k<=r):v[k,g]+=a*c
    return {q:c for q,c in v.items() if c}


def seed_check(m):
    r=m-2; caps=(m,r+1,r+1); count=0
    for col in columns(caps,list(edges(m,[(0,0)]))):
        assert seed_reduce(r,col)=={},(m,col,seed_reduce(r,col))
        count+=1
    def G(d):
        return {q+(0,0):1 for q in box(caps) if sum(q)==d}
    assert seed_reduce(r,G(r-1))=={(0,0):1}
    assert seed_reduce(r,G(r))=={(0,1):-1}
    # At degree 2r, compare each actual monomial coefficient in the
    # weighted full-line combination with the section seam polynomial.
    for x,y,z in box(caps):
        if x+y+z!=2*r:continue
        assert (r-y)+(r-z)-(x if x<r else 0)==(r+1 if x==r+1 else r if x==r else 0)
    return count


def smith(m,b):
    from sympy import ZZ, Matrix
    from sympy.matrices.normalforms import smith_normal_form
    caps,pairs,rel=amp_data(m,b); rows=defaultdict(list); cols=defaultdict(set)
    for g,h in pairs:
        for q in box(caps):rows[sum(q)+g+h].append(q+(g,h))
    idx={d:{q:i for i,q in enumerate(rr)} for d,rr in rows.items()}
    for col in columns(caps,rel):
        d=sum(next(iter(col)));cols[d].add(tuple(sorted((idx[d][q],c) for q,c in col.items())))
    result={}
    for d,rr in rows.items():
        a=Matrix.zeros(len(rr),len(cols[d]))
        for j,c in enumerate(sorted(cols[d])):
            for i,v in c:a[i,j]=v
        s=smith_normal_form(a,domain=ZZ)
        diag=[abs(int(s[i,i])) for i in range(min(s.shape)) if s[i,i]]
        result[d]=(len(rr)-len(diag),tuple(t for t in diag if t>1))
    return result


def main(max_m,smith_max):
    nc=ns=0
    for m in range(4,max_m+1):
        nc+=seed_check(m)
        for b in (1,2,3,m-2,(m-2)**3,257):nc+=amp_check(m,b)
    for m in range(4,smith_max+1):
        r=m-2
        for b in (1,r,r*r):
            profile=smith(m,b);tor=profile[2*r][1]
            # A cyclic direct summand rb may be distributed across Smith
            # factors at different primes, so test exact primary entries.
            from sympy import factorint
            for p,a in factorint(r*b).items():
                assert any(t%p**a==0 and t%p**(a+1)!=0 for t in tor),(m,b,tor)
            print('m',m,'b',b,'grade',2*r,'free',profile[2*r][0],'Smith',Counter(tor),flush=True)
            ns+=1
    print('PASS',nc,'literal column evaluations;',ns,'graded Smith profiles',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-m',type=int,default=12);p.add_argument('--smith-max',type=int,default=8)
    a=p.parse_args();main(a.max_m,a.smith_max)

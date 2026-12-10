#!/usr/bin/env python3
"""Independent exact census by vertices of the antiblocker (no floating-point LP)."""
from itertools import combinations, permutations, product
from fractions import Fraction
from math import factorial


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def det(a):
    d=len(a)
    return sum((-1)**sum(p[i]>p[j] for i in range(d) for j in range(i+1,d))
               *prod(a[i][p[i]] for i in range(d)) for p in permutations(range(d)))


def prod(xs):
    r=1
    for x in xs:
        r*=x
    return r


def bits(mask,d):
    return tuple((mask>>i)&1 for i in range(d))


def families(d):
    full=range(1<<d)
    required={0,*(1<<i for i in range(d))}
    optional=[m for m in full if m not in required]
    seen=set()
    labelled=0
    for chosen in product((False,True),repeat=len(optional)):
        f=required|{m for m,b in zip(optional,chosen) if b}
        if any((m^(1<<i)) not in f for m in f for i in range(d) if m&(1<<i)):
            continue
        labelled+=1
        key=min(tuple(sorted(sum(((m>>i)&1)<<p[i] for i in range(d)) for m in f))
                for p in permutations(range(d)))
        seen.add(key)
    return labelled, sorted(seen)


def dual_vertices(f,d):
    # a >= 0 and a.v <= 1 for maximal support vectors v.
    maxes=[m for m in f if not any(m!=n and m&n==m for n in f)]
    constraints=[(tuple(-int(i==j) for i in range(d)),0) for j in range(d)]
    constraints += [(bits(m,d),1) for m in maxes]
    vertices=set()
    for subset in combinations(constraints,d):
        a=[row for row,b in subset]; rhs=[b for row,b in subset]
        den=det(a)
        if den==0:
            continue
        nums=[]
        for k in range(d):
            mat=[list(row) for row in a]
            for i in range(d): mat[i][k]=rhs[i]
            nums.append(det(mat))
        if den<0: den=-den; nums=[-x for x in nums]
        if any(dot(row,nums)>b*den for row,b in constraints): continue
        v=tuple(Fraction(x,den) for x in nums)
        assert all(dot(row,v)==b for row,b in subset)
        vertices.add(v)
    assert vertices
    return sorted(vertices)


def count(d,s,verts):
    return sum(all(dot(a,x)<=s for a in verts) for x in product(range(s+1),repeat=d))


def poly(counts):
    # Newton forward interpolation, multiplied by d! to get integer coefficients.
    d=len(counts)-1
    diffs=list(counts)
    out=[0]*(d+1)
    falling=[1]
    for k in range(d+1):
        coeff=diffs[0]*factorial(d)//factorial(k)
        for j,c in enumerate(falling): out[j]+=coeff*c
        nxt=[0]*(len(falling)+1)
        for j,c in enumerate(falling):
            nxt[j]-=k*c; nxt[j+1]+=c
        falling=nxt
        diffs=[b-a for a,b in zip(diffs,diffs[1:])]
    assert all(sum(c*s**i for i,c in enumerate(out))==factorial(d)*y
               for s,y in enumerate(counts))
    return out


def run():
    for d in range(1,5):
        labelled, reps=families(d)
        bad=[]; undecided=[]; allvertices=0
        for f in reps:
            av=dual_vertices(f,d)
            allvertices+=len(av)
            L=[count(d,s,av) for s in range(d+1)]
            p=poly(L)
            D=[(i+1)*(p[i+1] if i<d else 0)+(i-d)*p[i] for i in range(d+1)]
            if any(c>0 for c in D):
                if L[1]*3**d<L[2]*2**d:
                    bad.append((f,L,p,D))
                else:
                    undecided.append((f,L,p,D))
        print(f'd={d} labelled={labelled} orbits={len(reps)} dual_vertices={allvertices} bad={bad} undecided={undecided}')
        assert len(reps)==[0,1,2,5,20][d]
        assert not undecided
        assert len(bad)==int(d==4)
        if d==4: assert bad[0][0]==tuple(range(15))

if __name__=='__main__': run()

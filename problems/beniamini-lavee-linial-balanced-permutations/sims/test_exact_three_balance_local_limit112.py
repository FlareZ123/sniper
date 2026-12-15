#!/usr/bin/env python3
"""Exact finite algebra/combinatorics certificates for A112's mixed LLT.
These tests do not certify its probabilistic estimates."""
from fractions import Fraction as F
from itertools import permutations, combinations
from math import comb
PATS=tuple(permutations(range(3)))
V=((1,-1,0,0,0,0),(0,0,1,-1,0,0),(0,0,0,0,1,-1),
   (0,0,0,1,0,-1),(0,1,0,0,-1,0),(1,0,-1,0,0,0))
A=(3,2,2,1,1,0)
E=(1,-1,-1,1,1,-1)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(s,a): return tuple(s*x for x in a)
def det(m):
    if not m: return 1
    return sum((-1)**j*x*det([row[:j]+row[j+1:] for row in m[1:]])
               for j,x in enumerate(m[0]))
def w(x,k): return add(mul(x,V[k]),mul(1-x,V[k+3]))
def t(x,a,b): return add(add(mul(a,w(x,0)),mul(b-a,w(x,1))),mul(1-b,w(x,2)))
def profile(vals):
    counts=[0]*6
    for inds in combinations(range(len(vals)),3):
        q=[vals[i] for i in inds]
        counts[PATS.index(tuple(sorted(q).index(x) for x in q))]+=1
    return tuple(counts)
def contrast(a,b,before,after):
    c=(0,)*6
    for side,points in enumerate((before,after)):
        for y in points:
            k=0 if y<a else (1 if y<b else 2)
            c=add(c,V[3*side+k])
    return c
for side in range(2):
    for k in range(3):
        y=k
        a,b=[i for i in range(3) if i!=y]
        p=(y,a,b) if side==0 else (a,b,y)
        d=(y,b,a) if side==0 else (b,a,y)
        assert sub(profile(p),profile(d))==V[3*side+k]
assert all(sum(v)==0 and dot(A,v)==1 for v in V)
assert [dot(E,v) for v in V]==[2,-2,2,2,-2,2]
xs=(F(1,4),F(3,4))
coarse=[mul(24,t(xs[0],F(a,6),F(b,6))) for a,b in [(1,3),(1,5),(3,5)]]
coarse += [mul(24,t(xs[1],F(a,6),F(b,6))) for a,b in [(1,3),(1,5)]]
assert det(list(zip(*(c[:5] for c in coarse))))==61440
fine=[mul(4,sub(w(x,k),w(x,k+1))) for x in xs for k in (0,1)]
assert det(list(zip(*(c[:4] for c in fine))))==64
increments=[sub(V[i],V[i+1])[:4] for i in (0,1,3,4)]
assert det(list(zip(*increments)))==1
gcols=[]
for x in xs:
    ws=[w(x,i) for i in range(3)]
    gcols += [mul(12,sub(ws[2],ws[0])),mul(4,sub(sub(ws[0],ws[1]),mul(2,ws[2])))]
assert det(list(zip(*(c[:4] for c in gcols))))==1728
assert all(sum(c)==0 and dot(E,c)==0 for c in gcols)
def integ(p,a,b):
    return sum(c/F(i+1)*(b**(i+1)-a**(i+1)) for i,c in enumerate(p))
for a in [F(i,12) for i in range(13)]:
    direct=(integ([a],a,F(1))-integ([0,1],F(0),a),
            integ([-a,1],a,F(1))-integ([a,-1],F(0),a),
            integ([1,-1],a,F(1))-integ([1-a],F(0),a))
    closed=(a-F(3,2)*a*a,F(1,2)-a,F(1,2)-2*a+F(3,2)*a*a)
    assert direct==closed and closed[0]-closed[1]+closed[2]==0
for n in range(3,101):
    m=n-2
    cols=[(0,0,0,0,m,-m),(1,0,0,0,-3,2),(0,1,0,0,-2,1),
          (0,0,1,0,-2,1),(0,0,0,1,-1,0)]
    assert [dot(A,c) for c in cols]==[m,0,0,0,0]
    assert all(sum(c)==0 for c in cols)
    assert det([[dot(c,d) for d in cols] for c in cols])==6*m*m
    assert (comb(n,3)%6==0 and comb(n,2)%2==0)==(n%36 in {0,1,9,20,28,29})
def basis_matrix(i,j):
    a=[[0]*3 for _ in range(3)]
    a[i][j]=a[2][2]=1
    a[i][2]=a[2][j]=-1
    return a
ms=[basis_matrix(i,j) for i in range(2) for j in range(2)]
images=[tuple(sum(m[i][p[i]] for i in range(3)) for p in PATS) for m in ms]
assert all(sum(z)==0 and dot(E,z)==0 for z in images)
for i,m in enumerate(ms):
    for j,k in enumerate(ms):
        assert dot(images[i],images[j])==3*sum(m[r][s]*k[r][s] for r in range(3) for s in range(3))
alpha=[(F(2,3),-2,1),(-F(1,3),2,-2),(-F(1,3),0,1)]
S=[[sum(a*b/F(i+j+1) for i,a in enumerate(p) for j,b in enumerate(q))
    for q in alpha] for p in alpha]
assert S==[[F(4,45),-F(1,90),-F(7,90)],[-F(1,90),F(1,45),-F(1,90)],[-F(7,90),-F(1,90),F(4,45)]]
for vec,eig in [((1,0,-1),F(1,6)),((1,-2,1),F(1,30)),((1,1,1),F(0))]:
    assert tuple(dot(row,vec) for row in S)==mul(eig,vec)
eig=[F(3,16)*a*b for a in (F(1,6),F(1,30)) for b in (F(1,6),F(1,30))]
assert eig==[F(1,192),F(1,960),F(1,960),F(1,4800)]
assert eig[0]*eig[1]*eig[2]*eig[3]==F(1,921600**2)
count=0
for left in combinations(range(7),3):
    rem=set(range(7))-set(left)
    for singleton in sorted(rem):
        right=tuple(sorted(rem-{singleton}))
        base=tuple(reversed(left))+(singleton,)+tuple(reversed(right))
        base_p=profile(base)
        for l in permutations(left):
            for r in permutations(right):
                expected=base_p
                for block,before,after in [(l,(),(singleton,)+right),(r,left+(singleton,),())]:
                    expected=add(expected,sub(profile(block),profile(tuple(sorted(block,reverse=True)))))
                    for i,j in combinations(range(3),2):
                        if block[i]<block[j]:
                            expected=add(expected,contrast(block[i],block[j],before,after))
                assert profile(l+(singleton,)+r)==expected
                count+=1
assert count==5040
for i in range(3):
    for rank in range(3):
        assert sum(E[PATS.index(p)] for p in PATS if p[i]==rank)==0
print("PASS: contrast table, coarse determinant 61440, derivative determinant 64,")
print("      unimodular endpoint determinant 1, row-kernel rank determinant 1728,")
print("      lattice Gram determinant 6(n-2)^2, exact covariance and isometry,")
print("      5040 exact two-block decompositions, parity degeneracy.")

#!/usr/bin/env python3
"""Complete Gaussian-linear search for 18 or more blocked labels."""
from itertools import combinations_with_replacement
from collections import Counter
from fractions import Fraction
from math import gcd,lcm
Z=(0,0); O=(1,0); R=((1,0),(0,1),(-1,0),(0,-1))
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(v,c):return tuple(mul(x,c) for x in v)
def vsub(u,v):return tuple(sub(x,y) for x,y in zip(u,v))
def valid(A):return len(set(A))==5 and all(any(x!=Z for x in v) for v in A)
def elim(A,e):
    p=next(j for j,x in enumerate(e) if x!=Z)
    t=e[p]; T=tuple(tuple(sub(mul(a[j],t),mul(a[p],e[j])) for j in range(len(e)) if j!=p) for a in A)
    if not valid(T):return None
    g=0
    for a in T:
        for x,y in a:g=gcd(g,gcd(x,y))
    return tuple(tuple((x//g,y//g) for x,y in a) for a in T)
def equations(A,i,j):
    for l in range(5):
        if l==i:continue
        diff=scale(vsub(A[l],A[i]),R[j])
        for k in range(5):yield vsub(A[k],diff)
def satisfied(A,i,j):return any(not any(x!=Z for x in e) for e in equations(A,i,j))
def search(A,reqs,counts,solutions):
    d=len(A[0]);counts['nodes',d]+=1
    todo=[(i,j) for i,j in reqs if not satisfied(A,i,j)]
    if not todo:
        solutions.append(A);return
    if d==1:
        counts['leaf',d]+=1;return
    best=None
    for i,j in todo:
        choices=set()
        for e in equations(A,i,j):
            child=elim(A,e)
            if child is not None:choices.add(child)
        if not choices:counts['pruned',d]+=1;return
        if best is None or len(choices)<len(best):best=choices
        if len(best)==1:break
    for B in sorted(best):search(B,reqs,counts,solutions)
def mirror(m):return (m&5)|((m&2)<<2)|((m&8)>>2)
def skipcases(s):
    for ms in combinations_with_replacement(range(16),5):
        if sum(m.bit_count() for m in ms)!=s:continue
        if ms>tuple(sorted(map(mirror,ms))):continue
        yield ms
def cnorm(A):
    a=tuple(v[0] for v in A); reps=[]
    for B in (a,tuple((x,-y) for x,y in a)):
        for q in B:
            den=q[0]**2+q[1]**2
            reps.append(tuple(sorted(tuple(Fraction(v,den) for v in mul(z,(q[0],-q[1]))) for z in B)))
    return min(reps)
def toint(a):
    d=lcm(*(x.denominator for p in a for x in p))
    return tuple(tuple(int(x*d) for x in p) for p in a)
def main():
    A=tuple(tuple(O if i==j else Z for j in range(5)) for i in range(5))
    allsol=set()
    expected=[(1,0),(3,0),(11,70)]
    for s in (0,1,2):
        total=Counter(); found=0; cases=0
        for ms in skipcases(s):
            reqs=[(i,j) for i in range(5) for j in range(4) if not ms[i]>>j&1]
            counts=Counter();solutions=[];search(A,reqs,counts,solutions)
            total.update(counts);found+=len(solutions);cases+=1
            for B in solutions:
                assert len(B[0])==1
                allsol.add(cnorm(B))
        print('skip',s,'cases',cases,'count',sorted(total.items()),'solutions',found)
        assert (cases,found)==expected[s]
    Bset=set(map(toint,allsol))
    assert Bset=={((-1,-1),(-1,0),(0,-1),(1,-1),(1,0)),((-1,-1),(-1,0),(0,-1),(1,0),(1,1))}
    for b in sorted(Bset):
        S=set(b);cen=tuple(Fraction(sum(z[i] for z in b),5) for i in range(2))
        assert not all((2*cen[0]-x,2*cen[1]-y) in S for x,y in S)
        choices=set();labels=0
        for p in b:
            for r in R:
                c=frozenset(mul(sub(q,p),r) for q in b)
                if not(c&S):choices.add(c);labels+=1
        assert labels==len(choices)==2
        print(b,'central False, admissible placements',len(choices))
    print('PASS')
if __name__=='__main__':main()

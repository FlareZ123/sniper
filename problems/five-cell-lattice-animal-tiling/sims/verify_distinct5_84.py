#!/usr/bin/env python3
"""Exact residue normalization and positive quotient certificate checker.
Run without args to generate 7200 cases; with certificate filename to check.
No external Python packages needed. See companion manuscript for proof.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
import sys

P = list(product(range(5), repeat=2))
T = (
 ((0,0),(0,1),(0,2),(1,0),(1,2)),
 ((0,0),(0,1),(0,2),(1,0),(2,1)),
 ((0,0),(0,1),(0,2),(1,0),(2,4)),
 ((0,0),(0,1),(0,2),(1,0),(4,1)),
 ((0,0),(0,1),(1,0),(1,1),(2,3)),
)

def canonical(A):
    out = []
    for p,q,r in permutations(A,3):
        a,b = q[0]-p[0], q[1]-p[1]
        c,d = r[0]-p[0], r[1]-p[1]
        det = (a*d-b*c)%5
        if det:
            h=pow(det,-1,5)
            out.append(tuple(sorted(((h*(d*(x-p[0])-c*(y-p[1])))%5,
                (h*(-b*(x-p[0])+a*(y-p[1])))%5) for x,y in A)))
    return min(out)

def tests(A):
    one,two=[],[]
    for u,v in [(1,k) for k in range(5)]+[(0,1)]:
        groups=defaultdict(list)
        for j,(x,y) in enumerate(A): groups[(u*x+v*y)%5].append(j)
        if len(groups)==5: return None
        if len(groups)==4:
            d=next(c for c,L in groups.items() if len(L)==2)
            m=next(c for c in range(5) if c not in groups)
            c=3*(d+m)%5
            j,k=groups[d]; i=groups[c][0]
            l,n=(q for q in range(5) if q not in (i,j,k))
            one.append(((j,k),i,(l,n)))
        if sorted(map(len,groups.values()))==[1,2,2]:
            c=next(c for c,L in groups.items() if len(L)==1)
            a,b=sorted(c for c,L in groups.items() if len(L)==2)
            if (a+b-2*c)%5: two.append((tuple(groups[a]),tuple(groups[b])))
    return sorted(one),sorted(two)

def check_classes():
    fixed=((0,0),(0,1),(1,0))
    C=Counter()
    for p,q in combinations([p for p in P if p not in fixed],2):
        A=tuple(sorted(fixed+(p,q)))
        if tests(A) is not None: C[canonical(A)]+=1
    assert set(C)==set(T),C
    for k,A in enumerate(T,1): print('type',k,'normalized triples',C[A],'tests',tests(A),file=sys.stderr)

def cases():
    M=60; ms=(4,5,3)
    def crt(vals):
        return sum(v*(M//m)*pow(M//m,-1,m) for v,m in zip(vals,ms))%M
    r2=[((1,0),(x,y)) for x,y in product(range(4),repeat=2)]
    r2 += [((x,y),(1,0)) for x,y in product(range(4),repeat=2) if (x+y)%2==0]
    proj=[(1,x) for x in range(5)]+[(0,1)]
    def gauss(a,b): return (3*(a+b)%5,4*(a-b)%5)
    r5=[(gauss(a,c),gauss(b,d)) for (a,b),(c,d) in permutations(proj,2)]
    r3=[((1,0),(x,y)) for x,y in product(range(3),repeat=2)]+[((0,0),(1,0))]
    ret={tuple(crt([pair[j][k] for pair in pairs]) for j in range(2) for k in range(2))
         for pairs in product(r2,r5,r3)}
    assert len(ret)==7200
    return ret

def verify(A,a,b,c,tiles):
    assert a>0 and c>0 and 0<=b<a
    assert len(tiles)*5==a*c
    covered=[]
    for r,X,Y in tiles:
        assert 0<=r<4
        for x,y in A:
            for _ in range(r): x,y=-y,x
            x+=X; y+=Y
            q,t=divmod(y,c)
            covered.append((x-q*b)%a+a*t)
    assert sorted(covered)==list(range(a*c)),(A,a,b,c,tiles,covered)

def check_small():
    verify([(0,0),(0,2),(0,4),(2,0),(-1,3)],5,1,2,[(0,0,0),(2,4,1)])
    verify([(0,0),(0,1),(0,2),(1,0),(-1,1)],2,0,5,[(0,0,0),(2,1,4)])
    verify([(0,0),(0,2),(2,0),(2,-3),(4,-4)],5,1,2,[(0,0,0),(2,2,1)])

def check_file(path):
    todo=cases(); hist=Counter()
    with open(path) as f:
        for line in f:
            v0,v1,w0,w1,n,a,b,c,*rest=map(int,line.split())
            case=(v0,v1,w0,w1)
            assert case in todo,case
            todo.remove(case)
            assert n==a*c and n in (5,10,15,20,30) and 60%n==0
            assert len(rest)==3*(n//5)
            A=[(0,0),(v0,v1),(2*v0,2*v1),(w0,w1),(w0-3*v0,w1-3*v1)]
            verify(A,a,b,c,list(zip(rest[::3],rest[1::3],rest[2::3])))
            hist[n]+=1
    assert not todo,len(todo)
    print('VERIFIED',sum(hist.values()),'positive cases, histogram',dict(sorted(hist.items())))

if __name__=='__main__':
    if len(sys.argv)==1:
        for case in sorted(cases()): print(*case)
    else:
        check_classes(); check_small(); check_file(sys.argv[1])

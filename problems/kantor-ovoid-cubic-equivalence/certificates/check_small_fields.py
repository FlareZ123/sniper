#!/usr/bin/env python3
"""Independent exact F4 tangent and norm counts, F2 graph count.
No external libraries. F4=F2[w]/(w^2+w+1).
"""
from itertools import product


def mul(a,b):
    p = 0
    for _ in range(2):
        if b & 1:
            p ^= a
        b >>= 1
        a <<= 1
        if a & 4:
            a ^= 7
    return p


M = [[mul(a,b) for b in range(4)] for a in range(4)]

def pow4(a,n):
    p=1
    for _ in range(n): p=M[p][a]
    return p


def dot(a,b):
    z=0
    for x,y in zip(a,b): z ^= M[x][y]
    return z


def monomials(p,degree):
    x,y,z=p
    return tuple(M[M[pow4(x,i)][pow4(y,j)]][pow4(z,degree-i-j)]
                 for i in range(degree+1) for j in range(degree-i+1))


def f4():
    pts=[p for p in product(range(4),repeat=3)
         if any(p) and next(x for x in p if x)==1]
    lines=[tuple(i for i,p in enumerate(pts) if dot(p,v)==0) for v in pts]
    assert len(pts)==len(lines)==21 and all(len(l)==5 for l in lines)
    qmons=[monomials(p,2) for p in pts]
    checked=0
    for c in product(range(4),repeat=6):
        if not any(c): continue
        zeros={i for i,p in enumerate(qmons) if dot(c,p)==0}
        assert any(len(zeros.intersection(line))==1 for line in lines),c
        checked+=1
    print('Nonzero F4 quadratics with a tangent line:',checked)
    cmons=[monomials(p,3) for p in pts]
    # Precompute coefficient contributions to projective evaluations.
    tab=[[[M[a][p[j]] for p in cmons] for a in range(4)] for j in range(10)]
    # Split the coefficient vector 5+5, each giving an evaluation vector.
    def half(start):
        out=[]
        for c in product(range(4),repeat=5):
            v=[0]*21
            for i,a in enumerate(c,start):
                v=[x^y for x,y in zip(v,tab[i][a])]
            out.append(v)
        return out
    left,right=half(0),half(5)
    count=sum(all(x!=y for x,y in zip(a,b)) for a in left for b in right)
    assert count==2880,count
    print('Anisotropic F4 ternary cubics:',count)
    print('F4 degree<=3 graph maps:',count*4**6)


def f2():
    def dot2(a,b): return (a&b).bit_count()%2
    solutions=[]
    def extend(f):
        u=len(f)
        if u==8:
            solutions.append(tuple(f)); return
        for v in range(8):
            if all(dot2(u^w,v^fv)==1 for w,fv in enumerate(f)):
                extend(f+[v])
    extend([0])
    assert len(solutions)==8
    print('F2 normalized graph maps:',len(solutions))
    print('F2 total graph maps:',len(solutions)*8)

if __name__=='__main__':
    f4()
    f2()

#!/usr/bin/env python3
"""Exact certificate for the 18 edge descendants of X(k). Python stdlib only.

All determinant and trace computations are integral. The coefficient table is
checked at four distinct k's and on the five coordinate parameter vectors:
Z(k) C(k) Z(k)^T is linear in those parameters and of k-degree <= 3.
The predicted v vectors are affine in k and U is affine, so the normalized
wall relation has degree <= 2. Unimodularity gives uniqueness analytically.
No numerical SDP calculation or finite search over the parameter range is used.
"""
from itertools import combinations
from functools import lru_cache

J = (2, 4, 5, 6, 7)
TRIPLES = tuple(tuple(map(int, x)) for x in
                ('023', '024', '037', '045', '057', '123',
                 '126', '137', '156', '157', '246', '456'))
EDGES = tuple(sorted(set(e for t in TRIPLES for e in combinations(t, 2))))
REFLECT = (2, 5, 0, 4, 3, 1, 7, 6)
IMMEDIATE = ((0,3),(0,7),(1,3),(1,5),(1,6),(1,7),
             (2,3),(2,6),(3,7),(4,6),(5,7))
PERMANENT = ((0,2),(0,5),(1,2))
HARD = ((0,2),(0,4),(0,5),(1,2),(2,4),(4,5),(5,6))

def U(k):
    return [[1,0,-1,0,0,0,-1,1],
            [0,1,-1,0,0,1,0,1],
            [0,0,k,1,-1,-1,k-1,0]]

def Z(k):
    return [[1,0,0,1,-1],[1,0,-1,0,-1],[1,0,0,0,0],
            [-k,1,1,1-k,0],[0,1,0,0,0],[0,0,1,0,0],
            [0,0,0,1,0],[0,0,0,0,1]]

def C(k, p):
    t,h,r,i,l = p
    return [[t+h-i-l,t+h+r,0,-t,0],
            [t+h+r,(k-1)*r,t+h+r,-t-h,0],
            [0,t+h+r,(k-2)*h-t-r,h,i],
            [-t,-t-h,h,t,0],
            [0,0,i,0,l]]

def transpose(a): return list(map(list, zip(*a)))

def mul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in transpose(b)]
            for row in a]

def gram(k,p): return mul(mul(Z(k), C(k,p)), transpose(Z(k)))

@lru_cache(None)
def det(a):
    if not a: return 1
    return sum((-1)**j*x*det(tuple(row[:j]+row[j+1:] for row in a[1:]))
               for j,x in enumerate(a[0]) if x)

def minors(a):
    return tuple(det(tuple(tuple(row[:j]) for row in a[:j]))
                 for j in range(1,len(a)+1))

def dot(a,b): return sum(x*y for x,y in zip(a,b))

def trace_prod(a,b): return sum(dot(row,col) for row,col in zip(a,transpose(b)))

def wall(k,e):
    a,b=e
    c,d=sorted(set().union(*(set(t) for t in TRIPLES if set(e)<=set(t)))-set(e))
    rays=transpose(U(k)); basis=[rays[a],rays[b],rays[c]]
    den=det(tuple(map(tuple,transpose(basis))))
    assert abs(den)==1
    coeff=[]
    for j in range(3):
        x=basis.copy();x[j]=rays[d]
        coeff.append(det(tuple(map(tuple,transpose(x))))//den)
    assert coeff[2]==-1
    v=[0]*8;v[a],v[b],v[c],v[d]=-coeff[0],-coeff[1],1,1
    assert all(dot(row,v)==0 for row in U(k))
    return v, v[a]+v[b]

def table(k,e,p):
    t,h,r,i,l=p
    data={
        (0,2):(h-i-l,[0,1,0,0,0],0),
        (0,4):(r,[1,k-1,1,0,0],k),
        (0,5):(h-i,[0,1,-1,0,1],-2),
        (1,2):(t+h-i-l,[-1,0,0,1,0],-2),
        (2,4):(t+h+r,[0,k-1,0,1,0],k-1),
        (4,5):(t+h+r,[0,k-1,0,1,0],k-1),
        (5,6):(h,[0,1,-1,0,0],-1),
    }
    return data[e]

def D(k,e,p):
    old=p[:5];a=p[5]
    b,v,s=table(k,e,old)
    w=[a*x for x in v]
    return [row+[z] for row,z in zip(C(k,old),w)]+[w+[a*s-b]]

S24 = [[3718,-4563,7098,-17745,845,11661],
       [-4563,6770,-9971,24778,-1183,-16328],
       [7098,-9971,16354,-39377,1859,26026],
       [-17745,24778,-39377,98358,-4563,-64558],
       [845,-1183,1859,-4563,3718,3042],
       [11661,-16328,26026,-64558,3042,42588]]
S56 = [[1014,-1352,4394,-6760,0,-11492],
       [-1352,4314,-10816,17082,-338,29237],
       [4394,-10816,31746,-48334,507,-84162],
       [-6760,17082,-48334,75712,-1014,130468],
       [0,-338,507,-1014,1014,-1690],
       [-11492,29237,-84162,130468,-1690,226798]]
DUAL = [((2,4),S24,(3718,4349891,6292937404,15179723206544,
                    53162398950550656,8215063499915418172)),
        ((5,6),S56,(1014,2546492,7434823760,10422218272752,
                    9929710354980312,8600078810497062096))]
PRIMAL = [((0,4),10,(2,2,5,0,1,1),(3,54,243,54,54,48)),
          ((2,4),15,(3,2,9,0,1,2),(4,308,3528,952,952,784)),
          ((5,6),15,(2,2,6,0,1,-4),(3,152,2436,952,952,112))]

def unit(n,j): return tuple(int(i==j) for i in range(n))

def check():
    assert len(EDGES)==18
    assert set(EDGES)==set(IMMEDIATE)|set(HARD)
    assert set(IMMEDIATE).isdisjoint(HARD)
    assert set(tuple(sorted(REFLECT[j] for j in e)) for e in PERMANENT)==set(PERMANENT)
    assert set(tuple(sorted(REFLECT[j] for j in e)) for e in EDGES)==set(EDGES)
    for k in range(4):
        # The old relations are affine; the wall identities are independently
        # recovered from the actual ray columns, not from the predicted table.
        for e in HARD:
            v,s=wall(k,e)
            b,vj,ss=table(k,e,(0,0,0,0,0))
            assert vj==[v[j] for j in J] and s==ss
            for j in range(5):
                p=unit(5,j);B=gram(k,p)
                assert B[e[0]][e[1]]==table(k,e,p)[0]
        B=gram(k,(1,1,2,0,0))
        assert tuple(B[a][b] for a,b in IMMEDIATE)==(
            3-k,0,3-k,5-k,-2,0,3-k,-1,0,-2,0)
        assert all(x==0 for x in B[7])
        M=[[-1,0,0],[-1,1,0],[1-k,-1,-1]]
        assert abs(det(tuple(map(tuple,M))))==1
        assert mul(M,U(k))==[[row[j] for j in REFLECT] for row in U(1-k)]
        for e in ((0,4),(2,4),(4,5),(5,6)):
            for j in range(6):
                p=unit(6,j);r,h,a=p[2],p[1],p[5]
                x,y=D(k,e,p),D(k+1,e,p)
                diff=[[y[i][j]-x[i][j] for j in range(6)] for i in range(6)]
                expected=[[0]*6 for _ in range(6)]
                expected[1][1]=r;expected[2][2]=h
                if e!=(5,6):
                    expected[1][5]=expected[5][1]=expected[5][5]=a
                assert diff==expected
    for e,k,p,expected in PRIMAL:
        m=D(k,e,p);assert m==transpose(m)
        assert minors(m)==expected and all(x>0 for x in expected)
        print('primal',e,k,expected)
    for e,S,expected in DUAL:
        assert S==transpose(S)
        assert minors(S)==expected and all(x>0 for x in expected)
        traces=tuple(trace_prod(S,D(14,e,unit(6,j))) for j in range(6))
        assert traces==(0,)*6
        print('dual',e,14,expected,'trace coefficients',traces)
    print('PASS: 18 edges; 4 polynomial points x 7 hard walls x 5 coefficient directions; 96 monotonicity coefficient checks; 30 positive leading minors; 12 zero traces')

if __name__=='__main__': check()

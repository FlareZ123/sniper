#!/usr/bin/env python3
"""Exact certificate for the fifteen-coordinate construction.
Uses only Python's standard library and integer/Fraction arithmetic.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from math import factorial, prod

TARGETS = ["1243","2134","2341","2413","2431","3142","3241","3412",
           "3421","4123","4132","4213","4231","4312","4321"]
TRADES = [
    ("3741625","6237154"),
    ("1327546","2137465"),
    ("4162537","5213674"),
    ("4631275","5327146"),
    ("2571463","2637154"),
    ("3715246","5173246"),
    ("2417356","2513746"),
    ("1427356","1523746"),
    ("1564723","2375614"),
    ("6513274","7324165"),
    ("4621573","5263174"),
    ("4761253","5716324"),
    ("2673514","5167423"),
    ("3561742","4257613"),
    ("2514376","4132675"),
]
D = 7
DEN = 10**24
RADIUS = Q(1,10**12)
# Row-major perturbation numerators of the upper-left 6x6 cells.
CENTER = [
    740931195148671650932,-77950529409886723227,-4412994818025706225664,
    19598091035106575051544,-27476382978457781403648,20810213384118813589504,
    -77950507677803419751,-12151070298594856665088,21774517061721178243072,
    -29965516665540038361088,20051828748412435598213,-20442021717521571422077,
    -4412994818025706225664,21774517061721178243072,-33092962688466791682430,
    39166480809489365729280,-16010486174518278619136,20051828740537792331776,
    19598090977956416453597,-29965516570665256838811,39166480809489365729280,
    -57598110320331085102702,39166480809489365729280,-29965516640400680808031,
    -27476382978457781403648,20051828740537792331776,-16010486257558271397640,
    39166480809489365729280,-33092962622623234865287,21774517061721178243072,
    20810213384118813589504,-20442021646205516325931,20051828740537792331776,
    -29965516685990564134227,21774517061721178243072,-12151070298594856665088,
]
ACTIVE = [0,3,18,14,28,10,6,1,26,31,23,11,21,33,19]

def parse(p):
    return tuple(int(c)-1 for c in p)

def profile(p,k):
    return Counter(tuple(sorted(q).index(x) for x in q)
                   for q in combinations(p,k))

def inverse_exact(A):
    n=len(A)
    z=[list(map(Q,row))+[Q(i==j) for j in range(n)]
       for i,row in enumerate(A)]
    det=Q(1)
    for j in range(n):
        k=next(k for k in range(j,n) if z[k][j])
        if j!=k:
            z[j],z[k]=z[k],z[j]
            det=-det
        p=z[j][j]
        det*=p
        z[j]=[v/p for v in z[j]]
        for k in range(n):
            if k!=j:
                p=z[k][j]
                if p:
                    z[k]=[v-p*w for v,w in zip(z[k],z[j])]
    B=[row[n:] for row in z]
    assert all(sum(B[i][k]*A[k][j] for k in range(n))==int(i==j)
               for i in range(n) for j in range(n))
    return det,B

def trade_check():
    targets=list(map(parse,TARGETS))
    columns=[]
    for p,q in TRADES:
        p,q=parse(p),parse(q)
        assert sorted(p)==sorted(q)==list(range(7))
        for k in (1,2,3):
            assert profile(p,k)==profile(q,k)
        a,b=profile(p,4),profile(q,4)
        columns.append([b[t]-a[t] for t in targets])
    V=list(map(list,zip(*columns)))
    det,A=inverse_exact(V)
    assert abs(det)==1
    assert all(v.denominator==1 for row in A for v in row)
    print("PASS: fifteen equal-lower-profile trades, projected determinant",det)

def density_check():
    C=[[0]*D for _ in range(D)]
    for i in range(D-1):
        for j in range(D-1):
            C[i][j]=CENTER[i*(D-1)+j]
    for i in range(D-1):
        C[i][-1]=-sum(C[i][:-1])
    for j in range(D-1):
        C[-1][j]=-sum(C[i][j] for i in range(D-1))
    C[-1][-1]=-sum(C[-1][:-1])
    assert all(sum(row)==0 for row in C)
    assert all(sum(C[i][j] for i in range(D))==0 for j in range(D))
    rho=[DEN+v for row in C for v in row]
    assert min(rho)>Q(3,4)*DEN
    assert max(rho)<Q(5,4)*DEN
    assert Q(3,4)-15*RADIUS>0
    assert Q(5,4)+15*RADIUS<2
    seqs=list(combinations_with_replacement(range(D),4))
    mult=[24//prod(factorial(k) for k in Counter(a).values())
          for a in seqs]
    vals,jac=[],[]
    base=24*D**8
    for p in map(parse,TARGETS):
        s=0
        g=[0]*(D*D)
        for r,wr in zip(seqs,mult):
            for c,wc in zip(seqs,mult):
                z=[D*r[i]+c[p[i]] for i in range(4)]
                a,b,e,f=[rho[k] for k in z]
                w=wr*wc
                s+=w*a*b*e*f
                g[z[0]]+=w*b*e*f
                g[z[1]]+=w*a*e*f
                g[z[2]]+=w*a*b*f
                g[z[3]]+=w*a*b*e
        vals.append(Q(s,base*DEN**4))
        row=[]
        for j in ACTIVE:
            i,jj=divmod(j,D-1)
            row.append(Q(g[D*i+jj]-g[D*i+D-1]-g[D*(D-1)+jj]+g[D*D-1],
                         base*DEN**3))
        jac.append(row)
    _,A=inverse_exact(jac)
    err=[v-Q(1,24) for v in vals]
    eta=max(abs(sum(a*e for a,e in zip(row,err))) for row in A)
    norm=max(sum(abs(a) for a in row) for row in A)
    assert norm<30000000
    assert eta<Q(1,10**20)
    # Each second partial is bounded by 12*1*1*2*2/24=2.
    # Fifteen active coordinates give a Jacobian variation bound 450*r.
    assert norm*450*RADIUS<Q(1,2)
    assert eta+norm*450*RADIUS*RADIUS<RADIUS
    print("PASS: positive regular 7x7 step-density point for all fifteen targets")
    print("PASS: exact inverse norm < 30000000, Newton displacement < 1e-20")
    print("PASS: contraction in radius-1e-12 cube, target 1/24")

if __name__=="__main__":
    trade_check()
    density_check()

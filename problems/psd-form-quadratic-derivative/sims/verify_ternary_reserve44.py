#!/usr/bin/env python3
"""Exact standard-library replay. No LP, float, or external dependency.

The 51 rays were selected by numerical column generation, which is not used
in the proof. Modular row selection followed by exact rational solving and
full integer coefficient comparison certifies the literal data below.
"""
from collections import defaultdict
from fractions import Fraction
from functools import reduce
from itertools import product, permutations
from math import gcd, factorial, lcm

W = (2,0,0,0,1,1,0,1,1,0,1,1,1,1,0,1,0,1,0,1,1,1,0,1,1,1,0)
R2 = Fraction(433,20)
RAYS = """\
0,0,2,0,1,1,0,1,1
0,0,2,0,1,1,1,0,1
0,0,2,1,0,1,1,0,1
0,0,5,0,2,3,0,2,3
0,0,20,0,9,11,11,9,0
0,1,-26,-13,-12,0,-13,-12,0
0,1,-21,-10,-10,0,-10,-10,0
0,1,1,0,1,1,0,1,1
0,1,1,0,1,1,1,0,1
0,1,1,0,1,1,2,0,0
0,1,3,0,1,3,0,1,3
0,1,5,-19,0,25,25,0,-19
0,1,19,0,8,12,0,8,12
0,1,19,9,0,11,9,11,0
0,3,-4,20,-21,0,20,0,-21
0,3,47,23,0,27,23,27,0
0,4,-6,25,-27,0,25,0,-27
0,5,-6,0,-26,25,25,0,-26
0,6,7,0,-12,25,25,-12,0
0,8,12,9,0,11,9,11,0
0,9,9,0,9,9,20,-2,0
0,10,-10,-50,0,50,0,-49,49
0,10,15,-1,0,26,0,10,15
0,10,15,12,0,13,12,13,0
0,12,12,9,0,15,25,-1,0
0,13,-20,-1,-6,0,0,13,-20
0,16,-25,0,-25,16,0,16,-25
0,18,-21,-20,0,17,19,0,-22
0,19,-20,-20,0,19,-20,0,19
0,20,-23,-20,0,17,20,0,-23
0,22,-26,-25,0,21,23,0,-27
0,23,27,1,0,49,26,24,0
0,24,24,19,0,29,50,-2,0
0,27,-50,-11,-12,0,27,0,-50
0,40,-50,0,-50,40,39,0,-49
0,41,-50,0,-50,41,40,0,-49
1,-11,0,-50,0,40,40,-50,0
1,-6,0,-25,0,20,20,-25,0
1,-1,0,5,-5,0,5,-5,0
1,0,1,1,0,1,1,1,0
1,0,1,1,0,1,2,0,0
2,-3,0,-3,0,2,2,-3,0
2,0,48,23,0,27,23,27,0
3,0,47,23,0,27,23,27,0
4,0,5,4,0,5,4,5,0
5,-4,0,5,-4,0,5,-4,0
10,0,10,10,0,10,19,0,1
13,0,12,13,0,12,25,0,0
25,-23,0,25,-23,0,25,0,-23
26,0,24,26,0,24,49,0,1
50,-39,0,50,-39,0,50,-39,0
"""
NODES=list(product(range(3),repeat=3))
PERMS=list(permutations(range(3)))
INDEX={v:i for i,v in enumerate(NODES)}
def canon(v):
    g=reduce(gcd,map(abs,v));assert g>0
    v=tuple(a//g for a in v)
    return v if next(a for a in v if a)>0 else tuple(-a for a in v)
def group():
    return [(p,(a,b,c)) for p,a,b,c in product(PERMS,repeat=4)
      if all(W[i]==W[INDEX[tuple(s[v[p[j]]] for j,s in enumerate((a,b,c)))]] for i,v in enumerate(NODES))]
def orbit(v,G):
    out=set()
    for p,s in G:
        b=[0]*9
        for i,j in product(range(3),repeat=2):b[3*i+s[i][j]]=v[3*p[i]+j]
        out.add(canon(b))
    return sorted(out)
def chart(v):
    assert sum(v[:3])==sum(v[3:6])==sum(v[6:])
    return (sum(v[:3]),v[1],v[2],v[4],v[5],v[7],v[8])
def exps(d,k):
    if k==1:yield (d,)
    else:
        for i in range(d+1):
            for e in exps(d-i,k-1):yield (i,)+e
def mono(v,e):
    return reduce(lambda a,t:a*t[0]**t[1],zip(v,e),1)
def multinomial(e):
    return factorial(sum(e))//reduce(lambda a,k:a*factorial(k),e,1)
def direct_targets(E):
    q=defaultdict(int); A=defaultdict(int); S=defaultdict(int)
    for v,w in zip(NODES,W):
        x=(1,)+tuple(int(j==k) for j in v for k in (1,2))
        for P,d in ((q,4),(A,2),(S,6)):
            for e in exps(d,7):P[e]+=w*multinomial(e)*mono(x,e)
    T=defaultdict(int)
    for e,x in q.items():
        for f,y in A.items():T[tuple(u+v for u,v in zip(e,f))]+=30*x*y
    assert all(T[e]%multinomial(e)==0 and S[e]%multinomial(e)==0 for e in E)
    return [T[e]//multinomial(e) for e in E],[S[e]//multinomial(e) for e in E]
def independent_rows(M,p=1000000007):
    n=len(M[0]); pivots={}; rows=[]
    for i,row in enumerate(M):
        v=[x%p for x in row]
        for k,r in sorted(pivots.items()):
            c=v[k]
            if c:v=[(a-c*b)%p for a,b in zip(v,r)]
        if not any(v):continue
        k=next(j for j,x in enumerate(v) if x)
        z=pow(v[k],-1,p);pivots[k]=[x*z%p for x in v];rows.append(i)
        if len(rows)==n:return rows
    raise AssertionError('not full column rank')
def exact_solve(A,b):
    n=len(b); M=[[Fraction(x) for x in row]+[Fraction(y)] for row,y in zip(A,b)]
    for k in range(n):
        j=next(j for j in range(k,n) if M[j][k]);M[k],M[j]=M[j],M[k]
        z=M[k][k];M[k]=[x/z for x in M[k]]
        for j in range(k+1,n):
            z=M[j][k]
            if z:M[j]=[x-z*y for x,y in zip(M[j],M[k])]
    x=[Fraction(0)]*n
    for k in reversed(range(n)):
        x[k]=M[k][-1]-sum(M[k][j]*x[j] for j in range(k+1,n))
    return x

def verify():
    assert sum(W)==18
    for axis in range(3):
        rest=[i for i in range(3) if i!=axis]
        assert all(sum(w for v,w in zip(NODES,W) if (v[rest[0]],v[rest[1]])==p)==2 for p in product(range(3),repeat=2))
    G=group();assert len(G)==24
    E=list(exps(6,7)); assert len(E)==924
    os=[];seen=set()
    for line in RAYS.splitlines():
        v=tuple(map(int,line.split(',')));assert len(v)==9 and v==canon(v)
        assert all(sum(x!=0 for x in v[i:i+3])<=2 for i in (0,3,6))
        o=orbit(v,G);assert not seen.intersection(o);seen.update(o)
        os.append([chart(u) for u in o])
    assert len(os)==51
    C=[[sum(mono(v,e) for v in o) for o in os] for e in E]
    T,S=direct_targets(E)
    b=[Fraction(t)-R2*s for t,s in zip(T,S)]
    rows=independent_rows(C)
    sol=exact_solve([C[i] for i in rows],[b[i] for i in rows])
    assert all(x>0 for x in sol)
    D=lcm(R2.denominator,*(x.denominator for x in sol))
    N=[int(D*x) for x in sol];assert all(x>0 for x in N)
    for c,t,s in zip(C,T,S):
        assert sum(x*y for x,y in zip(c,N))==D*t-(D*R2.numerator//R2.denominator)*s
    print(f'PASS: {len(os)} positive orbits, {len(seen)} rays, {len(E)} integer coefficients; denominator {D.bit_length()} bits; 2r={R2}')
    return E,os,D,N,T,S,rows

if __name__=='__main__':
    verify()

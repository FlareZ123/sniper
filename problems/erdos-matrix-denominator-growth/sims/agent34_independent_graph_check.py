#!/usr/bin/env python3
"""Independent graph-to-formula check for the A36 Erdos denominator candidate.

Uses a literal missing forest and ordinary Fraction Gaussian elimination on
its complementary support Laplacian, not the candidate's branch recurrence or
Bareiss code. A subset-DP checks max permutation weight exactly. The candidate
recurrence is imported solely as the object being compared.
"""
from fractions import Fraction
from itertools import product
from math import gcd, lcm, prod
import erdos_all_orders_certificate as candidate


def missing_forest(n, arms):
    edges=[]
    next_vertex=1
    for length in arms:
        previous=0
        for _ in range(length):
            edges.append((previous,next_vertex))
            previous=next_vertex
            next_vertex+=1
    edges.append((next_vertex,next_vertex+1))
    next_vertex+=2
    isolate=next_vertex
    next_vertex+=1
    assert next_vertex==2*n and len(edges)==2*n-3
    adjacency=[[] for _ in range(2*n)]
    for i,j in edges:
        adjacency[i].append(j);adjacency[j].append(i)
    color={};components=[]
    for root in range(2*n):
        if root in color:continue
        color[root]=0
        comp=[root]
        for x in comp:
            for y in adjacency[x]:
                if y not in color:
                    color[y]=1-color[x];comp.append(y)
                else: assert color[y]!=color[x]
        components.append(comp)
    assert len(components)==3 and components[-1]==[isolate]
    for flips in product(range(2),repeat=3):
        colors={v:color[v]^flip for comp,flip in zip(components,flips) for v in comp}
        if sum(colors.values())==n:break
    else: raise AssertionError('no balanced bipartition')
    rows=[v for v in range(2*n) if colors[v]==0]
    cols=[v for v in range(2*n) if colors[v]==1]
    forbidden={frozenset(e) for e in edges}
    support=[[frozenset((r,c)) not in forbidden for c in cols] for r in rows]
    return support


def solve_and_det(A,b):
    N=len(A)
    M=[[Fraction(x) for x in row]+[Fraction(y)] for row,y in zip(A,b)]
    determinant=Fraction(1)
    for k in range(N):
        pivot=M[k][k]
        assert pivot>0 # reduced graph Laplacian is positive definite
        determinant*=pivot
        for i in range(k+1,N):
            factor=M[i][k]/pivot
            M[i][k]=0
            for j in range(k+1,N+1):
                M[i][j]-=factor*M[k][j]
    x=[Fraction(0)]*N
    for i in reversed(range(N)):
        x[i]=(M[i][-1]-sum(M[i][j]*x[j] for j in range(i+1,N)))/M[i][i]
    assert determinant.denominator==1
    assert all(sum(a*t for a,t in zip(row,x))==y for row,y in zip(A,b))
    return int(determinant),x


def support_solution(support):
    n=len(support)
    L=[[0]*(2*n) for _ in range(2*n)]
    for i,row in enumerate(support):
        for j,allowed in enumerate(row):
            if allowed:
                L[i][i]+=1;L[n+j][n+j]+=1
                L[i][n+j]-=1;L[n+j][i]-=1
    A=[row[:-1] for row in L[:-1]]
    tau,pot=solve_and_det(A, [1]*n+[-1]*(n-1))
    pot.append(Fraction(0))
    E=[[pot[i]-pot[n+j] if support[i][j] else Fraction(0) for j in range(n)] for i in range(n)]
    assert all(E[i][j]>0 for i in range(n) for j in range(n) if support[i][j])
    assert all(sum(row)==1 for row in E)
    assert all(sum(E[i][j] for i in range(n))==1 for j in range(n))
    denominator=lcm(*(x.denominator for row in E for x in row))
    Z=[[int(x*denominator) for x in row] for row in E]
    assert gcd(denominator,*(x for row in Z for x in row))==1
    # Maximum assignment computed by subsets, independently of permutation enumeration.
    best=[None]*(1<<n);best[0]=0
    for mask in range(1<<n):
        i=mask.bit_count()
        if i==n:continue
        for j in range(n):
            if not (mask>>j)&1:
                new=mask|(1<<j)
                value=best[mask]+Z[i][j]
                if best[new] is None or value>best[new]:best[new]=value
    assert sum(x*x for row in Z for x in row)==denominator*best[-1]
    return tau,denominator


def main():
    checks=[(5,(1,2,3)),(8,(3,4,5)),(9,(2,4,8)),(13,(6,7,9)),
            (17,(9,10,11)),(12,(1,2,17)),(14,(2,7,15))]
    for n,arms in checks:
        tau,lcd=support_solution(missing_forest(n,arms))
        h,cancellation=candidate.mixed_h(n,arms)
        assert tau==h,(n,arms,tau,h)
        assert lcd*cancellation==h,(n,arms,lcd,cancellation,h)
        print('PASS n',n,'arms',arms,'tau = h',h,'lcd',lcd,'g',cancellation)
    print('PASS independent support Laplacian, exact positive margins, and exact assignment DP:',len(checks),'cases')

if __name__=='__main__':main()

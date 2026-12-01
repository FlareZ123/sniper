#!/usr/bin/env python3
"""Exact tests for division-free strong-curvature and high-band bounds."""
from itertools import combinations
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from functools import lru_cache

def nonneg(p):
    return all(v >= 0 for v in p.values())

def determinant(M, R):
    n = len(M)
    if n == 0: return R.one
    A = [row[:] for row in M]
    den = R.one
    for k in range(n-1):
        pivot = A[k][k]
        if not pivot:
            @lru_cache(None)
            def d(cols):
                row = n-len(cols)
                if not cols: return R.one
                return sum(((-1)**j*M[row][c]*d(cols[:j]+cols[j+1:]) for j,c in enumerate(cols)), R.zero)
            return d(tuple(range(n)))
        for i in range(k+1,n):
            for j in range(k+1,n):
                A[i][j]=(pivot*A[i][j]-A[i][k]*A[k][j]).exquo(den)
        den=pivot
    return A[-1][-1]

def moments(q,x,a,b,n,R):
    Q=[R.one]
    for _ in range(n): Q.append(Q[-1]*q)
    S=[R.zero]
    for i in range(n): S.append(S[-1]+Q[i])
    out=[R.one]
    for j in range(1,n+1):
        z=x
        for i in range(1,j): z=z*(Q[i]*x+S[i]*a+Q[i]*S[j-i]*b)
        out.append(z)
    return out

def check(M,R,c):
    n=len(M)
    if n < 2: return
    F=[QQ.one,QQ.one]
    for _ in range(2,n+1): F.append(F[-1]-F[-2]/c)
    D=determinant(M,R)
    T=[M[0][j]*determinant([row[:j]+row[j+1:] for row in M[1:]],R) for j in range(n)]
    assert nonneg(D)
    assert nonneg(T[0]-D)
    assert nonneg(D-(F[n]/F[n-1])*T[0])
    assert all(nonneg(T[j]-T[j+1]) for j in range(1,n-1))

def shifted():
    total=0
    R,x,a,b,r=ring('x,a,b,r',QQ)
    for c,nmax in [(1,2),(2,3),(3,3),(4,3)]:
        c=QQ(c)
        P=moments(c+r,x,a,b,6,R)
        for n in range(2,nmax+1):
            for I in combinations(range(4),n):
                for J in combinations(range(4),n):
                    check([[P[i+j] for j in J] for i in I],R,c)
                    total+=1
        print('joint c',c,'cumulative checks',total,flush=True)
    R,r=ring('r',QQ)
    for c,ns in [(2,[3]),(3,[4,5]),(4,[4,5,6])]:
        c=QQ(c)
        for x,a,b in [(1,1,1),(1,3,2),(2,1,4),(1,0,1),(1,1,0)]:
            for n in ns:
                for I,J in [(list(range(n)),list(range(n))), (list(range(n)),list(range(1,n+1)))]:
                    P=moments(c+r,R(x),R(a),R(b),max(I)+max(J),R)
                    check([[P[i+j] for j in J] for i in I],R,c)
                    total+=1
        print('univariate c',c,'cumulative checks',total,flush=True)
    print('PASS shifted',total)

def check_band(P,I,J,s,R):
    n=len(I)
    W=lambda k:k*(k-1)
    D=sum(W(s+i+j) for i,j in zip(I,J))
    K=(W(s)+W(s+2))//4
    M=[[P[s+i+j] for j in J] for i in I]
    H=determinant(M,R)
    G=M[0][0]*determinant([row[1:] for row in M[1:]],R)
    for X in (H,G-H,H-QQ(n+1,2*n)*G):
        assert all(v>=0 for mon,v in X.items() if mon[-1]>=D-K)
    return K

def top_band():
    total=0
    R,x,a,b,r=ring('x,a,b,r',QQ)
    for s in (1,2,3):
        P=moments(1+r,x,a,b,s+6,R)
        for I,J in [([0,1,2],[0,1,2]),([0,1,3],[0,2,3])]:
            K=check_band(P,I,J,s,R);total+=1
        print('joint shift',s,'top band',K+1,'PASS',flush=True)
    R,r=ring('r',QQ)
    for s in (1,3,5,8):
        for x,a,b in ((1,1,1),(1,3,2),(2,1,4)):
            P=moments(1+r,R(x),R(a),R(b),s+10,R)
            for I,J in [([0,1,2,3],[0,1,2,3]),([0,1,3,4],[0,2,3,5])]:
                K=check_band(P,I,J,s,R);total+=1
        print('univariate shift',s,'top band',K+1,'PASS',flush=True)
    print('PASS top band',total)

if __name__=='__main__':
    shifted()
    top_band()

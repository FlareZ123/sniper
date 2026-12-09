"""Exact independent-of-asserted-formula diagnostics for compact witnesses.
Requires SymPy. Uses rational Gaussian elimination and exhaustive index subsets.
"""
from itertools import combinations
import sympy as sp


def rank(a):
    return sp.Matrix(a).rank()


def witness_q():
    return [[1,1,None,2],[1,1,1,None],[1,None,1,1],[1,2,2,None]]


def lift(r):
    s=r-2
    return [[2 if i==j else 1 for j in range(s)]+[1]*4 for i in range(s)] + [[1]*s+row for row in witness_q()]


def full_q(t):
    x=[1,t,0,1/t]
    return [[1,1+t*(v-1),1+t*v,1+v] for v in x]


def complete_with_equal_rows(M,i,j):
    N=[row[:] for row in M]
    for k in range(len(N[0])):
        a,b=N[i][k],N[j][k]
        if a is not None and b is not None and a!=b: return None
        N[i][k]=N[j][k]=a if a is not None else (b if b is not None else 1)
    return [[1 if v is None else v for v in row] for row in N]


def transpose(M): return [list(row) for row in zip(*M)]


def check_lift(r):
    M=lift(r);n=r+2;s=r-2
    assert sum(v is None for row in M for v in row)==4
    assert all(v in (1,2,None) for row in M for v in row)
    count=singular=0
    for I in combinations(range(n),r):
        for J in combinations(range(n),r):
            X=[[M[i][j] for j in J] for i in I]
            if any(v is None for row in X for v in row):continue
            count+=1
            if sp.Matrix(X).det()!=0:continue
            singular+=1
            cert=None
            for i,j in combinations(I,2):
                N=complete_with_equal_rows(M,i,j)
                if N is not None:
                    assert rank([N[k] for k in I])<=r-1;cert=True;break
            if not cert:
                for i,j in combinations(J,2):
                    N=complete_with_equal_rows(transpose(M),i,j)
                    if N is not None:
                        assert rank([N[k] for k in J])<=r-1;cert=True;break
            assert cert,(r,I,J)
    assert singular>0
    N=complete_with_equal_rows(M,s,s+1)
    assert rank(N)==r+1
    for t in (sp.Rational(1,3),sp.Rational(1,11),sp.Rational(1,101)):
        T=lift(r);q=full_q(t)
        for i in range(4): T[s+i][s:]=q[i]
        assert min(v for row in T for v in row)>0
        assert rank(T)==r
    return count,singular


def compact(r):
    n=r+1
    M=[[1+int(i==j and i<n-1) for j in range(n)] for i in range(n)]
    for i in range(3): M[i][i+1]=None
    return M


def check_compact(r):
    M=compact(r);n=r+1
    a,b,c=sp.symbols('a b c')
    N=sp.Matrix([[1 if v is None else v for v in row] for row in M]);N[0,1]=a;N[1,2]=b;N[2,3]=c
    assert sp.expand(N.det())==1
    for i,j in ((i,j) for i in range(n) for j in range(n)):
        assert any(M[k][l] is None for k in range(n) if k!=i for l in range(n) if l!=j)
    for t in (sp.Rational(1,3),sp.Rational(1,11),sp.Rational(1,101)):
        X=N.subs({a:1+1/t,b:1,c:1});X[1,0]+=t
        assert all(v>0 for v in X)
        assert X.rank()==r
        assert X[:,0]==t*X[:,1]+(1-t)*X[:,n-1]
        assert all(X[i,j]==M[i][j] for i in range(n) for j in range(n) if M[i][j] is not None and (i,j)!=(1,0))
    return True


if __name__=='__main__':
    C=S=0
    for r in range(2,13):
        c,s=check_lift(r);C+=c;S+=s
        print(f'lift rank {r}: {c} observed minors, {s} singular, all strip certificates exact')
    for r in range(4,17):
        assert check_compact(r)
    print(f'PASS: {C} fully observed minors, {S} singular; 11 lifts and 13 three-hole compact witnesses')

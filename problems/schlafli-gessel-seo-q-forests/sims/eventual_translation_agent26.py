#!/usr/bin/env python3
"""Exact diagnostics of the normal-order identity and classical translation limit.
No finite tests are used as evidence for the universal eventual-sign theorem.
"""
from fractions import Fraction
from itertools import combinations, permutations
from math import comb, factorial, prod
from functools import lru_cache

@lru_cache(None)
def gb(n,k,q):
    if n < 0 or k < 0 or k > n: return 0
    if k == 0: return 1
    return gb(n-1,k,q) + q**(n-k)*gb(n-1,k-1,q)

def matmul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]

def ident(n): return [[int(i==j) for j in range(n)] for i in range(n)]

def normal_order_checks():
    tests=0; n=13
    for q in (2,3,5):
        U=[[q**i if i==j else q**(i-1)*(q**i-1) if i==j+1 else 0 for j in range(n)] for i in range(n)]
        V=[[q**i if i==j else int(j==i+1) for j in range(n)] for i in range(n)]
        uv,vu=matmul(U,V),matmul(V,U)
        for i in range(n-1):
            for j in range(n):
                assert vu[i][j]==q*uv[i][j]; tests+=1
        g=[q**(i*(i-1)//2)*prod(q**j-1 for j in range(1,i+1)) for i in range(n)]
        Nu,Nv=ident(n),ident(n)
        D=1
        for l in range(0,7):
            if l:
                Nu=matmul(Nu,[[U[i][j]-(q**(l-1) if i==j else 0) for j in range(n)] for i in range(n)])
                Nv=matmul(Nv,[[V[i][j]-(q**(l-1) if i==j else 0) for j in range(n)] for i in range(n)])
                D*=q**l-1
            T=[[gb(i,l,q)*gb(l,i-j,q)*q**((i-l)*(i-j)) if l<=i and 0<=i-j<=l else 0 for j in range(n)] for i in range(n)]
            factor=D*q**(l*(l-1)//2)
            NN=matmul(Nu,Nv)
            for i in range(n):
                for j in range(n):
                    assert Nu[i][j]==factor*T[i][j]
                    assert Nv[i][j]*g[j]==g[i]*Nu[j][i]
                    assert NN[i][j]*g[j]==factor**2*sum(T[i][k]*g[k]*T[j][k] for k in range(n))
                    tests+=3
    return tests

def poly_add(A,B):
    C=A.copy()
    for i,x in B.items(): C[i]=C.get(i,0)+x
    return {i:x for i,x in C.items() if x}

def poly_mul(A,B):
    C={}
    for i,x in A.items():
        for j,y in B.items(): C[i+j]=C.get(i+j,0)+x*y
    return {i:x for i,x in C.items() if x}

def compound_paths(U,V,b):
    # Work in original (ungauged) translation: Y=X-1.
    m=len(U); down0=sum(max(u-v,0) for u,v in zip(U,V))
    # Path count by (current positions, number down, number stays).
    states={(U,0,0):1}
    for _ in range(b):
        nxt={}
        for (I,d,z),num in states.items():
            key=I,d,z+1; nxt[key]=nxt.get(key,0)+m*num
            for i in range(m):
                for step in (-1,1):
                    j=I[i]+step
                    if (i and j<=I[i-1]) or (i+1<m and j>=I[i+1]): continue
                    J=I[:i]+(j,)+I[i+1:]
                    key=J,d+(step==-1),z; nxt[key]=nxt.get(key,0)+num
        states=nxt
    ans={}
    for (I,d,z),num in states.items():
        if I!=V: continue
        e=d-down0; assert e>=0
        p={b+e:num}
        for _ in range(e): p=poly_mul(p,{0:1,1:1})
        for _ in range(z): p=poly_mul(p,{0:1,1:2})
        ans=poly_add(ans,p)
    return ans

def entry_limit(u,v,l,X):
    Y=X-1; d=abs(v-u)
    if d>l: return Fraction(0)
    a=sum(comb(l,h)*comb(l,d+h)*Y**(l+h)*X**(l-d-h) for h in range(l-d+1))
    if u>v: a*=(X*Y)**d
    return Fraction(a,factorial(l))

def det_limit(U,V,b,X):
    m=len(U); val=0
    for sig in permutations(range(m)):
        sign=(-1)**sum(sig[i]>sig[j] for i in range(m) for j in range(i+1,m))
        dp=[Fraction(1)]+[Fraction(0)]*b
        for i,j in enumerate(sig):
            e=[entry_limit(U[i],V[j],l,X) for l in range(b+1)]
            dp=[sum(dp[k]*e[t-k] for k in range(t+1)) for t in range(b+1)]
        val+=sign*dp[b]
    return val*factorial(b)/(X*(X-1))**sum(max(u-v,0) for u,v in zip(U,V))

def classical_checks():
    tests=0; cases=0
    for m in (1,2,3):
        lists=list(combinations(range(5),m))
        for U in lists:
            for V in lists:
                # Nontrivial displacements, principal cases, and mixed signs.
                delta=sum(abs(u-v) for u,v in zip(U,V))
                for b in sorted({delta,delta+1,min(delta+3,7)}):
                    if b>7 or b<delta: continue
                    P=compound_paths(U,V,b); D=2*b-delta
                    assert set(P)==set(range(b,D+1)), (U,V,b,P)
                    assert all(x>0 for x in P.values())
                    for X in (2,3,5):
                        assert det_limit(U,V,b,X)==sum(c*(X-1)**i for i,c in P.items()),(U,V,b,X)
                        tests+=1
                    cases+=1
    return cases,tests

if __name__=='__main__':
    n=normal_order_checks(); c,t=classical_checks()
    print(f'normal-order/commutation/Gram identities: {n} exact checks PASS')
    print(f'classical limit: {c} polynomial supports, {t} exact evaluations PASS')

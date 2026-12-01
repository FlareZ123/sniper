#!/usr/bin/env python3
"""Independent forest census and exact q-SGS determinant/normalization checks."""
from collections import Counter
from itertools import product
import random
import sympy as sp


def mul(C, factors):
    D = Counter()
    for u, m in C.items():
        for v in factors:
            D[tuple(a+b for a,b in zip(u,v))] += m
    return D


def coefficients(n):
    C = Counter({(1,0,0,0,0): 1})
    for i in range(1,n):
        C = mul(C, [(1,0,0,0,i),(0,1,0,0,0)]
                + [(0,0,1,0,j) for j in range(i)]
                + [(0,0,0,1,j) for j in range(i,n)])
    return C


def census(n):
    E,R = Counter(),Counter()
    codes = set()
    for p0 in product(*[tuple(j for j in range(n+1) if j!=i) for i in range(1,n+1)]):
        p = (0,) + p0
        root = [0]*(n+1)
        anc = [set() for _ in range(n+1)]
        valid = True
        for i in range(1,n+1):
            v=i; seen=set()
            while v and v not in seen:
                seen.add(v); last=v; v=p[v]
            if v: valid=False; break
            root[i]=last; anc[i]=seen-{i}
        if not valid: continue
        roots=sorted(set(root[1:])); distinguished=root[1]
        other=[r for r in roots if r!=distinguished]
        desc=sum(p[i]>i for i in range(1,n+1)); asc=sum(0<p[i]<i for i in range(1,n+1))
        proper=sum(not any(i in anc[j] for j in range(1,i)) for i in range(1,n+1))
        edge_q=sum(n-p[i] for i in range(1,n+1) if p[i])
        used={0}; order=[]
        while len(order)<n:
            ell=min(set(range(1,n+1))-used); v=ell
            while p[v] not in used: v=p[v]
            order.append(v); used.add(v)
        for flags in product((False,True),repeat=len(other)):
            X={distinguished}|{r for r,c in zip(other,flags) if c}
            kx,ky=len(X),len(roots)-len(X)
            E[kx,ky,desc,asc,edge_q+sum(n+1-r for r in X-{distinguished})]+=1
            seen=set(); code=[]; exponent=0
            for t in range(n-1):
                ell=min(set(range(1,n+1))-seen)
                i=n-1-t; s=p[order[t+1]]
                bad=sorted(set(range(1,n+1))-seen-{ell})
                good=sorted(seen|{ell})
                if s==0:
                    color='X' if order[t+1] in X else 'Y'
                    code.append(color); exponent+=i if color=='X' else 0
                    assert order[t]==ell
                else:
                    rank=(bad+good).index(s)
                    code.append(rank); exponent+=rank
                    assert (rank<i)==(order[t]!=ell)
                seen.add(order[t])
            code=tuple(code); assert code not in codes; codes.add(code)
            R[kx,ky,n-proper,proper-len(roots),exponent]+=1
    assert E==R==coefficients(n)
    assert len(codes)==sum(E.values())==(n+2)**(n-1)
    return len(codes),len(E)


def lap(S,z,r,a,b):
    return sp.Matrix([[r[i]+sum((a if j<i else b)*z[j] for j in S if j!=i)
                       if i==k else -(a if k<i else b)*z[k] for k in S] for i in S])


def W(S,z,r,a,b,t):
    if not S: return 1
    v=t
    for i in S[:-1]:
        v*=r[i]+sum(a*z[j] if j<=i else b*z[j] for j in S)
    return v


def D(S,z,r,a,b):
    return lap(S,z,r,a,b).det() if S else 1


def test_convolution():
    rng=random.Random(33); checks=0
    for n in range(1,7):
        for _ in range(6):
            S=sorted(rng.sample(range(1,25),n)); z={i:rng.randrange(1,8) for i in S}
            w={i:rng.randrange(1,8) for i in S}; a,b,u,v,y1,y2=[rng.randrange(0,5) for _ in range(6)]
            r1={i:u*w[i]+y1 for i in S}; r2={i:v*w[i]+y2 for i in S}; r={i:r1[i]+r2[i] for i in S}
            M=lap(S,z,r,a,b); M[:,n-1]=sp.ones(n,1)*(u+v)
            assert M.det()==W(S,z,r,a,b,u+v)
            rhs=0
            for flags in product((False,True),repeat=n-1):
                A=[i for i,c in zip(S[:-1],flags) if c]+[S[-1]]
                B=[i for i in S if i not in A]
                rhs+=W(A,z,r1,a,b,u)*D(B,z,r2,a,b)+W(A,z,r2,a,b,v)*D(B,z,r1,a,b)
            assert rhs==W(S,z,r,a,b,u+v); checks+=1
    return checks


def test_riordan():
    q=sp.symbols('q'); qi=lambda n:sum(q**j for j in range(n))
    rows=[]
    for m in (2,3,4):
        S=sum(qi(j) for j in range(1,m+1)); T=sum((j+1)*q**j for j in range(m))
        rows.append((qi(m)-S,T-S,(q**m-q)*S))
    assert sp.expand(sp.Matrix(rows).det()+q**4*(q-1)**3*(q+1)**2)==0
    return sp.factor(sp.Matrix(rows).det())


if __name__=='__main__':
    for n in range(1,7): print(n,census(n),flush=True)
    print('determinant/convolution',test_convolution(),'cases')
    print('CJL obstruction determinant',test_riordan())

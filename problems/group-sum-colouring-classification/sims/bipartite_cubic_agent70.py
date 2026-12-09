#!/usr/bin/env python3
"""Exact diagnostics for the bipartite cubic count transfer. No external packages."""
from fractions import Fraction as F
from itertools import product


def matmul(A, B):
    n, m, k = len(A), len(B[0]), len(B)
    out = [[0] * m for _ in range(n)]
    for i, row in enumerate(A):
        for l in range(k):
            if row[l]:
                for j, b in enumerate(B[l]):
                    if b:
                        out[i][j] += row[l] * b
    return out


def sub(A, B):
    return [[a-b for a, b in zip(x,y)] for x,y in zip(A,B)]


def scale(A, c):
    return [[c*a for a in row] for row in A]


def diag(xs):
    return [[x if i==j else 0 for j in range(len(xs))] for i,x in enumerate(xs)]


def tr(A):
    return sum(A[i][i] for i in range(len(A)))


def poly(q,t):
    return (q**7-3*q**6+5*q**5-7*q**4+q**3*t+6*q**3-q**2*t*t
            +2*q*q*t-6*q*q-2*q*t*t+5*q*t-t*t)


def radial(q,t):
    r=q-1
    z=F(t,q); w=F(q-t,q*q)
    N=[[z,1-z,1-z,q-2+z],
       [w,F(r,q)-w,F(r,q)-w,r-2*F(r,q)+w]]
    W=[[0,1],[1,F(r,q)]]
    K=[[W[i//2][j//2]*W[i%2][j%2] for j in range(4)] for i in range(4)]
    E=[[0,q],[1,r]]
    return scale(matmul(matmul(matmul(matmul(N,K),list(map(list,zip(*N)))),diag([1,q])),E), F(1,q))


def group(ns):
    H=list(product(*(range(n) for n in ns)))
    zero=H[0]; S=H[1:]; q=len(S); r=q-1
    add=lambda a,b: tuple((x+y)%n for x,y,n in zip(a,b,ns))
    neg=lambda a: tuple((-x)%n for x,n in zip(a,ns))
    states=list(product(S,H)); idx={x:i for i,x in enumerate(states)}; m=len(states)
    t=sum(add(a,a)==zero for a in S)
    cats=[[i for i,(a,b) in enumerate(states) if (b!=zero)==bool(k)] for k in range(2)]
    E=[[int(a==c and b!=d) for c,d in states] for a,b in states]
    A=[[int(b==c and a==d) for c,d in states] for a,b in states]
    J=[[int(add(a,b)==add(c,d)) for c,d in states] for a,b in states]
    B=sub(J,A)
    D0=diag([int(b==zero) for a,b in states])
    # Direct wire entries at individual half-edge states, before projection.
    W=lambda x,y: F(0) if x==y==zero else F(1,q) if (x==zero)!=(y==zero) else F(r,q*q)
    M=[[0]*m for _ in range(m)]
    pairs={b:[(x,y) for x,y in product(S,repeat=2) if add(x,y)==b] for b in H}
    for i,(a,b) in enumerate(states):
        for j,(c,d) in enumerate(states):
            M[i][j]=sum(W(add(a,y),add(c,v))*W(add(a,x),add(c,u))
                        for x,y in pairs[b] for u,v in pairs[d])
    ME=matmul(M,E)
    # Compression of literal contraction by constant-a/radial-b averaging.
    direct=[[sum(ME[i][j] for i in cats[k] for j in cats[l])/F(len(cats[k]))
             for l in range(2)] for k in range(2)]
    assert direct==radial(q,t), (ns,direct,radial(q,t))
    # Independent sector check for the two compressed BE matrices.
    BE=matmul(B,E)
    def apply(v): return [sum(a*b for a,b in zip(row,v)) for row in BE]
    def radial_project(v):
        return {(a,k):sum(v[idx[a,b]] for b in H if (b!=zero)==bool(k))/F(1 if k==0 else q)
                for a in S for k in range(2)}
    Mplus=[[r,q+r*r],[F(r*r,q),r*r+F(r,q)]]
    Mminus=[[-1,1],[F(1,q),-F(1,q)]]
    tests=0
    for u in [[1]*q]+[[int(j==0)-int(j==k) for j in range(q)] for k in range(1,q)]:
        sector=Mplus if sum(u) else Mminus
        for l in range(2):
            v=[u[S.index(a)]*int((b!=zero)==bool(l)) for a,b in states]
            w=radial_project(apply(v))
            for k in range(2):
                avg=sum(w[a,k] for a in S)/F(q)
                for a,x in zip(S,u):
                    p=avg if sum(u) else w[a,k]-avg
                    assert p==x*sector[k][l]
                    tests+=1
    for Mx in [Mplus,Mminus]:
        assert tr(Mx)!=0 and matmul(Mx,Mx)==scale(Mx,tr(Mx))
    # Test the odd B D0 B D0 B construction against the literal partial involution.
    Jstar=matmul(matmul(matmul(matmul(B,D0),B),D0),B)
    wantJ=[[J[i][j]*int(add(a,b)!=zero) for j in range(m)] for i,(a,b) in enumerate(states)]
    assert Jstar==wantJ
    X=sub(Jstar,B)
    Jzero=scale(sub(matmul(matmul(X,X),X),X),-F(q,r*(r*r-1)))
    want0=sub(J,Jstar)
    assert Jzero==want0
    assert sub(J,B)==A
    # The formal two-stub leaf has exactly M0 radial entries.
    assert all(len(pairs[b])==r+int(b==zero) for b in H)
    return m, tests, len(states)**2


def main():
    vals=[(4,),(2,2),(5,),(6,),(8,),(4,2),(2,2,2),(9,),(3,3)]
    res=[group(x) for x in vals]
    print('literal groups/states/sector entries/wire entries:',len(vals),*(sum(row[i] for row in res) for i in range(3)))
    n=0
    for q in range(3,81):
        C=[[0,q*q],[q-1,(q-1)**2]]
        old=None
        for t in range(q+1):
            M=radial(q,t)
            K=sub(matmul(M,C),matmul(C,M))
            p=poly(q,t)
            assert p>0 and K[0][0]==F(p,q**5)
            if old is not None:
                assert tr(M)-tr(old)==-F((q+1)**3*(2*t-3)+2,q**6)
            old=M; n+=1
    print('radial and consecutive trace checks:',n)
    print('PASS')


if __name__=='__main__': main()

#!/usr/bin/env python3
"""Exact F_3[eps]/(eps^3) 12-dimensional upper-endpoint construction."""
from itertools import product, combinations

# Ring elements use base-3 digits (constant, eps, eps^2).
def digits(a):
    return (a % 3, a // 3 % 3, a // 9 % 3)
def enc(a):
    return sum((x % 3) * 3**i for i, x in enumerate(a))
def add(a,b):
    return enc([x+y for x,y in zip(digits(a),digits(b))])
def neg(a):
    return enc([-x for x in digits(a)])
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    a,b=digits(a),digits(b)
    return enc([sum(a[j]*b[i-j] for j in range(i+1)) for i in range(3)])
def rs(xs):
    z=0
    for x in xs: z=add(z,x)
    return z
def inv(a):
    assert a%3
    return next(b for b in range(27) if mul(a,b)==1)
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def transpose(A): return [list(row) for row in zip(*A)]
def mm(A,B):
    return [[rs(mul(x,y) for x,y in zip(row,col)) for col in transpose(B)] for row in A]
def ma(A,B): return [[add(x,y) for x,y in zip(a,b)] for a,b in zip(A,B)]
def scale(c,A): return [[mul(c,x) for x in row] for row in A]
def mi(A):
    n=len(A); T=[a[:]+b[:] for a,b in zip(A,eye(n))]
    for i in range(n):
        j=next(j for j in range(i,n) if T[j][i]%3)
        T[i],T[j]=T[j],T[i]
        T[i]=[mul(inv(T[i][i]),x) for x in T[i]]
        for j in range(n):
            if i!=j:
                c=T[j][i];T[j]=[sub(x,mul(c,y)) for x,y in zip(T[j],T[i])]
    return [row[n:] for row in T]
def pair(v,w,M):
    return mm([v],mm(M,[[x] for x in w]))[0][0]
def kron(A,B):
    return [[mul(A[i//len(B)][j//len(B[0])],B[i%len(B)][j%len(B[0])]) for j in range(len(A[0])*len(B[0]))] for i in range(len(A)*len(B))]
def rank3(A):
    A=[[x%3 for x in row] for row in A];n=len(A);m=len(A[0]);r=0
    for j in range(m):
        k=next((k for k in range(r,n) if A[k][j]),None)
        if k is None: continue
        A[k],A[r]=A[r],A[k];A[r]=[(x*A[r][j])%3 for x in A[r]]
        for k in range(r+1,n):
            a=A[k][j];A[k]=[(x-a*y)%3 for x,y in zip(A[k],A[r])]
        r+=1
        if r==n: break
    return r
def expand(A):
    return [[digits(mul(A[i//3][j//3],3**(j%3)))[i%3] for j in range(3*len(A[0]))] for i in range(3*len(A))]

def main():
    # The unscaled squares are (1,1,-1,-1-eps^2,-1-eps,-1-eps,-1-eps+eps^2).
    # Multiply all squares by -1 to make the rank-five residue Clifford split.
    eta=[neg(x) for x in [1,1,2,enc([2,0,2]),enc([2,2,0]),enc([2,2,0]),enc([2,2,1])]]
    assert rs(eta)==rs(inv(x) for x in eta)==0
    G=[[eta[i] if i==j else neg(mul(2,add(eta[i],eta[j]))) for j in range(7)] for i in range(7)]
    ids=[0,2,3,4,5];M=[[G[i][j] for j in ids] for i in ids]
    C=mm(mi(M),[[G[i][j] for j in range(7)] for i in ids])
    assert mm(transpose(C),mm(M,C))==G
    # First find an orthogonal residue basis of hyperbolic+line norms, then lift.
    norms=[1,2,1,2,1];basis=[]
    M0=[[x%3 for x in row] for row in M]
    for a in norms:
        v=next(list(v) for v in product(range(3),repeat=5)
               if pair(v,v,M0)%3==a and all(pair(v,w,M0)%3==0 for w in basis))
        basis.append(v)
    lifted=[]
    for v,a in zip(basis,norms):
        for w,b in zip(lifted,norms):
            z=mul(pair(v,w,M),inv(b));v=[sub(x,mul(z,y)) for x,y in zip(v,w)]
        b=mul(a,inv(pair(v,v,M)))
        z=next(z for z in range(27) if z%3==1 and mul(z,z)==b)
        v=[mul(z,x) for x in v];lifted.append(v)
    P=transpose(lifted)
    assert mm(transpose(P),mm(M,P))==[[a if i==j else 0 for j in range(5)] for i,a in enumerate(norms)]
    C=mm(mi(P),C)
    E=[[0,1],[1,0]];F=[[0,1],[2,0]];D=mm(E,F);I=eye(2)
    gamma=[kron(E,I),kron(F,I),kron(D,E),kron(D,F),kron(D,D)]
    Z=[[0]*4 for _ in range(4)]
    for i in range(5):
        assert mm(gamma[i],gamma[i])==scale(norms[i],eye(4))
        for j in range(i): assert ma(mm(gamma[i],gamma[j]),mm(gamma[j],gamma[i]))==Z
    A=[]
    for i in range(7):
        a=Z
        for j in range(5): a=ma(a,scale(C[j][i],gamma[j]))
        assert mm(a,a)==scale(eta[i],eye(4))
        A.append(a)
    ranks=[]
    for i,j in combinations(range(7),2):
        d=ma(A[i],A[j]);assert mm(d,d)==Z
        r=rank3(expand(d));assert r==6,(i,j,r);ranks.append(r)
    d=ma(A[0],A[1]);assert all(x%3==0 for row in d for x in row)
    print('eta digits:',[digits(x) for x in eta])
    print('residue ranks of all 21 pair operators:',[rank3(ma(A[i],A[j])) for i,j in combinations(range(7),2)])
    print('F3 ranks of all 21 pair operators:',ranks)
    print('PASS: 7 invertible maps, 21 square-zero pairs of rank 6 in dimension 12')

if __name__=='__main__':main()

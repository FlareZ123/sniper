"""Exact rank-two Kaczmarz Kac terminal imbalance laws (standard library)."""
from fractions import Fraction as Q

def birth(k):
    B = [[Q(0) for _ in range(k+2)] for _ in range(k+1)]
    for x in range(k+1):
        B[x][x] = Q(x,k)
        B[x][x+1] = Q(k-x,k)
    return B

def death(k):
    D = [[Q(0) for _ in range(k)] for _ in range(k+1)]
    for x in range(k+1):
        if x: D[x][x-1] = Q(x,k)
        if x<k: D[x][x] = Q(k-x,k)
    return D

def mm(A,B):
    return [[sum((a*b for a,b in zip(row,col)),Q(0)) for col in zip(*B)] for row in A]

def solve(A,B):
    """Solve AX=B over Q by Gauss-Jordan elimination."""
    n=len(A)
    C=[a[:]+b[:] for a,b in zip(A,B)]
    for j in range(n):
        p=next(i for i in range(j,n) if C[i][j])
        C[j],C[p]=C[p],C[j]
        v=C[j][j]
        C[j]=[x/v for x in C[j]]
        for i in range(n):
            if i==j: continue
            v=C[i][j]
            if v: C[i]=[x-v*y for x,y in zip(C[i],C[j])]
    return [c[n:] for c in C]

def laws(nmax):
    """Law of x (original-axis count) at first hitting m, conditional on survival."""
    H=birth(1)
    law=[Q(0),Q(1)]
    yield 1,law
    law=mm([law],H)[0]
    yield 2,law
    for k in range(2,nmax):
        p,q=Q(k+1,2*k),Q(k-1,2*k)
        M=mm(death(k),H)
        A=[[Q(i==j)-q*M[i][j] for j in range(k+1)] for i in range(k+1)]
        H=solve(A,[[p*b for b in row] for row in birth(k)])
        assert all(sum(row)==1 and min(row)>=0 for row in H)
        law=mm([law],H)[0]
        yield k+1,law

def A_sequence(nmax):
    A=[Q(0),Q(1)]
    for n in range(1,nmax): A.append((2+Q(4,n))*A[n]-A[n-1])
    return A

def check(nmax=14):
    A=A_sequence(nmax)
    for m,law in laws(nmax):
        if m==1: continue
        assert sum(law)==1 and min(law)>=0
        assert law==law[::-1] and law[0]==law[-1]==0
        moment=sum(p*(2*x-m)**2 for x,p in enumerate(law))
        formula=Q(0) if m==2 else Q(m+1,4)+Q(m-2,4)*A[m-3]/A[m-2]
        assert moment==formula,(m,moment,formula)
        print(m, 'variance', moment, 'law', law if m<=6 else '(omitted)')
    print('PASS through',nmax)
if __name__=='__main__':
    check()

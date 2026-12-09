#!/usr/bin/env python3
"""Coefficient recurrence for differentiating permutations.
Requires the sibling check_interval_boundary_agent8.py; no external packages.
"""
from math import factorial as fac
from itertools import permutations
from check_interval_boundary_agent8 import EX, PGL, conjugate, predicted, standardize

def rho(L):
    return (-1)**(L*(L-1)//2)

def count_arrays(M):
    flags=((0,0),(0,1),(1,0),(1,1))
    F={f:[0]*(M+1) for f in flags}
    T={f:[0]*(M+1) for f in flags}
    D={f:[0]*(M+1) for f in flags}
    for L in range(1,M+1):
        s=L+1
        for a,b in flags:
            F[a,b][L]=fac(s-a-b)
            o=(s+1)//2-a-(b if s%2 else 0)
            e=s//2-(b if s%2==0 else 0)
            T[a,b][L]=fac(o)*fac(e)
            D[a,b][L]=int(max(o,e)<=1)
            if (a,b)==(0,0) and s%2==0:
                T[a,b][L]+=fac(s//2)**2
                D[a,b][L]+=((-1)**(s//2+1))*int(s//2<=1)
    def indecomp(F,signed=False):
        I={f:[0]*(M+1) for f in flags}
        for L in range(1,M+1):
            for a,b in flags:
                c=sum(I[a,1][h]*F[1,b][L-h] for h in range(1,L))
                k=(1+rho(L) if signed else 2) if (a,b)==(0,0) else 1
                I[a,b][L]=F[a,b][L]-k*c
        return I
    I=indecomp(F)
    IT=indecomp(T)
    ID=indecomp(D,True)
    E={f:[0]*(M+1) for f in flags}
    for f in flags:
        for L in range(1,M+1):
            a,b=f
            bad=(IT[f][L]-ID[f][L])//2
            assert (IT[f][L]-ID[f][L])%2==0
            cyclic=(L if not (a or b) else 1 if a+b==1 else 0) if L>=3 and L%4!=3 else 0
            proj=12 if L==6 and f==(0,0) else 0
            E[f][L]=I[f][L]-bad-cyclic-proj
            assert E[f][L]>=0
    # E global = E00 + E01 * seq E11 * E10
    R=[0]*(M+1) # seq E11 * E10
    for L in range(1,M+1):
        R[L]=E[1,0][L]+sum(E[1,1][h]*R[L-h] for h in range(1,L))
    G=[0]*(M+1)
    for L in range(1,M+1):
        G[L]=E[0,0][L]+sum(E[0,1][h]*R[L-h] for h in range(1,L))
    return F,T,D,I,IT,ID,E,G

def projective_census():
    result={k:[0,0] for k in EX}
    for w in permutations(range(7)):
        ints=sorted((min(a,b),max(a,b)-1) for a,b in zip(w,w[1:]) if abs(a-b)>1)
        if len(ints)!=2:
            continue
        (a,b),(c,d)=ints
        if not (a==0 and d==5 and a<c<=b<d):
            continue
        key=(b-a+1,d-c+1,b-c+1)
        if key not in EX:
            continue
        good=conjugate(EX[key],standardize(w[:-1])) in PGL
        result[key][int(good)]+=1
        if not good:
            assert w[0]!=0 and w[-1]!=6
    assert all(v==[4,2] for v in result.values())
    return result

def boundary_literal(n):
    count=0
    for w in permutations(range(n)):
        ints=tuple((min(a,b),max(a,b)-1) for a,b in zip(w,w[1:]) if abs(a-b)>1)
        count+=not predicted(standardize(w[:-1]),ints)
    return count

def interior_counts(N,d):
    assert d>=2
    # B is the OGF for indecomposable non-singletons.
    indecomp=[0]*(N+1)
    for n in range(1,N+1):
        indecomp[n]=fac(n)-sum(indecomp[k]*fac(n-k) for k in range(1,n))
    B=indecomp[:]
    B[1]=0
    def conv(X,Y):
        return [sum(X[k]*Y[n-k] for k in range(n+1)) for n in range(N+1)]
    H=[int(n<d) for n in range(N+1)]
    J=[int(n<=d) for n in range(N+1)]
    K=conv(H,B)
    R=[0]*(N+1)
    R[0]=1
    for n in range(1,N+1):
        R[n]=sum(K[k]*R[n-k] for k in range(1,n+1))
    A=conv(conv(conv(J,J),B),R)
    A=[v+int(n<=d+1) for n,v in enumerate(A)]
    return [None if n<d+3 else n-1+fac(n)-A[n] for n in range(N+1)]

def interior_literal(n,d):
    count=0
    for w in permutations(range(n)):
        circ=all((a-b)%n==1 for a,b in zip(w,w[1:]))
        desc=[]
        for x in range(1,n-1):
            pos=w.index(x)
            desc.append(all(v>x for v in w[:pos]) and all(v<x for v in w[pos+1:]))
        band=any(all(desc[j:j+d]) for j in range(len(desc)-d+1))
        count+=circ or band
    return count

if __name__=="__main__":
    print("projective census:",projective_census())
    *_,G=count_arrays(30)
    for n in range(2,13):
        v=fac(n)-G[n-1]
        if n<=9:
            assert v==boundary_literal(n)
        print("boundary",n,v)
    for d in range(2,6):
        vals=interior_counts(12,d)
        for n in range(d+3,8):
            assert vals[n]==interior_literal(n,d),(n,d,vals[n])
    print("PASS interior coefficient checks")

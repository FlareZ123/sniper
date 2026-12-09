#!/usr/bin/env python3
"""Exact bounded certificate after degree-directed endpoint selection.

Checks positivity of AS at each real root of q by the characteristic polynomial
of multiplication by AS in Q[y]/(q). Independent of the trace-form PSD method.
"""
from itertools import product

def add(*ps):
    return tuple(sum(p[i] if i<len(p) else 0 for p in ps) for i in range(max(map(len,ps))))

def scale(p,c):return tuple(c*a for a in p)

def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return tuple(r)

def mm(A,B):return [[sum(A[i][k]*B[k][j] for k in range(3)) for j in range(3)] for i in range(3)]

def evalmat(p,C):
    M=[[0]*3 for _ in range(3)]
    for a in reversed(p):
        M=mm(M,C)
        for i in range(3):M[i][i]+=a
    return M

def es(M):
    a,b,c=M[0];d,e,f=M[1];g,h,i=M[2]
    return a+e+i,a*e-b*d+a*i-c*g+e*i-f*h,a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def main():
    # If some outside degree is 0 or 1, use its partner; if any degree is
    # >=4, use its partner. Otherwise all are 2 or 3. Use degree 3 if present.
    degree_tuples=[(2,2,2)]+[(3,b,c) for b,c in product((2,3),repeat=2)]
    cases=corners=unique=0
    for da,db,dc in degree_tuples:
        a,b,c=(-da,1),(-db,1),(-dc,1);y=(0,1)
        A=add(mul(b,c),scale(y,-1))
        for t in range(1,min(da,db)+1):
            for s in range(1,min(da,dc)+1):
                for w in range(max(0,t+s-da),min(t,s)+1):
                    if (t,s,w)==(1,1,1):continue
                    cases+=1
                    B=add(mul(a,c),(-s,)); Cp=add(mul(a,b),(-t,))
                    q=add(mul(a,A),scale(c,-t),scale(b,-s),(-w,))
                    assert q[-1]==1 and len(q)==4
                    C=[[0,0,-q[0]],[1,0,-q[1]],[0,1,-q[2]]]
                    opts=list(product((0,t-w),(0,s-w),(0,w)))
                    unique+=len(set(opts))
                    for i,j,m in opts:
                        S=add(mul(y,A),scale(add(B,c),i),scale(add(Cp,b),j),scale(add(B,Cp,a,b,c,(3,)),m))
                        M=evalmat(mul(A,S),C)
                        E=es(M)
                        assert min(E)>=0,(da,db,dc,t,s,w,i,j,m,E)
                        corners+=1
    print('degree tuples',len(degree_tuples),'parameter tuples',cases,'box corners',corners,'distinct within boxes',unique)
    print('All characteristic-polynomial coefficients nonnegative.')

if __name__=='__main__':main()

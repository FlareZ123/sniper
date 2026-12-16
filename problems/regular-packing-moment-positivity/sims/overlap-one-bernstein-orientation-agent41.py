#!/usr/bin/env python3
"""Exact polynomial replay of the oriented Bernstein tangent and tail witnesses."""
from fractions import Fraction as Q
from math import comb, factorial
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
spec=spec_from_file_location('poly', Path(__file__).with_name('overlap-one-complete-bernstein-agent41.py'))
P=module_from_spec(spec); spec.loader.exec_module(P)
poly, scale, mul, psum, transform = (getattr(P,s) for s in ('poly','scale','mul','psum','transform'))

def choose_linear(const, slope, k):
    p=poly(1)
    for i in range(k):
        p=scale(mul(p,poly(const-i,slope)),Q(1,i+1))
    return p

def moments(a,b,N):
    H=[poly(1)]
    for k in range(1,b*N+1):
        H.append(scale(mul(H[-1],poly(k-1,1)),Q(1,k)))
    F=[poly(1)]; A=[poly(1)]
    for j in range(1,N+1):
        V=[mul(choose_linear(j*(a+b)-h-b+a,j,a),F[h]) for h in range(len(F))]
        F=[scale(psum(mul(V[h],H[h+b-k]) for h in range(max(0,k-b),len(V))),comb(k+b,b))
           for k in range(j*b+1)]
        A.append(psum(F))
    return A

def nums(a,b,A):
    return [poly(0)]+[scale(mul(choose_linear(a*n+a,n,a),A[n-1]),n**b)
                      for n in range(1,len(A))]

def product(xs):
    p=poly(1)
    for x in xs:p=mul(p,x)
    return p

def diff_numerator(A,B,i,k):
    return psum(scale(mul(B[i+j],product(A[i+l] for l in range(k+1) if l!=j)),
                      (-1)**(j+1)*comb(k,j)) for j in range(k+1))

def main():
    checks=0
    for a in range(1,5):
        for b in range(1,5):
            A=moments(a,b,5);B=nums(a,b,A)
            for n in range(1,6):
                assert len(A[n])-len(B[n])==b
                assert B[n][-1]/A[n][-1]==factorial(b)
                correction=(B[n][-2]/B[n][-1] if len(B[n])>1 else 0)-A[n][-2]/A[n][-1]
                H2=sum((Q(1,j*j) for j in range(1,n+1)),Q(0))
                expected=-(b*b+2*a*b-a*b*H2+Q(b*(b+1)-2*a*b,2*n))
                assert correction==expected,(a,b,n,correction,expected)
                checks+=1
    print('Exact leading coefficient identities',checks)
    for a,b,i,k,l in [(2,1,1,2,22),(2,1,1,3,16),(2,1,1,4,15),(3,1,1,1,7)]:
        A=moments(a,b,i+k);B=nums(a,b,A);D=diff_numerator(A,B,i,k);T=transform(D,l,None)
        assert T[-1]<0 and all(v<=0 for v in T)
        print('Tail certificate',a,b,i,k,l,'degree',len(D)-1,'negative',sum(v<0 for v in T),'zero',sum(v==0 for v in T))
    for b,k,target in [(2,4,Q(-1,315)),(3,3,Q(-1,77)),(4,2,Q(-13,3465))]:
        vals=[Q(0)]+[Q(n**b,comb(b*n+b,b)) for n in range(1,k+1)]
        assert sum((-1)**(j+1)*comb(k,j)*vals[j] for j in range(k+1))==target
    print('Zero-gap witnesses PASS')

if __name__=='__main__':main()

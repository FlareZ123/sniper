#!/usr/bin/env python3
"""Exact coefficient diagnostics for the a=1 theorem, not proof premises."""
from qnar_search68 import poly
import sys

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):out[i+j]+=x*y
    return out

def quo(a,b):
    assert b[0]==1 and len(a)>=len(b)
    a=a[:];q=[]
    for i in range(len(a)-len(b)+1):
        v=a[i];q.append(v)
        for j,y in enumerate(b):a[i+j]-=v*y
    assert not any(a)
    return q

def add(a,b):
    L=max(len(a),len(b));return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(L)]
def sub(a,b):return add(a,[-x for x in b])
def qi(n):return [1]*n

def verify(m,b):
    C=poly(m,0,b+1);G=quo(C,qi(m+1));T=mul(G,qi(2));eps=int((m+2)%3==0)
    Q=quo(mul(T,qi(3) if eps else [1]),qi(m+2));assert min(G)>=0 and min(Q)>=0
    A=mul(qi(b+1),qi(m+b+1));B=mul(qi(b),qi(m+b))
    E=quo(mul(A,B),mul(mul(qi(2),qi(2)),qi(3) if eps else [1]));assert min(E)>=0
    J=mul(mul(G,Q),E);assert min(J)>=0
    P=mul(mul(mul(G,G),A),sub(A,B));R=mul(J,sub(mul(qi(2),qi(m+2)),qi(m+1)))
    F1=poly(m,1,b);F2=poly(m,2,b-1)
    assert add(P,R)==sub(mul(F1,F1),mul(C,F2))
    assert min(add(P,R))>=0

if __name__=='__main__':
    M=int(sys.argv[1]) if len(sys.argv)>1 else 12;B=int(sys.argv[2]) if len(sys.argv)>2 else 35
    count=0
    for m in range(M+1):
        for b in range(1,B+1):verify(m,b);count+=1
    print('PASS exact split, quotient and literal defect',count,'cases, m<=',M,'b<=',B)

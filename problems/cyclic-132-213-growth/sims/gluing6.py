"""Finite diagnostics for the balanced-product gluing and parity injection."""
from collections import defaultdict
from itertools import product

def comps(n):
    if n==0:yield ()
    for i in range(1,n+1):
        for p in comps(n-i): yield (i,)+p

def encode(p):
    n=sum(p);s=n;out=[]
    for a in p:s-=a;out.extend(range(s,s+a))
    return out

def cyclic(p):
    f=encode(p);x=0
    for i in range(1,len(f)+1):
        x=f[x]
        if x==0:return i==len(f)
    raise AssertionError(p)

def gluing(P,Q,R,S):
    assert Q[-1]==S[-1]==1 and sum(P)==sum(Q) and sum(R)==sum(S)
    left=P[::-1]+R
    # V1^rev = Q; V2 = reverse(S). Merge seam singleton blocks.
    v=Q[:-1]+(2,)+S[::-1][1:]
    return left,v[::-1]

def unglue(A,B,m):
    i=0;s=0
    while s<m:s+=A[i];i+=1
    assert s==m
    P=A[:i][::-1];R=A[i:]
    V=B[::-1];s=0;j=0
    while s<m-1:s+=V[j];j+=1
    assert s==m-1 and V[j]==2
    Q=V[:j]+(1,);S=((1,)+V[j+1:])[::-1]
    return P,Q,R,S

def odd(P,Q):
    assert Q[-1]==1
    return P[::-1]+(2,)+Q[::-1][1:]

def check(maxhalf=7):
    E={};ct=0;od=0
    for m in range(1,maxhalf+1):
        X=list(comps(m));E[m]=[(P,Q) for P,Q in product(X,repeat=2) if Q[-1]==1 and cyclic(P+Q)]
        seen=set()
        for P,Q in E[m]:
            v=odd(P,Q);assert sum(v)==2*m+1 and cyclic(v) and v not in seen;seen.add(v);od+=1
        print(m,len(E[m]))
    for m,n in product(E,repeat=2):
        seen=set()
        for (P,Q),(R,S) in product(E[m],E[n]):
            A,B=gluing(P,Q,R,S)
            assert sum(A)==sum(B)==m+n and cyclic(A+B)
            assert unglue(A,B,m)==(P,Q,R,S)
            assert (A,B) not in seen;seen.add((A,B));ct+=1
    print('PASS gluing',ct,'parity',od)
if __name__=='__main__':check()

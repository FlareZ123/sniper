"""Exact rank-six lower bound via a quotient-line certificate over F_17.
If a support split A+B=M had ranks <=4 over R, they would also have
ranks <=4 modulo 17; exact rank(M)=rank_17(M)=6. Sylvester then gives
row or column containment, or one-dimensional quotient on each side.
Enumerate all such cases deterministically. No external dependencies.
"""
from fractions import Fraction
from collections import defaultdict
from itertools import product
M=tuple(tuple(map(int,s)) for s in (
 '1011100000','1010010000','1001001010','0101100010','0110010100',
 '0100010010','0101001110','0010110101','0000110011','0000011111'))
p=17

def rank_q(A):
    B=[list(map(Fraction,x)) for x in A];r=0
    for j in range(len(B[0])):
        k=next((k for k in range(r,len(B)) if B[k][j]),None)
        if k is None:continue
        B[r],B[k]=B[k],B[r];v=B[r][j];B[r]=[x/v for x in B[r]]
        for k in range(r+1,len(B)):
            v=B[k][j]
            if v:B[k]=[x-v*y for x,y in zip(B[k],B[r])]
        r+=1
    return r

def red(v,B):
    v=list(v)
    for i,b in B:
        c=v[i]
        if c:v=[(x-c*y)%p for x,y in zip(v,b)]
    return tuple(v)

def add(v,B):
    v=red(v,B)
    j=next((j for j,x in enumerate(v) if x),None)
    if j is None:return B
    w=pow(v[j],-1,p);v=tuple(x*w%p for x in v)
    return tuple(sorted(B+((j,v),)))

def span(A):
    B=()
    for v in A:B=add(v,B)
    return B

def subvectors(v):
    return product(*(range(x+1) for x in v))

def line(v):
    a=next((x for x in v if x),None)
    if a is None:return None
    t=pow(a,-1,p)
    return tuple(x*t%p for x in v)

def options(A):
    B=span(A);assert len(B)==6
    zero=[[] for _ in A];other=defaultdict(list)
    for i,v in enumerate(A):
        for u in subvectors(v):
            q=line(red(u,B))
            if q is None:zero[i].append(u)
            else:other[q].append((i,u))
    return zero,other

visits=0

def possible(A,opts):
    order=sorted(range(len(A)),key=lambda i:len(opts[i]))
    def visit(k,U,V):
        global visits
        visits+=1
        if k==len(order):return True
        i=order[k]
        for u in opts[i]:
            v=tuple(a-b for a,b in zip(A[i],u))
            X=add(u,U)
            if len(X)>4:continue
            Y=add(v,V)
            if len(Y)<=4 and visit(k+1,X,Y):return True
        return False
    return visit(0,(),())

def main():
    assert rank_q(M)==6 and len(span(M))==6
    N=tuple(zip(*M))
    Z,L=options(M);Zt,Lt=options(N)
    print('ones',sum(map(sum,M)),'rank',rank_q(M))
    print('contained row option counts',list(map(len,Z)))
    print('contained column option counts',list(map(len,Zt)))
    print('nonzero row quotient lines',len(L),'column lines',len(Lt))
    assert list(map(len,Z))==[2]*10
    assert list(map(len,Zt))==[2,2,2,2,2,4,2,2,4,2]
    assert len(L)==25 and len(Lt)==33
    assert not possible(M,Z)
    assert not possible(N,Zt)
    for q,S in L.items():
        C=[list(x) for x in Z]
        for i,u in S:C[i].append(u)
        assert not possible(M,C),q
    assert visits==15441
    print('PASS no rank-four pair; DFS nodes',visits)

if __name__=='__main__':main()

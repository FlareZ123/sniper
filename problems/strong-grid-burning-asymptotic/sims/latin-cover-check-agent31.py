"""Finite exact sanity checks for sorted cyclic square covers and the double-reflection lemma.
The manuscript proofs are analytic and do not depend on these checks.
"""
from itertools import combinations_with_replacement

def boxes(a):
    n=len(a)
    A=[0]
    for s in a+a: A.append(A[-1]+s)
    return [(A[i+j]-A[j],A[i+j+1]-A[j],A[i+j]-A[i],A[i+j+1]-A[i],a[(i+j)%n]) for i in range(n) for j in range(n)]

def check(a):
    C=sum(a); B=boxes(a)
    X=sorted({0,C}|{u for b in B for u in b[:2]}); Y=sorted({0,C}|{u for b in B for u in b[2:4]})
    for x,x2 in zip(X,X[1:]):
        for y,y2 in zip(Y,Y[1:]):
            assert any(2*l<=x+x2<=2*r and 2*b<=y+y2<=2*t for l,r,b,t,_ in B),(a,x,y)

def reflect_check(a):
    C=sum(a)
    # normalized width 2, threshold C/4=1/2, max size <=C/2=1
    if 2*max(a)>C or 4*min(a)>=C:return
    small=[b for b in boxes(a) if b[-1]==a[0]]
    for l,r,b,t,_ in small:
        for l2,r2,b2,t2,_ in small:
            assert r<C-r2 or l>C-l2 or t<C-t2 or b>C-b2,(a,(l,r,b,t),(l2,r2,b2,t2))

if __name__=='__main__':
    n=0
    for k in range(1,8):
        for a in combinations_with_replacement(range(1,8),k):
            check(a); n+=1
    m=0
    for a in combinations_with_replacement(range(1,51),3):
        reflect_check(a); m+=1
    print('cyclic square covers:',n,'triple reflection inputs:',m)

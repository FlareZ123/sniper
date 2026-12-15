#!/usr/bin/env python3
"""Exact replay of all-even block 2-adic obstructions; no numerical eigenvalues."""
from itertools import product
from random import Random
from math import prod
def mul(A,B):
    n=len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def charpoly(Q):
    n=len(Q); C=[[int(i==j) for j in range(n)] for i in range(n)]; c=[1]
    for k in range(1,n+1):
        C=mul(Q,C)
        z=-sum(C[i][i] for i in range(n))
        assert z%k==0
        z//=k; c.append(z)
        for i in range(n): C[i][i]+=z
    return c
def quotient(a,b):
    m=len(a)
    return [[2*a[j]-int(i==j) for j in range(m)]+[(1 if j>=i else 2)*b[j] for j in range(m)] for i in range(m)]+[[(1 if i>=j else 2)*a[j] for j in range(m)]+list(b) for i in range(m)]
def ev(p,x):
    z=0
    for c in p:z=z*x+c
    return z
def transform(p,k,l,den):
    a=[0]
    for c in p:
        a=[0]+a
        for i in range(len(a)-1):
            a[i]+=k*a[i+1]
            a[i+1]*=l
        a[-1]+=c
    while len(a)>1 and a[0]==0:a=a[1:]
    assert all(c%den==0 for c in a), (p,k,l,den,a)
    return [c//den%2 for c in a]
def trim(p):
    i=0
    while i<len(p)-1 and p[i]==0:i+=1
    return p[i:]
def add(a,b):
    n=max(len(a),len(b));a=[0]*(n-len(a))+a;b=[0]*(n-len(b))+b
    return trim([x^y for x,y in zip(a,b)])
def K(n):return [[(min(i,j)+1)%2 for j in range(n)] for i in range(n)]
def cancel(word):
    s=[]
    for x in word:
        if s and s[-1]==x:s.pop()
        elif s or x:s.append(x)
    return s
def H(A,B):
    m=len(A)
    return [[(1+sum(B[max(i,j):]))*A[j]%2 for j in range(m)] for i in range(m)]
def word(A,B):
    return [(1+sum(B[i:]))%2 for i in range(len(A)-1,-1,-1) if A[i]%2]
def val(x):
    if not x:return 10000
    x=abs(x);return (x&-x).bit_length()-1
def check_pair(A,B):
    m=len(A);a=[2*x for x in A];b=[2*x for x in B];p=charpoly(quotient(a,b))
    assert abs(p[-1])==abs(a[0]-1)*prod(a[1:])*prod(b)
    assert abs(ev(p,-1))==prod(a)*prod(b[:-1])*(b[-1]+2)
    g=trim(transform(p,2,0,2**m))
    assert g==[1,sum(B)%2]+[0]*(m-1),(A,B,p,g)
    g=trim(transform(p,4,-1,4**m))
    expected=[x%2 for x in charpoly(H(A,B))]
    assert g==expected,(A,B,p,g,expected)
    t=len(cancel(word(A,B)))
    reduced=([x%2 for x in charpoly(K(t))] if t else [1])+[0]*(m-t)
    assert expected==reduced,(A,B,word(A,B),t,expected,reduced)
def main():
    total=0
    for m in range(1,6):
        for v in product((1,2),repeat=2*m):
            check_pair(v[:m],v[m:]);total+=1
    rng=Random(620415)
    for m in range(6,11):
        for _ in range(40):
            check_pair([rng.randrange(1,15) for i in range(m)],[rng.randrange(1,15) for i in range(m)]);total+=1
    print('exact quotient and two rescaled polynomial identities:',total)
    nword=0
    for n in range(9):
        for w in product((0,1),repeat=n):
            if not n:continue
            M=[[w[min(i,j)] for j in range(n)] for i in range(n)]
            l=len(cancel(w));p=[c%2 for c in charpoly(M)]
            q=([c%2 for c in charpoly(K(l))] if l else [1])+[0]*(n-l)
            assert p==q,(w,p,q);nword+=1
    q0=[1];q1=[1,0]
    for n in range(2,257):
        q0,q1=q1,add(q1+[0],q0)
        p=add(q1,q0)
        r=[1]
        for _ in range(n):r=add(r+[0],r)
        assert p!=r,(n,p,r)
        if n<=12:
            assert p==list(reversed([c%2 for c in charpoly(K(n))]))
    print('word reduction cases:',nword,'and nonsplitting path polynomials through 256')
    cnt=[0,0,0]
    for a,b,c,d in product(range(2,34,2),repeat=4):
        if b%4==c%4==d%4==2:
            i=0
        elif b%4==d%4==2 and c%8==4 and (b+d)%8==4:
            i=1
        elif a%4==b%4==c%4==2 and d%4==0:
            i=2
        else:continue
        p=charpoly(quotient([a,c],[b,d]))
        if i in (0,1):w,s=val(p[-1]),val(p[-2])
        else:
            w=val(ev(p,-1));s=val(ev([p[j]*(4-j) for j in range(4)],-1))
        assert 2*s==w or (2*s>w and w%2),(a,b,c,d,p,w,s)
        cnt[i]+=1
    print('four-block valuation exclusions:',cnt)
if __name__=='__main__':main()

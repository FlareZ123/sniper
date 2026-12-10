"""Exact first-return inequalities for a phase-functional bb code.
All rows are integer, with denominator cleared. Gap laws may depend on the
previous gap's category; no floating spectral-radius computation is used.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product
import numpy as np


def info(w):
    z=w.split('a')
    return len(z)-1,len(z[0]),tuple(map(len,z[1:-1])),len(z[-1])


def matrices(words, S, law, category, d=5):
    """Integer matrices scaled by D**d, state (previous trailing b count,h)."""
    H=len(law); D=sum(law[0]); assert D>0 and all(sum(p)==D for p in law)
    assert all(p>=0 for row in law for p in row)
    assert all(0<=category(g)<H for g in range(max(map(len,law))))
    assert all(len(p)==len(law[0]) for p in law)
    n=(S+1)*H;G=len(law[0]);out=[]
    # Exact suffix mass by initial memory h, minimum gap t, final memory j.
    tail={}
    for h in range(H):
        for t in range(2*S+1):
            v=[0]*H
            for g in range(t,G,2):v[category(g)]+=law[h][g]
            tail[h,t]=v
    for w in words:
        a,l,g,r=info(w); assert 1<=a<=d and 0<=l<=S and 0<=r<=S
        M=np.zeros((n,n),dtype=object)
        for prev in range(S+1):
            for h in range(H):
                for h0,m in enumerate(tail[h,prev+l]):
                    if not m:continue
                    k=h0
                    for t in g:
                        if t>=G:m=0;break
                        m*=law[k][t];k=category(t)
                    M[prev*H+h,r*H+k]+=m*D**(d-a)
        out.append(M)
    return out,D**d


def return_vector(A,D,L=3):
    """All first returns of at most L positive codeword transitions.
    Use scaled integer diagonal of powers and exact renewal subtraction.
    Return vector in units D**L.
    """
    assert L>=1
    p=[None];f=[None];M=A.copy()
    for k in range(1,L+1):
        z=np.diag(M).copy();p.append(z)
        for j in range(1,k):z=z-f[j]*p[k-j]
        assert all(v>=0 for v in z)
        f.append(z)
        if k<L:M=M@A
    return sum((f[k]*D**(L-k) for k in range(1,L+1)),np.zeros(A.shape[0],dtype=object))


def laws(S):
    # Laws are deliberately small integer rational distributions. All other
    # gaps have probability zero. Even/odd and zero/nonzero memories differ.
    G=2*S+3
    def law(v):return tuple(v[:G])+tuple([0]*max(0,G-len(v)))
    templates=[
        ([20,7,3,1,1],[14,12,4,1,1]),
        ([14,12,4,1,1],[20,7,3,1,1]),
        ([16,8,4,2,1,1],[8,16,4,2,1,1]),
        ([8,16,4,2,1,1],[16,8,4,2,1,1]),
        ([8,8,8,4,2,1,1],[16,4,4,4,2,1,1]),
        ([16,4,4,4,2,1,1],[8,8,8,4,2,1,1]),
    ]
    for i,(p,q) in enumerate(templates):
        for kind in (0,1):
            yield (i,kind),(law(p),law(q)),((lambda g:g%2) if kind==0 else (lambda g:int(g!=0)))


def rows(F,V,S,L=3,price=10**8,lawset=None):
    """Necessary rows for selected candidate indicators. Exact floor scaling.
    Fixed words and V are positive-a; b^2 marker is implicit.
    """
    for ident,law,category in (laws(S) if lawset is None else lawset):
        M,D=matrices(F+V,S,law,category);n=(S+1)*len(law)
        A=sum(M[:len(F)],np.zeros((n,n),dtype=object));den=D**L
        b=return_vector(A,D,L);C=[return_vector(A+m,D,L)-b for m in M[len(F):]]
        assert all(all(v>=0 for v in c) for c in C)
        for s in range(n):
            rhs=(den-int(b[s]))*price//den
            c=[int(v[s])*price//den for v in C]
            if rhs<0 or sum(c)>rhs:
                yield c,rhs,(ident,L,s)


def row_functional(W):
    """Independent exact graph for a finite row-functional word family."""
    I=[info(w)[1:] for w in W];seen=set();todo=[]
    def push(g,r,h,s):
        n=0
        while n<min(len(g),len(h)) and g[n]==h[n]:n+=1
        if n<min(len(g),len(h)):return True
        if len(g)==len(h):return False
        if len(g)<len(h):z=(h[n]-r,h[n+1:],s)
        else:z=(g[n]-s,g[n+1:],r)
        if z[0]>=0 and z not in seen:seen.add(z);todo.append(z)
        return True
    for i,(l,g,r) in enumerate(I):
        for k,h,s in I[i+1:]:
            if (l-k)%2==0 and not push(g,r,h,s):return False
    while todo:
        d,g,r=todo.pop()
        for l,h,s in I:
            if d>=l and (d-l)%2==0 and not push(g,r,h,s):return False
    return True


def selftest():
    import random
    random.seed(42022312);S=3
    V=[''.join(w) for k in range(2,7) for w in product('ab',repeat=k) if 1<=w.count('a')<=5 and 1<=w.count('b')<=S]
    count=0
    for _ in range(160):
        random.shuffle(V);W=[]
        for w in V[:30]:
            if row_functional(W+[w]):W.append(w)
        F=W[:len(W)//2];U=W[len(W)//2:]
        for c,b,key in rows(F,U,S):
            assert sum(c)<=b,(W,key,sum(c),b)
            count+=1
    # Compare exact first-return renewal subtraction with explicit path DP.
    for _ in range(100):
        n=4;A=np.array([[random.randrange(5) for j in range(n)] for i in range(n)],dtype=object);D=16;L=4
        z=return_vector(A,D,L)
        for s in range(n):
            v=[0]*n;v[s]=1;ans=0
            for k in range(1,L+1):
                q=[sum(v[i]*A[i,j] for i in range(n)) for j in range(n)]
                ans+=q[s]*D**(L-k);q[s]=0;v=q
            assert ans==z[s]
    print('PASS 160 phase-functional code samples and 400 first-return recurrence comparisons; emitted active rows',count)

if __name__=='__main__':selftest()

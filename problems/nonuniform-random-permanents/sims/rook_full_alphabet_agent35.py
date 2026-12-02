"""Exact arrowhead construction and independent matching-DP checks."""
from itertools import product
from functools import lru_cache
from rook_one_row_agent35 import Field

def construct(F,P):
    n=len(P)-1; assert P[-1]==1 and n<=F.q
    add,mul,neg=F.add,F.mul,F.neg
    def pmul(A,B):
        C=[0]*(len(A)+len(B)-1)
        for i,x in enumerate(A):
            for j,y in enumerate(B):C[i+j]=add(C[i+j],mul(x,y))
        return C
    def ev(A,x):
        y=0
        for a in reversed(A):y=add(a,mul(x,y))
        return y
    a=list(range(1,n)); g=[1]
    for x in a:g=pmul(g,[x,1])
    c=mul(P[0],F.inv(g[0])); B=pmul([c,1],g)
    Q=[add(x,neg(y)) for x,y in zip(P,B)];assert Q[0]==Q[-1]==0;Q=Q[1:-1]
    w=[]
    for i,x in enumerate(a):
        d=1
        for j,y in enumerate(a):
            if i!=j:d=mul(d,add(y,neg(x)))
        w.append(mul(ev(Q,neg(x)),F.inv(d)))
    A=[[int(i==j)*a[i] for j in range(n-1)]+[0] for i in range(n-1)]
    A.append(w+[c]);return A

def rook(F,A):
    n=len(A)
    @lru_cache(None)
    def go(i,mask):
        if i==n:return tuple(int(j==n-mask.bit_count()) for j in range(n+1))
        V=list(go(i+1,mask))
        for j,w in enumerate(A[i]):
            if w and not(mask>>j&1):
                V=[F.add(x,F.mul(w,y)) for x,y in zip(V,go(i+1,mask|1<<j))]
        return tuple(V)
    return go(0,0)

if __name__=='__main__':
    total=0
    for p,mod in [(2,[0]),(2,[1,1]),(3,[0]),(3,[1,0]),(5,[0])]:
        F=Field(p,mod);count=0
        for n in range(1,p+1):
            for coeff in product(range(F.q),repeat=n):
                P=coeff+(1,);A=construct(F,P);assert rook(F,A)==P;count+=1
        for P in product(range(F.q),repeat=p):
            V=[]
            for x in P:V.append(F.add(x,F.neg(V[-1])) if V else x)
            A=construct(F,tuple(V)+(1,));A=[row+[0] for row in A]+[[0]*p+[1]]
            assert rook(F,A)[:p]==P;count+=1
        print(F.q,count,'PASS');total+=count
    print('total complete target checks',total)

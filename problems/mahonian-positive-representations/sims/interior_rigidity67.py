#!/usr/bin/env python3
"""Exact certificates for interior-insertion rigidity (stdlib only)."""
from itertools import permutations

def typ(a,b,c):
    r=(a>b)+(a>c);s=(b>a)+(b>c)
    return 2*r+s-(s>r)

def features(w):
    n=len(w);f=[0]*62
    def add(o,i,j,k):f[o+typ(w[i],w[j],w[k])]+=1
    add(0,0,1,2);add(6,n-3,n-2,n-1)
    for i in range(1,n-3):add(12,i,i+1,i+2)
    for i in range(1,n-1):add(18,0,i,n-1)
    for i in range(2,n):add(24,0,1,i);add(30,0,i-1,i)
    for i in range(n-2):add(36,i,n-2,n-1);add(42,i,i+1,n-1)
    add(48,0,1,n-1);add(54,0,n-2,n-1)
    f[60+(w[0]>w[-1])]=1
    return f

def mak(w):
    return sum(1+sum(y<w[i+1] for y in w[:i])+sum(y<w[i] for y in w[i+2:])
               for i in range(len(w)-1) if w[i]>w[i+1])

def insert(v,x,k):
    u=tuple(y+(y>=x) for y in v)
    return u[:k]+(x,)+u[k:]

def rankmod(A,p=11):
    piv={}
    for a in A:
        a=[x%p for x in a]
        for j in range(len(a)):
            if not a[j]:continue
            if j in piv:
                c=a[j];a=[(x-c*y)%p for x,y in zip(a,piv[j])]
            else:
                c=pow(a[j],-1,p);piv[j]=[c*x%p for x in a];break
    return len(piv)

def meanrows(mode,k):
    for m in (3,4,5):
        for v in permutations(range(m)):
            W=[insert(v,x,k) for x in range(m+1)] if mode=='pos' else [insert(v,k,x) for x in range(m+1)]
            yield [sum(c) for c in zip(*(features(w) for w in W))]

def narrow(row):return row[:48]+row[60:]

def quad(vs,k):
    F=[];M=[]
    for x in range(len(vs[0])+1):
        W=[insert(v,x,k) for v in vs];R=list(map(features,W));s=list(map(mak,W))
        F.append(tuple(a+b-c-d for a,b,c,d in zip(*R)));M.append(s[0]+s[1]-s[2]-s[3])
    assert all(f==F[0] for f in F)
    return M

def centered(m,r,x):
    L=r+1;U=m-r
    if x<=r:return (0,2*x-r,-U)
    return (U-1-2*(x-L),0,L)

def main():
    for mode,k,expected in [('pos',1,37),('pos',2,40),('pos',3,40),('val',0,40),('val',1,40),('val',2,40)]:
        A=list(meanrows(mode,k));r=rankmod(A);rn=rankmod(map(narrow,A))
        assert (r,rn)==(expected,expected-6),(mode,k,r,rn)
        print(mode,k,'broad/narrow mean rank',r,rn)
    N=0
    for n in range(4,9):
        for w in permutations(range(n)):
            f=features(w);r=w[0]-(w[1]<w[0]);x=w[1]
            z=(f[24]-f[25],f[29]-f[28],(1 if w[0]<w[1] else -1)+f[27]-f[26])
            assert z==centered(n-1,r,x),(w,z,centered(n-1,r,x));N+=1
    print('centered rank identities',N)
    V=[[(0,1,2,5,4,3),(0,1,5,2,3,4),(0,1,2,5,3,4),(0,1,5,2,4,3)],
       [(1,0,2,5,4,3),(1,0,5,2,3,4),(1,0,2,5,3,4),(1,0,5,2,4,3)],
       [(5,0,1,4,3,2),(5,0,4,1,2,3),(5,0,1,4,2,3),(5,0,4,1,3,2)]]
    D=[]
    for vs in V:
        M=quad(vs,1);D.append([sum(a*b for a,b in zip(M,c)) for c in zip(*(centered(6,vs[0][0],x) for x in range(7)))])
    assert D==[[-1,0,1],[0,0,2],[0,1,-1]] and rankmod(D)==3
    print('second-moment annihilator matrix',D)
    W=[[(0,1,2,3,5,4,6),(0,1,5,3,2,6,4),(0,1,5,3,2,4,6),(0,1,2,3,5,6,4)],
       [(0,1,2,3,5,4,6),(0,1,2,5,3,6,4),(0,1,2,5,3,4,6),(0,1,2,3,5,6,4)],
       [(0,1,2,3,5,4,6),(0,5,2,3,1,6,4),(0,5,2,3,1,4,6),(0,1,2,3,5,6,4)],
       [(0,2,1,3,4,5,6),(2,0,5,3,4,1,6),(2,0,1,3,4,5,6),(0,2,5,3,4,1,6)]]
    for k,vs in enumerate(W,1):
        M=quad(vs,k);assert sum(M)%8!=0
        print('S8 slot',k,'MAK four-difference',M,'sum mod8',sum(M)%8)
    for m in range(2,30):
        w=tuple(range(m,2*m))+tuple(range(m));assert mak(w)==m
        z=w[:1]+w[2:]+w[1:2]
        inv=sum(x>y for i,x in enumerate(z) for y in z[i+1:]);assert inv==m*m-2
    print('all exact checks PASS')

if __name__=='__main__':main()

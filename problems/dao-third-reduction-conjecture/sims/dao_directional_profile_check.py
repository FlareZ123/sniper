#!/usr/bin/env python3
"""Finite diagnostics for the E_0-directional chain and socle test.
This verifies matrices over prime fields; it is not the analytic proof."""
from itertools import product

def compositions(n, k):
    if n == 0:
        if k == 0: yield ()
    else:
        for a in range(k + 1):
            for b in compositions(n-1,k-a): yield (a,)+b

def basis(e,n,r):
    return [(i,j)+z for i in range(e+1) for j in range(e-i+1)
            if j<=r for z in compositions(n-2,r-j) if i or not sum(z)]

def apply(v,k,e):
    i,j,*z=v
    if k==0:
        return (i-1,j+1,*z) if i and (i>1 or not sum(z)) else None
    if k==1:
        return (i,j+1,*z) if i+j<e else None
    if not i:return None
    z[k-2]+=1
    return (i,j,*z)

def matrix(e,n,r,beta):
    B=basis(e,n,r); C=basis(e,n,r+1); index={v:i for i,v in enumerate(C)}
    mat=[[0]*len(B) for _ in C]
    for i,v in enumerate(B):
        for k,b in enumerate(beta):
            w=apply(v,k,e)
            if w is not None:mat[index[w]][i]+=b
    return mat

def rank(mat,p,width):
    a=[[x%p for x in row] for row in mat]; r=0
    for j in range(width):
        pivot=next((i for i in range(r,len(a)) if a[i][j]),None)
        if pivot is None:continue
        a[r],a[pivot]=a[pivot],a[r]
        v=pow(a[r][j],-1,p);a[r]=[(v*x)%p for x in a[r]]
        for i in range(r+1,len(a)):
            if a[i][j]:
                c=a[i][j];a[i]=[(x-c*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a):break
    return r

def check():
    ct=0;blocks=0
    for p,n,e in product((2,3,5),(3,4),range(1,6)):
        blocks+=1
        for r in range(e+3):
            width=len(basis(e,n,r)); stacked=[]
            for j in range(n):stacked+=matrix(e,n,r,[int(k==j) for k in range(n)])
            assert width-rank(stacked,p,width)==int(r==e),(p,n,e,r,'joint')
            # Representatives of projective tester lines with at least one extra coefficient.
            # Exhaustive for n=3; one fixed nonzero extra coefficient suffices for n=4,
            # since a change among extra variables preserves the module.
            for aa,zz in product(range(p),repeat=2):
                beta=[aa,zz,1]+[0]*(n-3)
                null=width-rank(matrix(e,n,r,beta),p,width)
                expected=int(r==e) if zz else int(r<=e)
                assert null==expected,(p,n,e,r,beta,null,expected)
                ct+=1
    print(f'PASS: {blocks} directional blocks, {ct} graded tester ranks and joint-socle checks')

if __name__=='__main__':check()

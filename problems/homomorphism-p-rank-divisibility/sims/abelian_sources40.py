#!/usr/bin/env python3
"""Exact diagnostics of the abelian-source spectrum determinant theorem.
All enumeration is over finite fields / integer matrices, not group tables.
"""
from itertools import product, combinations_with_replacement
from collections import Counter
from functools import lru_cache
from random import Random
from math import prod


def rank(mat,p):
    a=[list(r) for r in mat];n=len(a[0]) if a else 0;i=0
    for j in range(n):
        k=next((k for k in range(i,len(a)) if a[k][j]%p),None)
        if k is None:continue
        a[i],a[k]=a[k],a[i];v=pow(a[i][j]%p,-1,p);a[i]=[x*v%p for x in a[i]]
        for k in range(i+1,len(a)):
            v=a[k][j]%p;a[k]=[(x-v*y)%p for x,y in zip(a[k],a[i])]
        i+=1
        if i==len(a):break
    return i


def flag_maps(P,Q,p):
    choices=[list(product(*[range(p) if h<=a else range(1) for h in Q])) for a in P]
    return product(*choices)


@lru_cache(None)
def surj(P,Q,p):
    if len(Q)>len(P):return 0
    # Count independent spanning flags by transposing to a flag-compatible injection.
    # Columns of the target dual at descending height have source coordinates
    # whose heights are >= the target height. Previously chosen columns lie there.
    out=1
    for i,h in enumerate(reversed(Q)):
        d=sum(a>=h for a in P)
        if d<=i:return 0
        out*=p**d-p**i
    return out


def gl(n,p):return prod(p**n-p**i for i in range(n))

def aut_flag(P,p):
    m=Counter(P);return p**sum(a*b for h,a in m.items() for k,b in m.items() if h<k)*prod(gl(a,p) for a in m.values())

def lift_exp(P,Q):return sum(min(a,h)-(h<=a) for a in P for h in Q)

def aut(P,p):return aut_flag(P,p)*p**lift_exp(P,P)

def actual_surj(P,Q,p):return surj(P,Q,p)*p**lift_exp(P,Q)


def gf_binom(n,r,p):
    if not 0<=r<=n:return 0
    return prod(p**n-p**i for i in range(r))//gl(r,p)


def subflag(Q,R,p,e):
    # At height h extend S_{h-1} by a subspace of the new graded block;
    # its graph into F_{h-1}/S_{h-1} is arbitrary.
    q=Counter(Q);r=Counter(R);out=1;prev=0
    for h in range(1,e+1):
        if r[h]>q[h]:return 0
        out*=gf_binom(q[h],r[h],p)*p**(prev*r[h]);prev+=q[h]-r[h]
    return out


def types(e,A):return [P for r in range(1,A+1) for P in combinations_with_replacement(range(1,e+1),r)]


def D(P,Q,p,e):
    return sum(subflag(Q,R,p,e)*surj(P,R,p) for R in types(e,min(len(P),len(Q))) if len(R)>=2)


def determinant(A):
    a=[row[:] for row in A];n=len(a);sign=1;d=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        v=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*v-a[i][k]*a[k][j]
                assert x%d==0;a[i][j]=x//d
            a[i][k]=0
        d=v
    return sign*a[-1][-1] if n else 1


def brute_diagnostics():
    tested=0
    for p,e,A in [(2,3,3),(3,2,3),(5,2,2)]:
        tt=types(e,A)
        for P,Q in product(tt,repeat=2):
            rows=Counter(rank(f,p) for f in flag_maps(P,Q,p))
            assert rows[len(Q)]==surj(P,Q,p),(P,Q,p,rows,surj(P,Q,p))
            assert sum(v for r,v in rows.items() if r>=2)==D(P,Q,p,e)
            tested+=1
    return tested


def switch_matrix(p,e,A):
    tt=sorted((P for P in types(e,A) if len(P)>=2),key=lambda P:(sum(P),len(P),P));n=len(tt)
    U=sum(tt,());W=tuple(range(1,e+1))+(1,)*(len(U)*(len(U)-1)//2)
    F=[p**(lift_exp(P,U)+sum(min(a,h) for a in P for h in W)) for P in tt]
    J=[]
    # Actual hom difference for a single switched block Q.
    for i,P in enumerate(tt):
        row=[F[i]*D(P,Q,p,e) for Q in tt]
        # Invert the quotient-sum relation to get injection differences.
        for j,R in enumerate(tt[:i]):
            s=actual_surj(P,R,p);a=aut(R,p);assert s%a==0
            if s:row=[x-s//a*y for x,y in zip(row,J[j])]
        assert all(x%aut(P,p)==0 for x in row),(p,e,A,P,row)
        J.append(row)
    K=[[x//aut(P,p) for x in row] for P,row in zip(tt,J)]
    d=abs(determinant(K));v=d;t=0
    while v%p==0:v//=p;t+=1
    assert v==1
    # Match the exact determinant identity independently.
    assert d*prod(aut(P,p) for P in tt)==prod(F)*prod(aut_flag(P,p) for P in tt)
    return n,t


def gluing_diagnostics():
    checks=0
    for p in (2,3):
        blocks=[(1,2),(2,),(1,)]
        U=sum(blocks,());labels=[i for i,b in enumerate(blocks) for _ in b]
        for P in types(2,3):
            for switched in product((False,True),repeat=len(blocks)):
                count=0;baseline=0
                for f in flag_maps(P,U,p):
                    # every wedge between coordinates in different blocks, or
                    # within an unswitched block, must be zero
                    r=rank(f,p);good=True
                    for i in range(len(U)):
                        for j in range(i+1,len(U)):
                            if labels[i]==labels[j] and switched[labels[i]]:continue
                            if any((f[a][i]*f[b][j]-f[a][j]*f[b][i])%p for a in range(len(P)) for b in range(a+1,len(P))):good=False;break
                        if not good:break
                    count+=good;baseline+=r<=1
                expected=baseline+sum(D(P,Q,p,2) for Q,s in zip(blocks,switched) if s)
                assert count==expected,(p,P,switched,count,expected)
                checks+=1
    return checks

if __name__=='__main__':
    print('brute filtered-map matrix comparisons:',brute_diagnostics(),flush=True)
    print('direct cross-gluing count comparisons:',gluing_diagnostics(),flush=True)
    for p,e,A in [(2,2,2),(3,2,2),(3,3,3),(5,2,4),(2,4,3)]:
        print('switch quotient determinant',p,e,A,switch_matrix(p,e,A),flush=True)

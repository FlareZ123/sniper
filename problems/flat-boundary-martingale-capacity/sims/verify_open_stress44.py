"""Exact symbolic moment identities and local area-map Jacobian (stdlib only).
Boolean interpolation of the multi-affine chart determinant, then integer
polynomial determinants; no samples of continuous cut parameters are used.
"""
from itertools import permutations, product
from fractions import Fraction as F
from math import factorial, prod
from functools import lru_cache

# Sparse polynomials with fixed exponent-vector length; integer coefficients.
def add(A,B):
    C=A.copy()
    for m,c in B.items(): C[m]=C.get(m,0)+c
    return {m:c for m,c in C.items() if c}
def scale(A,c): return {m:a*c for m,a in A.items() if a*c}
def mul(A,B):
    C={}
    for m,a in A.items():
        for n,b in B.items():
            k=tuple(x+y for x,y in zip(m,n)); C[k]=C.get(k,0)+a*b
    return {m:c for m,c in C.items() if c}
def var(i,n):return {tuple(int(j==i) for j in range(n)):1}
def one(n):return {(0,)*n:1}

def det(M,n):
    """Laplace recursion with memoization on remaining columns."""
    @lru_cache(None)
    def go(cols):
        if not cols:return one(n)
        i=len(M)-len(cols);out={}
        for k,j in enumerate(cols):
            if M[i][j]:out=add(out,scale(mul(M[i][j],go(cols[:k]+cols[k+1:])),(-1)**k))
        return out
    return go(tuple(range(len(M))))

def chart(bits,ii,jj):
    # Full unconstrained block Jacobian, variables y0,y1,y2,s0,s1,s2.
    # The chart determinant is multi-affine in each A_ij by rank-one updates.
    A=[[bits[i,j] for j in jj] for i in ii];p,q=len(ii),len(jj)
    ys=list(ii);ss=[3]+[4+j for j in jj]
    ds=[];rs=[]
    for i in range(p):
        z=var(3,6)
        for j in range(q):z=add(z,scale(var(ss[j+1],6),1-A[i][j]))
        ds.append(z)
    for j in range(q):
        z={}
        for i in range(p):z=add(z,scale(var(ys[i],6),A[i][j]))
        rs.append(z)
    M=[]
    for i in range(p):
        M.append([ds[i] if i==k else {} for k in range(p)]+[scale(var(ys[i],6),-A[i][j]) for j in range(q)])
    for j in range(q):
        M.append([scale(var(ss[j+1],6),A[i][j]) for i in range(p)]+[rs[j] if j==k else {} for k in range(q)])
    return det(M,6),ys,ss

def moment_col(omit):
    # The column is the moment vector multiplied by D_omit*(p'+q')! (p'+q'+1)!.
    # D_omit is the product of a_i+b_j over all remaining edge pairs.
    ii=[i for i in range(3) if i!=omit];jj=[j for j in range(2) if 3+j!=omit]
    edges=list(product(ii,jj));out=[{} for _ in range(9)]
    for es in product((0,1),repeat=len(edges)):
        B=dict(zip(edges,es));J,ys,ss=chart(B,ii,jj);key=[0]*5
        for (i,j),e in B.items():key[i if e else 3+j]+=1
        key=tuple(key)
        for row,(i,j) in enumerate(product(range(3),range(3,6))):
            if i not in ys or j not in ss:continue
            v=0
            for a,c in J.items():
                assert sum(a[k] for k in ys)==len(jj) and sum(a[k] for k in ss)==len(ii)
                aa=list(a);aa[i]+=1;aa[j]+=1
                v+=c*prod(factorial(aa[k]) for k in ys+ss)
            if v:out[row]=add(out[row],{key:v})
    return out

def val(P,x):return sum(c*prod(t**k for t,k in zip(x,m)) for m,c in P.items())

def detnum(M):
    return sum((-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))*prod(M[i][p[i]] for i in range(len(p))) for p in permutations(range(len(M))))

def moments():
    cols=[moment_col(k) for k in [0,1,2,3,4,None]];M=list(map(list,zip(*cols)))
    # One pivot minor is nonzero at the original example. The other four
    # rows then follow on a dense open set and, by continuity, everywhere.
    v=detnum([[val(f,(3,4,5,1,2)) for f in row[:5]] for row in M[:5]])
    assert v!=0
    for k in range(5,9):
        assert not det(M[:5]+[M[k]],5),k
    print('Bilinear moments: pivot',v,'four exact symbolic 6x6 determinants zero PASS')

def jet(k,l):
    n=len(l);J=[i for i in range(n) if l[i]>0];v=F(0);g=[F(0)]*n;h=[[F(0)]*n for _ in range(n)]
    for i in J:
        t=F(l[i]**k,prod(l[i]-l[j] for j in range(n) if j!=i))
        L=[F(1,l[i]-l[j]) if i!=j else F(k,l[i])-sum(F(1,l[i]-l[z]) for z in range(n) if z!=i) for j in range(n)]
        v+=t
        for j in range(n):
            g[j]+=t*L[j]
            for m in range(n):
                if j==m==i:R=-F(k,l[i]**2)+sum(F(1,(l[i]-l[z])**2) for z in range(n) if z!=i)
                elif j==i:R=-F(1,(l[i]-l[m])**2)
                elif m==i:R=-F(1,(l[i]-l[j])**2)
                elif j==m:R=F(1,(l[i]-l[j])**2)
                else:R=F(0)
                h[j][m]+=t*(L[j]*L[m]+R)
    return v,g,h

def area_map():
    l=(3,4,5,-1,-2);P,p,pp=jet(4,l);H,h,hh=jet(5,l);H/=5;h=[v/5 for v in h];hh=[[v/5 for v in row] for row in hh]
    assert (P,H)==(F(261,280),F(7681,4200))
    r=H/P;g=[(h[j]-r*p[j])/P for j in range(5)]
    Q=[[(hh[j][k]-r*pp[j][k]-g[j]*p[k]-p[j]*g[k])/P for k in range(5)] for j in range(5)]
    S=sum(g);A=[[(S*Q[j][k]-g[j]*sum(row[k] for row in Q))/S**2 for k in range(4)] for j in range(4)]
    v=detnum(A)
    assert v==F(-10398698314500255175571111936,1079878461827248158809767471529296875)
    c=[4*x/(4-5*H*sum(p)/P**2) for x in g]
    assert c==[F(98959,375950),F(152929,563925),F(218644,789495),F(709493,4511400),F(483923,3947475)]
    print('Area map Jacobian:',v,'PASS')

if __name__=='__main__':moments();area_map()

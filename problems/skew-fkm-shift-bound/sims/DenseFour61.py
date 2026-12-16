#!/usr/bin/env python3
"""Exact compressed integer-word certificates for balanced four-row Hessenberg shapes.

Rows m,m,m,m; overlaps 1,k,1.  No floating point.  A compressed defect
n U_fine - K U_coarse denotes the affine telescope in the proof.
The analytic theorem is m>=30, 2<=k, 3*k<2*m; finite checks are diagnostics.
"""
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial, isqrt, prod
import argparse

W, X, Y, Z = 0, (1, 2, 4), (6, 5, 3), 7


def blocks(C):
    cuts = [0] + [i+1 for i in range(3) if C >> i & 1] + [4]
    return list(zip(cuts, cuts[1:]))


def shape(m, k):
    x = (1, k, 1)
    width = lambda i, j: (j-i)*m - sum(x[i:j-1])
    words, mult, mu = {}, {}, {}
    for C in range(8):
        bs = blocks(C)
        hs = [width(i, j) for i, j in bs] + [x[i] for i in range(3) if not (C >> i & 1)]
        fs = [width(i,j)+j-i-1 for i,j in bs] + [x[i]-1 for i in range(3) if not (C >> i & 1)]
        assert sum(fs) == 4*m
        words[C] = hs
        mult[C] = factorial(4*m)//prod(factorial(f) for f in fs)
        mu[C] = prod(factorial(h-1) for h in hs)
    return x, width, words, mult, mu


def transport(C, D, K, x, width):
    """One added cut D=C|bit. Return actual integer affine-telescope count."""
    bit = C ^ D
    assert C & D == C and bit in X and K >= 0
    i = bit.bit_length()  # new cut between rows i-1 and i
    lo, hi = next((lo,hi) for lo,hi in blocks(C) if lo < i < hi)
    a,b = sorted((width(lo,i),width(i,hi)),reverse=True)
    ov = x[i-1]
    assert 1 <= ov <= b
    n = K
    for j in range(b-ov):
        L,H = ov+j,a+j
        new = (n*H+L-1)//L
        # All affine slopes are between 0 and A times the count;
        # indeed they are <= L times the count.
        assert 0 <= new*L-n*H <= L*(new-n)
        n = new
    return n


def lift2(K,A):
    assert K >= 0 and A >= 1
    q,r = divmod(K,A*A)
    terms = [(q,A,A)] if q else []
    if r:
        b = isqrt(r-1)+1
        d,e = divmod(r,b)
        if d: terms.append((1,b,d))
        if e: terms.append((1,e,1))
    assert all(1<=b<=A and 1<=d<=A for _,b,d in terms)
    assert sum(c*b*d for c,b,d in terms)==K
    C=sum(c*(b+d) for c,b,d in terms)
    Q=sum(c for c,_,_ in terms)
    return terms,C,Q


def lift1(K,A,t):
    q,r=divmod(K,A)
    return q*(t+A)+(t+r if r else 0)


def ceildiv(n,d): return (n+d-1)//d


def ev2(terms,t): return sum(c*(t+b)*(t+d) for c,b,d in terms)


def literal(m,k,t):
    """Independent 4x4 Kreweras determinant, with literal row endpoints."""
    xx=(1,k,1); la=[0]*4; me=[0]*4
    la[3]=m
    for i in range(2,-1,-1):
        me[i]=la[i+1]-xx[i]
        la[i]=me[i]+m
    mat=[]
    for i in range(4):
        row=[]
        for j in range(4):
            b=la[i]-me[j]-i+j; a=t+la[i]-me[j]-1
            row.append(comb(a,b) if 0<=b<=a else 0)
        mat.append(row)
    out=0
    for p in permutations(range(4)):
        inv=sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
        out+=(-1)**inv*prod(mat[i][p[i]] for i in range(4))
    return factorial(4*m)*out


def certificate(m,k,points=(1,2,4,5)):
    assert 1<=k<=m
    x,width,words,M,mu=shape(m,k)
    A=width(0,4)-1
    K=11*M[W]
    Lk,Ck,Qk=lift2(K,A)
    R={i:transport(W,X[i],1,x,width) for i in (0,2)}
    assert all(R[i]*mu[X[i]]==mu[W] for i in R)
    C,Q,Lr={},{},{}
    for i in (0,2):
        r=2*M[X[i]]-K*R[i]
        if r<0: return 'first budget'
        Lr[i],c,q=lift2(r,A)
        C[i]=R[i]*Ck+c; Q[i]=R[i]*Qk+q
    Lr[1],C[1],Q[1]=lift2(M[X[1]],A)
    CW,QW=2*Ck,2*Qk
    debt=[(3 if i!=1 else 2)*M[X[i]]+C[i] for i in range(3)]
    used=[0]*3; ret=[0]*3; payments=[]
    for i in range(3):
        js=[j for j in range(3) if j!=i]
        for j,Kji in zip(js,(debt[i]//2,ceildiv(debt[i],2))):
            q=ceildiv(Kji,A); r=A*q-Kji
            n=transport(X[i],Y[j],q,x,width)
            used[j]+=A*n; ret[i]+=q-int(r>0)
            payments.append((i,j,n,q,r))
    rem=[M[Y[j]]-used[j] for j in range(3)]
    if min(rem)<0: return 'second budget'
    for j in range(3):
        assert used[j]//A+ceildiv(rem[j],A)==ceildiv(M[Y[j]],A)
    dy=[M[Y[j]]+ceildiv(M[Y[j]],A) for j in range(3)]
    cx=[M[X[i]]-Q[i]+ret[i] for i in range(3)]
    dw=2*M[W]-QW+ceildiv(CW,A)
    if dw>0: cx[0]-=dw*R[0]
    g=M[X[1]]-Q[1]
    if g<0: return 'refund budget'
    cx[1]-=g
    if min(cx)<0: return 'coarse reserve'
    u=comb(2*m,m); ro=comb(2*m-2,m-1)
    assert M[Z]==M[Y[0]]*u==M[Y[2]]*u==M[X[1]]*u*u
    assert ro==transport(Y[0],Z,1,x,width)==transport(Y[2],Z,1,x,width)
    assert min(dy[0],dy[2])>=g*ro
    nz=transport(Y[1],Z,dy[1],x,width)
    cz=M[Z]-(dy[0]+dy[2])*ro-nz+g*ro*ro
    if cz<0: return 'final budget'
    for t in points:
        U={C:prod(prod(range(t+1,t+h)) for h in words[C]) for C in range(8)}
        total=M[W]*U[W]*(t+1)*(t+2)*(t+3)
        for i in (0,2):
            total+=t*(ev2(Lk,t)*(R[i]*U[X[i]]-U[W])+ev2(Lr[i],t)*U[X[i]])
        total+=t*ev2(Lr[1],t)*U[X[1]]
        for i,j,n,q,r in payments:
            total+=t*t*((t+A)*(n*U[Y[j]]-q*U[X[i]])+((t+r)*U[X[i]] if r else 0))
        total+=t*t*(sum(lift1(rem[j],A,t)*U[Y[j]] for j in range(3))+lift1(CW,A,t)*U[W])
        final=(dw*(R[0]*U[X[0]]-U[W]) if dw>0 else -dw*U[W])
        final+=sum(cx[i]*U[X[i]] for i in range(3))+cz*U[Z]
        final+=nz*U[Z]-dy[1]*U[Y[1]]
        final+=(dy[0]-g*ro)*(ro*U[Z]-U[Y[0]])+(dy[2]-g*ro)*(ro*U[Z]-U[Y[2]])
        final+=g*(ro*ro*U[Z]-ro*(U[Y[0]]+U[Y[2]])+U[X[1]])
        total+=t**3*final
        assert t*total==literal(m,k,t),(m,k,t)
    return 'PASS'


def scalar_checks():
    m=30
    assert F(27,256)*F(71,70)**3*F(50,49)**4<F(1,8)
    assert F(4,27)*F(41,40)*F(70,69)**3<F(1,6)
    assert F(4,1)/F(23,10)**3<F(1,3)
    assert F(11,120)<F(1,9)
    assert F(4,90)+F(1,8)+F(9,2*m*m)+F(1,8*m)+F(4,m**4)<F(1,5)
    assert F(44,90)+2+F(8,120)<3
    assert F(2,9*m)+F(1,16)+F(2,m**3)<1
    assert F(1,9*m)+F(2,m**3)<F(1,2)
    assert F(1+16*m,m**4)<F(1,100)
    assert (F(8,5)+F(1,100)+F(11,10)+F(1,100))/3<1
    assert 2*(F(8,5)+F(1,100))/6<1
    assert F(3*m,10*m-8)<F(31,100)
    assert F(2,7)+F(31,200)+F(1,2*m**3)+F(2,7)*(F(31,100*m)+F(1,m**4))<F(9,20)
    assert F(9,16)*(F(31,100)+F(4,m**3))<F(9,50)
    # 1872m^2-16560m-4032 at m=30+y has all positive coefficients.
    assert min(1872,2*1872*m-16560,1872*m*m-16560*m-4032)>0


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--small',type=int,default=30);ap.add_argument('--large',type=int,default=120)
    a=ap.parse_args();scalar_checks();print('PASS exact scalar bounds')
    bad=[]; good=0; evals=0
    for m in range(3,a.small):
        for k in range(2,(2*m-1)//3+1):
            status=certificate(m,k)
            if status=='PASS':good+=1;evals+=4
            else:bad.append((m,k,status))
    print('finite m<',a.small, 'passes',good,'failures',len(bad),bad)
    for m in sorted(set([30,31,32,50,a.large])):
        for k in sorted(set([2,m//3,m//2,(2*m-1)//3])):
            assert certificate(m,k)=='PASS',(m,k);evals+=4
    print('PASS analytic-region edge samples; independent determinant evaluations',evals)

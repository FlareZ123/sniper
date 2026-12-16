#!/usr/bin/env python3
"""Exact certificates for all equal-row Hessenberg shapes (2,k,2)."""
from fractions import Fraction as F
from math import comb, factorial, prod
from DenseFour61 import W, X, Y, Z, blocks, transport, lift2, lift1, ceildiv, ev2
from DenseOuterPairs61 import shape, literal
from GeneralHessenberg61 import small, quotient


def sparse_certificate(m, k, points=(2,4)):
    assert 2 <= k <= m//2
    xx = (2,k,2)
    width = lambda i,j: (j-i)*m-sum(xx[i:j-1])
    words, M = shape(m,2,k,2)
    A = width(0,4)-1
    n = [transport(W,c,M[W],xx,width) for c in X]
    h, kk, b, e = (2,1,2), (8,6,8), (4,3,4), (3,2,3)
    r = [h[i]*M[X[i]]-kk[i]*n[i] for i in range(3)]
    if min(r)<0:
        return 'first'
    lifts = [lift2(q,A) for q in r]
    K = [e[i]*M[X[i]]+lifts[i][1]+(2+b[i])*n[i] for i in range(3)]
    payments, used, ret = [], [0]*3, [0]*3
    for i in range(3):
        if i==1:
            split = [(0,K[i]//2),(2,K[i]-K[i]//2)]
        else:
            # The central Y word is now the cheaper route: 2/3 of the debt.
            split = [(1,(2*K[i])//3),(2-i,K[i]-(2*K[i])//3)]
        for j,Kji in split:
            q = ceildiv(Kji,A)
            res = A*q-Kji
            nn = transport(X[i],Y[j],q,xx,width)
            used[j] += A*nn
            ret[i] += q-int(res>0)
            payments.append((i,j,nn,q,res))
    rem = [M[Y[j]]-used[j] for j in range(3)]
    if min(rem)<0:
        return 'second'
    for j in range(3):
        assert used[j]//A+ceildiv(rem[j],A) == ceildiv(M[Y[j]],A)
    D = [M[Y[j]]+ceildiv(M[Y[j]],A) for j in range(3)]
    C = [M[X[i]]-lifts[i][2]-n[i]+ret[i] for i in range(3)]
    cw = M[W]-ceildiv(17*M[W],A)
    nz = [transport(Y[j],Z,D[j],xx,width) for j in range(3)]
    cz = M[Z]-sum(nz)
    if min(*C,cw,cz)<0:
        return 'final'
    for t in points:
        U = {j:prod(prod(range(t+1,t+a)) for a in words[j]) for j in range(8)}
        total = M[W]*U[W]*(t+1)*(t+2)*(t+3)
        for i in range(3):
            total += t*((t+2)*(t+b[i])*(n[i]*U[X[i]]-M[W]*U[W])
                        + ev2(lifts[i][0],t)*U[X[i]])
        for i,j,nn,q,res in payments:
            total += t*t*((t+A)*(nn*U[Y[j]]-q*U[X[i]])
                          + ((t+res)*U[X[i]] if res else 0))
        total += t*t*(sum(lift1(rem[j],A,t)*U[Y[j]] for j in range(3))
                      + lift1(17*M[W],A,t)*U[W])
        final = cz*U[Z]+cw*U[W]+sum(C[i]*U[X[i]] for i in range(3))
        final += sum(nz[j]*U[Z]-D[j]*U[Y[j]] for j in range(3))
        total += t**3*final
        assert t*total == literal(m,2,k,2,t), (m,k,t)
    return 'PASS'


def scalar_checks():
    m=40;A=135
    # First lifts, outer and central respectively.
    assert F(27,256)*F(35,34)**4*F(81,80) < F(3,25)
    assert F(79,136)**4*F(81,80) < F(3,25)
    assert 8*F(3,25)<2 and 6*F(3,25)<1
    assert 3+F(4,A)+F(9,2*m*m)+F(4,m**4)+6*F(3,25)<F(19,5)
    assert 2+F(2,A)+F(3,m*m)+F(4,m**4)+5*F(3,25)<F(8,3)
    assert F(3,25)+F(2,A*A)+F(2,m**4)<1
    assert 4*m*(1-F(17,A))>1
    # Second-lift transport ratios and budgets.
    assert F(4,27)*F(61,60)**2/(F(49,50)*F(99,100))<F(4,25)
    assert 4/(F(49,20)*F(99,40)*F(5,2))<F(27,100)
    assert F(m*m,(2*m-2)*(2*m-1))<F(13,50)
    ov=F(1+12*m,m**4)
    assert 2*(F(2,3)*F(19,5)+ov)*F(4,25)<1
    assert (F(1,3)*F(19,5)+ov)*F(27,100)+(F(4,3)+ov)*F(13,50)<1
    assert (1+F(1,A)+F(3,m**4))*(2*F(13,50)+F(4,9))<F(49,50)
    # Dense central-overlap twelve-root comparison; A>=175.
    A=175;p=12;raw=[1]
    for i in range(2,14):
        out=[0]*(len(raw)+1)
        for j,a in enumerate(raw):
            out[j]+=a*(A-i);out[j+1]+=a*i
        raw=out
    den=prod(range(2,14));h=F(6**12*den,raw[0])
    assert A*h<F(1,100)
    assert all(F(1,2*A)*raw[j-1]>=comb(12,j)*6**(12-j)*den for j in range(1,13))
    assert F(60**2,118*119)<F(13,50)
    assert F(60,176)**4<F(1,60)
    assert 2*F(176,175)*F(13,50)+F(178,175)**3/60<F(11,20)
    assert F(18,125)*F(61,60)/(F(59,60)*F(119,120))<F(151,1000)
    assert (1-(6+F(8,175))*F(151,1000))*F(40,91)+F(1,2)-2*F(176,175)*F(13,50)**2>F(2,5)
    assert F(60,176)*F(150,207)**3<F(1,5)
    assert (11+F(18,175))/5<4
    assert F(2,5)-F(11,20)*F(1,2)==F(1,8)
    assert 7-F(11,20)/100>1
    # A-a beta>=7 at m=60 and a positive-coefficient tail.
    assert 60**2-27*60-22>0


def dense_mass(m,k):
    A=4*m-k-5;d=3*m-k-1
    n0=factorial(4*m)//factorial(m)**4
    mu=factorial(m-1)**3//factorial(k-1)
    return n0*mu>=16*d*(A-1)*A**(d-1)


if __name__=='__main__':
    scalar_checks();print('PASS exact sparse/dense scalar checks',flush=True)
    sparse=direct=0
    for m in range(4,40):
        for k in range(2,m//2+1):
            if sparse_certificate(m,k)=='PASS':sparse+=1
            else:
                assert small(m,2,k,2),(m,k)
                direct+=1
    print('PASS small sparse transport',sparse,'direct carry',direct,flush=True)
    dense=0
    for m in range(3,60):
        for k in range((m+1)//2,m):
            assert small(m,2,k,2),(m,k)
            dense+=1
    assert dense==869
    print('PASS small dense carries',dense,flush=True)
    for m in range(60,100):
        assert dense_mass(m,(m+1)//2),m
    print('PASS dense intermediate mass cases',40,flush=True)
    samples=coords=0
    for m in (60,61,100,200):
        for k in sorted({(m+1)//2,(2*m+2)//3,m-1}):
            A=4*m-k-5;d=3*m-k-1
            f=quotient(m,2,k,2,A,-1,1)
            n0=factorial(4*m)//factorial(m)**4
            mu=factorial(m-1)**3//factorial(k-1)
            assert all(16*c>=n0*mu*A for c in f[:-1]) and f[-1]>=0
            assert all(c>=d*(A-1)*A**d for c in f[:-1])
            samples+=1;coords+=len(f)
    for m in (40,41,60,100,200,1000):
        for k in sorted({2,max(2,m//4),m//2}):
            assert sparse_certificate(m,k)=='PASS',(m,k)
            samples+=1
    print('PASS large diagnostics',samples,'shapes;',coords,'dense endpoint coordinates',flush=True)
    print('PASS literal determinant evaluations',2*(sparse+direct+dense+18),flush=True)

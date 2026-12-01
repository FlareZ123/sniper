#!/usr/bin/env python3
"""Exact replay of coupled mixed-twin binary padding identities (no spectral numerics)."""

import sympy as sp

DIGITS={
1:('01,02,03,12,13,14,15,23,24,25,35,46',(2,3,4,5),(0,2,3,4),56,2),
2:('03,05,12,14,16,24,26,35,36,45,46,56',(1,2,5,6),(2,4,5,6),16,4),
}

def indicator(n,s):
    return sp.Matrix([int(i in s) for i in range(n)])

def digit(d):
    edges,u,v,t,h=DIGITS[d]
    B=sp.eye(7)
    for e in edges.split(','):
        i,j=map(int,e);B[i,j]=B[j,i]=2
    K=B.inv();u=indicator(7,u);v=indicator(7,v);one=sp.ones(7,1)
    assert B.det()==1 and all(x.q==1 for x in K)
    assert (u.T*K*u)[0]==(v.T*K*v)[0]==0
    assert (u.T*K*v)[0]==-1 and (one.T*K*u)[0]==2
    assert (one.T*K*v)[0]==h and 7-(one.T*K*one)[0]==t
    return B,K,u,v

def digits(z):
    assert z>=1
    seq=[]
    while z:
        d=1 if z%2 else 2
        seq.append(d);z=(z-d)//2
    return seq[::-1]

def core(t):
    A=range(2*t);B=range(2*t,4*t);F=range(4*t,5*t);V=range(5*t,5*t+2)
    M=sp.eye(5*t+2)
    for i in range(4*t):
        for j in range(i):M[i,j]=M[j,i]=2
    for i in V:
        for j in list(B)+list(F):M[i,j]=M[j,i]=2
    w=indicator(5*t+2,(2*t,4*t,*V))
    z=sp.Matrix([-2]*(2*t)+[1]+[2]*(2*t-1)+[-3]+[-4]*(t-1)+[1,1])
    assert M*z==w and (w.T*z)[0]==0 and sum(z)==-4*t+2 and (z.T*z)[0]==32*t-8
    return M,w,z

def nt(t):return 64*t**3-40*t**2+16*t+1

def correction(t,z):
    ds=digits(z)
    return 32*(t-1)*z-40*ds.count(1)+16*ds.count(2)

def select(t,R):
    assert 0<=R<nt(t)-nt(t-1) and R%8==0
    if not R:return 0,0
    a=32*(t-1);z=(R+a-1)//a+1
    return z,correction(t,z)-R

def chain(z):
    K=None; B=None; port=None; ds=digits(z); sizes=0
    for d in ds:
        b,k,u,v=digit(d)
        if K is None:K=k;B=b;port=v;sizes=7;continue
        zz=K*port
        assert (port.T*zz)[0]==0
        B=B.row_join(2*port*u.T).col_join((2*u*port.T).row_join(b))
        K=K.row_join(-2*zz*u.T*k).col_join((-2*k*u*zz.T).row_join(k))
        port=sp.zeros(sizes,1).col_join(v);sizes+=7
    assert B*K==sp.eye(sizes)
    assert (port.T*K*port)[0]==0 and sum(K*port)==2*z
    assert sizes-sum(K*sp.ones(sizes,1))==16*z+40*ds.count(1)-16*ds.count(2)
    return B,K,port

def main():
    t=sp.symbols('t')
    Q=sp.Matrix([[4*t-1,4*t,0,0],[4*t,4*t-1,0,4],[0,0,1,4],[0,4*t,2*t,1]])
    assert sp.expand(Q.det())==1
    L=(sp.Matrix([[2*t,2*t,t,2]])*Q.adjugate()*sp.ones(4,1))[0]
    assert sp.expand(L)==-64*t**3+40*t**2-11*t+2
    for i in (1,2):digit(i)
    count=0
    for j in range(16,301):
        gap=nt(j)-nt(j-1)
        # For each possible ceil bin, R endpoints suffice: z constant within bin,
        # and residual is affine with slope -1. Check all nonempty residue-8 bins.
        a=32*(j-1)
        for k in range(1,(gap-1+a-1)//a+1):
            lo=(k-1)*a+8;hi=min(k*a,gap-8)
            if lo>hi:continue
            for R in {lo,hi}:
                z,P=select(j,R)
                assert z<=8*j+20 and 0<=P<=100*j and P%8==0
                assert nt(j)-correction(j,z)+P==nt(j)-R
                count+=1
    print('exact correction endpoints',count)
    checks=0
    for j in (2,3,5,9):
        M,w,x=core(j)
        K0=M.inv();assert K0*w==x and M.det()==1
        for z in (1,2,3,5,9,17):
            C,K,v=chain(z)
            y=K*v
            full=M.row_join(2*w*v.T).col_join((2*v*w.T).row_join(C))
            inv=K0.row_join(-2*x*y.T).col_join((-2*y*x.T).row_join(K))
            assert full*inv==sp.eye(full.rows)
            assert full.rows-sum(inv*sp.ones(full.rows,1))==nt(j)-1-correction(j,z)
            checks+=1
    print('exact coupled inverses',checks)
if __name__=='__main__':main()

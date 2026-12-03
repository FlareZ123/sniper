#!/usr/bin/env python3
"""Exact standard-library replay of the rank-17 reduced A/E exclusion.
No lattice-reduction package, floating arithmetic, or prior census is needed.
"""
from fractions import Fraction as F
from math import comb, factorial, gcd, isqrt, lcm

J, N, CAP, B, H = 9, 319, 17, 638, 285
# Weighted row basis in rank/family order, A before E at ties.
R = [[30, 8, 75, 96, -12, 35, 112, -8, 56, 27, 110, 0, 48, 39, -28, 75, 0, 0], [-12, 56, 25, 60, 0, -154, 0, 0, 0, 99, -20, 0, 24, -65, -28, 120, -80, 17], [90, -52, -50, 18, -36, 119, -42, -88, -48, 0, -50, -77, 12, 52, -42, 15, 112, 51], [22, 8, -10, 138, 0, 56, -98, -64, 32, 9, -30, -22, 24, 26, 126, 30, 32, 51], [-14, -116, 40, 0, -30, 42, -105, -80, -112, -54, -30, 22, -84, 91, 84, -45, -16, 51], [50, 24, 35, 72, 0, 35, 14, 96, 64, 45, -70, -66, 0, 0, -140, 75, -32, -119], [30, 64, 45, 30, 72, 28, 105, 80, 144, -117, 10, -132, 0, 117, 42, -30, 0, -68], [-72, 20, 130, -30, -12, 77, 28, -32, -72, 9, -100, 33, 60, -26, -70, 90, -32, -68], [102, 44, -25, -114, -18, -63, -70, 16, -48, -54, 50, 44, -108, 143, 42, -90, -32, -51], [124, -16, -5, -36, -12, 35, 0, -8, 56, 18, 20, 55, 48, 78, -84, -165, -48, -17], [52, 80, 15, 90, 18, 0, -77, -32, 72, -54, 0, 77, 48, -39, -126, 45, -112, -68], [94, -72, -35, -60, -18, 0, -21, 0, -8, 45, -10, -33, -24, -143, -56, 15, -128, -34], [10, -52, 35, 18, 78, 140, -77, 8, 32, 18, -10, -11, 132, 78, -154, 30, 48, 0], [-40, -4, -65, 72, -54, -21, -105, -56, -8, -9, -40, 88, 84, 78, 0, 165, -16, -68], [92, 112, -55, -18, -108, -28, 56, 24, -16, -99, -80, 22, 120, 91, -42, 0, 48, 85], [-2, 12, -55, -90, -42, -98, -49, -32, 80, 126, -30, 88, -108, -91, -70, -30, 64, 102], [-116, 120, 50, 66, 6, 112, -63, 32, -104, 9, 80, 22, -72, 52, -14, 15, -96, -51], [40, -36, -45, 18, 96, 147, 161, -88, 24, 36, -60, 11, -12, -78, 42, 75, 96, 34]]

def C(n,k): return comb(n,k) if 0 <= k <= n else 0

def A(r): return [C(r+1,2*j)*factorial(2*j)//factorial(j) for j in range(J)]

def D(r):
    a=A(r-1)
    return [sum(a[i]*2**i*C(i,j-i) for i in range(j+1)) for j in range(J)]

def E(roots,perp):
    a=[1]+[F(roots*perp[i-1],i) for i in range(1,J)]
    assert all(F(x).denominator==1 for x in a)
    return list(map(int,a))

def raw(r,f):
    a=[r]
    for i in range(1,J): a.append(i*f[i]-sum(f[i-j]*a[j] for j in range(1,i)))
    return a

def dot(x,y): return sum(a*b for a,b in zip(x,y))

def inverse(M):
    n=len(M); T=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        k=next(k for k in range(i,n) if T[k][i]); T[i],T[k]=T[k],T[i]
        a=T[i][i]; T[i]=[x/a for x in T[i]]
        for k in range(n):
            if k!=i:
                a=T[k][i]; T[k]=[x-a*y for x,y in zip(T[k],T[i])]
    return [row[n:] for row in T]

def mm(A,B): return [[dot(row,col) for col in zip(*B)] for row in A]

def det(M):
    T=[list(map(F,row)) for row in M]; n=len(T); d=F(1)
    for i in range(n):
        k=next((k for k in range(i,n) if T[k][i]),None)
        if k is None: return 0
        if k!=i: T[i],T[k]=T[k],T[i]; d=-d
        a=T[i][i]; d*=a
        for k in range(i+1,n):
            t=T[k][i]/a
            T[k]=[x-t*y for x,y in zip(T[k],T[i])]
    assert d.denominator==1
    return int(d)

def egcd(a,b):
    if b==0: return 1,0,a
    u,v,d=egcd(b,a%b)
    return v,u-(a//b)*v,d

def kernel_index(residues,moduli):
    # Row basis of all signed integer vectors obeying processed congruences.
    n=len(residues); T=[[int(i==j) for j in range(n)] for i in range(n)]; index=1
    for k,m in enumerate(moduli):
        g=[dot(row,[c[k] for c in residues])%m for row in T]
        for j in range(1,n):
            x,y=g[0],g[j]
            if y==0: continue
            u,v,d=egcd(x,y); assert d==gcd(x,y) and u*x+v*y==d
            a,b=T[0],T[j]
            T[0]=[u*p+v*q for p,q in zip(a,b)]
            T[j]=[-(y//d)*p+(x//d)*q for p,q in zip(a,b)]
            g[0],g[j]=d,0
        factor=m//gcd(m,g[0]); index*=factor
        T[0]=[factor*x for x in T[0]]
        assert all(dot(row,[c[k] for c in residues])%m==0 for row in T)
    return index

def verify_basis():
    binom=[[C(r,j) for r in range(1,J+1)] for j in range(1,J+1)]
    inv=inverse(list(map(list,zip(*(raw(r,D(r)) for r in range(1,J+1))))))
    M=mm(binom,inv)
    trans=lambda r,f: [dot(row,raw(r,f)) for row in M]
    for r in range(1,N+1): assert trans(r,D(r))==[C(r,j) for j in range(1,J+1)]
    assert raw(2,D(2))==[2*x for x in raw(1,A(1))]
    assert raw(3,D(3))==raw(3,A(3))
    assert trans(1,A(1))==[F(1),F(1,2)]+[F(0)]*7
    e6=E(72,A(5)); e7=E(126,D(6)); e8=E(240,e7)
    cs=[(r,'A',trans(r,A(r))) for r in range(2,CAP+1) if r!=3]
    cs += [(r,'E',trans(r,f)) for r,f in zip((6,7,8),(e6,e7,e8))]
    cs.sort(key=lambda c:(c[0],c[1])); weights=[r for r,_,_ in cs]
    # Ignore coordinate 2, relaxing the parity restriction on the possible A1.
    moduli=[lcm(*(c[2][k].denominator for c in cs)) for k in range(2,J)]
    residues=[[int(c[k]*m)%m for k,m in zip(range(2,J),moduli)] for _,_,c in cs]
    n=len(weights); assert len(R)==n and all(len(row)==n for row in R)
    assert all(x%w==0 for row in R for x,w in zip(row,weights))
    U=[[x//w for x,w in zip(row,weights)] for row in R]
    for row in U:
        assert all(dot(row,[c[k] for c in residues])%m==0 for k,m in enumerate(moduli))
    index=kernel_index(residues,moduli)
    assert abs(det(U))==index
    print('types',[(t,r) for r,t,_ in cs])
    print('moduli',moduli,'exact kernel index',index,flush=True)
    return weights

def prepare():
    n=len(R); gs=[]; ds=[]; mu=[]
    for b in R:
        w=list(map(F,b)); row=[]
        for v,d in zip(gs,ds):
            t=dot(b,v)/d; row.append(t); w=[x-t*y for x,y in zip(w,v)]
        mu.append(row); gs.append(w); ds.append(dot(w,w)); assert ds[-1]>0
    den=[]; mult=[]; center=[]; factors=[]
    for i in range(n):
        r=[mu[j][i] for j in range(i+1,n)]; q=[v/ds[i] for v in gs[i]]
        d=lcm(*(x.denominator for x in r+q)); den.append(d)
        mult.append([int(x*d) for x in r]); center.append([int(x*d) for x in q]); factors.append(ds[i]/d**2)
    scale=lcm(*(x.denominator for x in factors)); cost=[int(f*scale) for f in factors]
    return den,mult,center,scale,cost

def verify_exclusion(weights):
    n=len(R); den,mult,center,scale,cost=prepare(); z=[0]*n
    nodes=leaves=hits=0
    def ball(radius2,coordinate=None,value=0):
        nonlocal nodes,leaves,hits
        centers=[0]*n if coordinate is None else [center[i][coordinate]*value for i in range(n)]
        def rec(i,left):
            nonlocal nodes,leaves,hits
            if i<0:
                leaves+=1
                if not any(z): return
                if coordinate is not None and dot(z,[row[coordinate] for row in R])!=value: return
                v=[dot(z,col) for col in zip(*R)]
                if coordinate is None and max(map(abs,v))>H: return
                if sum(map(abs,v))<=B: hits+=1; print('HIT',v)
                return
            nodes+=1
            a=dot(mult[i],z[i+1:])-centers[i]
            d=isqrt(left//cost[i]); D=den[i]
            lo=-((d+a)//D); hi=(d-a)//D
            for w in range(lo,hi+1):
                z[i]=w; u=D*w+a
                rec(i-1,left-cost[i]*u*u)
            z[i]=0
        rec(n-1,radius2*scale)
    # Every L1-bounded vector has all |v_i|<=H, or (after global sign)
    # a coordinate v_i=x>H, a positive multiple of its type rank.
    ball(B*H); print('central nodes/leaves',nodes,leaves,flush=True)
    shifted=0
    for j,r in enumerate(weights):
        for x in range((H//r+1)*r,B+1,r):
            ball((B-x)**2,j,x); shifted+=1
    print('shifted balls',shifted,'total nodes/leaves',nodes,leaves,'hits',hits,flush=True)
    assert (shifted,nodes,leaves,hits)==(899,1905108,144267,0)

if __name__=='__main__':
    verify_exclusion(verify_basis())
    print('PASS: no nonzero weighted reduced A/E relation of L1<=638 through type rank17')

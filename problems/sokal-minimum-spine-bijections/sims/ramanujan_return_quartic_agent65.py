#!/usr/bin/env python3
"""Exact standard-library certificate for the quartic return-moment theorem.
All arithmetic is rational. No finite-rank extrapolation: the proof supplies
an analytic all-N tail and the exact all-index Jacobi identity.
"""
from fractions import Fraction as Q
from math import comb, lcm
K = 5
ZERO = (0,)*K
ONE = (1,0,0,0,0)

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(a,b): return tuple(sum(a[j]*b[i-j] for j in range(i+1)) for i in range(K))
def sc(a,c): return tuple(c*x for x in a)
def div(a,b):
    c=[]
    for i in range(K):
        c.append((Q(a[i])-sum(b[j]*c[i-j] for j in range(1,i+1)))/b[0])
    return tuple(c)
def sh(a,i): return (0,)*i+a[:K-i]
def logs(a):
    _,a,b,c,d=div(a,(a[0],0,0,0,0))
    return a,b-a*a/2,c-a*b+a**3/3,d-a*c-b*b/2+a*a*b-a**4/4

def jacobi(h):
    B=[(2,1,0,0,0)]; L=[ZERO]; w=Q(1)
    for i in range(1,h+1):
        old=w; w*=Q(2*i,2*i+1); delta=1/w-1/old
        B.append((4*i+3,Q(4*i+3,3),Q(i,9),(12*(1/w-1)-i)/135,(96*(1/w-1)-83*i)/810))
        L.append(sc((1,Q(2,3),Q(1,6),(16-32*delta)/1080,(16-32*delta)/648),2*i*(2*i+1)))
    return B,L

def s_weights(h):
    B,L=jacobi((h+1)//2)
    A=[ZERO,B[0]]
    for b,l in zip(B[1:],L[1:]):
        A.append(div(l,A[-1])); A.append(add(b,sc(A[-1],-1)))
    return A[:h+1]

def comps(n,h):
    if h == 1:
        yield (n,)
    else:
        for k in range(1,n-h+2):
            for tail in comps(n-k,h-1):
                yield (k,)+tail

def proof_certificate():
    assert Q(2,81)+Q(1,135)+Q(1,6)*(Q(1,4)+Q(5,36))+Q(2,3)*(Q(1,8)+Q(5,36))+Q(1,16)+Q(3,4)*Q(5,36)+Q(5,36)**2 < Q(1,2)
    assert Q(83,1620)<Q(1,18)
    assert Q(2,81)+Q(5,144)+Q(1,64)<Q(1,12)
    N=720; x=Q(N,6)
    assert x/4-Q(2,3)>0 and x*x/8-Q(2,3)*x-Q(N,2)-Q(2,3)>0
    assert Q(N,5184)-Q(29,216)-Q(35,18*N)-Q(1,2*N*N)>0
    log=[logs(a) for a in s_weights(719)[1:]]
    thresholds=[5,24,24,25,23,22,19,14,12,11]
    totals=[Q(0)]*4; mins=[None]*4; cnt=0
    for h,v in enumerate(log,1):
        totals=[x+y for x,y in zip(totals,v)]
        for k,t in enumerate((v[0],v[1]/v[0],v[2]/v[0],v[3]/v[0])):
            mins[k]=t if mins[k] is None else min(mins[k],t)
        X,Y,Z,W=totals; a,b,c,d=mins
        n0=thresholds[h-1] if h<=len(thresholds) else h
        x=X+(n0-h)*a
        p=[W-d*X,Z-c*X+d,(Y-b*X)/2+c,b/2,Q(1,24)]
        assert all(sum(p[j]*comb(j,k)*x**(j-k) for j in range(k,5))>=0 for k in range(5)),h
        if n0>max(4,h):
            D=lcm(*(q.denominator for v in log[:h] for q in v))
            tab=[[int(q*D) for q in v] for v in log[:h]]
            for n in range(max(4,h),n0):
                for comp in comps(n,h):
                    X,Y,Z,W=[sum(comp[j]*tab[j][k] for j in range(h)) for k in range(4)]
                    assert X**4+12*X*X*Y*D+12*Y*Y*D**2+24*X*Z*D**2+24*W*D**3>=0,(n,comp)
                    cnt+=1
    print(f'719 prefix polynomials and {cnt} complete-height compositions PASS')
    assert logs(s_weights(3)[3])[0]>0
    # Complete products can have negative coefficients above their total degree.
    a=s_weights(3);assert mul(mul(a[1],a[2]),a[3])[4]==-Q(1,8)
    print('degree-incompatible path obstruction N=3, [z^4]=-1/8; excluded by minor homogeneity')

def moment_diagnostic(N=40):
    # Independent literal polynomial recurrence, retaining every x degree.
    f=[ONE];m=[ONE]
    for n in range(1,N+1):
        h=[ZERO]*(n+1)
        for j,c in enumerate(f):
            for i in range(max(0,j+2-K),j+2):
                h[i]=add(h[i],sc(sh(c,j+1-i),comb(j+1,i)))
        for i in range(n-1,-1,-1):
            h[i]=add(h[i],sc(h[i+1],i+2))
        f=h;m.append(f[0])
    B,L=jacobi(N)
    v=[ONE]+[ZERO]*N
    for n in range(N+1):
        assert v[0]==m[n],(n,v[0],m[n])
        if n==N:break
        w=[ZERO]*(N+1)
        for j in range(n+1):
            w[j]=add(w[j],mul(v[j],B[j]))
            w[j+1]=add(w[j+1],v[j])
            if j:w[j-1]=add(w[j-1],mul(v[j],L[j]))
        v=w
    print(f'{N+1} independent quartic moment identities PASS')

if __name__=='__main__':
    proof_certificate();moment_diagnostic()

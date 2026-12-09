"""Diagnostics for integer_signed_cover_agent35.md, Python 3 + numpy.
Optional --hnf additionally uses sympy. These are finite checks, not the proof.
"""
import argparse
from math import gcd,lcm
import random
import numpy as np
H1=np.array([[-1,-1,1,-1],[1,-1,1,1],[-1,-1,-1,1],[1,-1,-1,-1]],dtype=np.int64)
H2=np.array([[-1,1,-1,1],[-1,-1,-1,-1],[1,1,-1,-1],[-1,1,1,-1]],dtype=np.int64)

def frames(u):
    u=np.array(u,dtype=np.int64)
    return 2*u,H1@u,H2@u

def valid(u,p):
    a,b,c,d=u
    return ((a%2==b%2==p and c%2!=d%2) or
            (c%2==d%2==p and a%2!=b%2)) and all(
            len(set(map(abs,v)))==4 and min(map(abs,v))>0 for v in frames(u))

def sample(p):
    while True:
        u=tuple(random.randint(-50,50) for _ in range(4))
        if valid(u,p): return u

def J(u,v):
    def g(x,y):
        a,b,c,d=x
        if a%2!=b%2:a,b,c,d=c,d,a,b
        return gcd(c,d,a+y*b)
    return lcm(*(gcd(g(u,i),g(v,j)) for i in (-1,1) for j in (-1,1)))

def force(m,p,shuffle):
    while True:
        a=random.randrange(-20,21)
        b=random.choice((a,-a))+m*random.randrange(-5,6)
        c=m*random.randrange(-20,21)
        d=m*random.randrange(-20,21)
        u=[a,b,c,d]
        if shuffle:random.shuffle(u)
        elif not (a%2==b%2==p and c%2!=d%2):continue
        if valid(u,p):return tuple(u)

def special(m,p):
    while True:
        if p==0:
            a=2*m*(2*random.randrange(-10,11)+1)
            b=4*m*random.randrange(-10,11)
            c=random.randrange(-20,21)
            d=c+m*(2*random.randrange(-10,11)+1)
            u=(a,b,c,d)
            if not c%m:continue
        else:u=tuple(m*random.randrange(-20,21) for _ in range(4))
        if valid(u,p):return u

def matrix(u,v,L,h):
    a=np.zeros((L+6,6*L),dtype=np.int64)
    for t,f in enumerate(frames(u)+frames(v)):
        a[L+t,t*L:(t+1)*L]=1
        centers=2*np.arange(L)+(1-f[0]%2)
        for i,s in enumerate(f):
            for sign in (-1,1):
                ind=((centers*(1 if i<2 else -1)+sign*s-1)//2)%L
                a[ind,t*L+np.arange(L)]+=1
    b=np.zeros(L+6,dtype=np.int64)
    for k in range(-24*h,24*h):b[k%L]+=1
    b[L:]=h
    return a,b

def solve2(a,b,k):
    """Exact solvability mod 2**k via least-valuation pivots.
    A pivot g=2**d divides all remaining entries. Odd scaling normalizes
    it; clear below it by row subtraction. Its variable can then satisfy
    the pivot row iff the right hand side is divisible by g, regardless
    of remaining variables. The zero column below needs no explicit deletion.
    """
    mod=2**k
    a=a.copy()%mod;b=b.copy()%mod
    n,m=a.shape;r=0
    while r<n:
        if not np.any(a[r:,:]):return not np.any(b[r:])
        for d in range(k):
            coords=np.argwhere(a[r:,:]%(2**(d+1))!=0)
            if len(coords):
                i,j=int(coords[0,0])+r,int(coords[0,1]);break
        g=2**d
        if i!=r:
            a[[i,r],:]=a[[r,i],:];b[[i,r]]=b[[r,i]]
        inv=pow(int(a[r,j]//g),-1,mod//g)
        a[r,:]=a[r,:]*inv%mod;b[r]=b[r]*inv%mod
        if b[r]%g:return False
        c=a[r+1:,j]//g
        a[r+1:,:]=(a[r+1:,:]-c[:,None]*a[r,:])%mod
        b[r+1:]=(b[r+1:]-c*b[r])%mod
        r+=1
    return True

def check(u,v,L,h):
    a,b=matrix(u,v,L,h)
    for k in range(1,7):
        assert solve2(a,b,k),(u,v,L,h,k)

def hnf_check():
    from sympy import Matrix
    from sympy.matrices.normalforms import hermite_normal_form
    u=(-1,8,4,6);v=(-7,-5,8,3);h=1;B=30
    f=frames(u)+frames(v);N=48*h
    centers=[(t,c) for t,vv in enumerate(f) for c in range(-B,B+1) if c%2!=vv[0]%2]
    slots=[[int((c if i<2 else -c)+s*a) for i,a in enumerate(f[t]) for s in (-1,1)] for t,c in centers]
    labels=sorted(set(range(-N+1,N,2))|set(x for ss in slots for x in ss))
    ri={v:i for i,v in enumerate(labels)};L=len(labels)
    A=[[0]*len(centers) for _ in range(L+6)]
    for j,((t,c),ss) in enumerate(zip(centers,slots)):
        A[L+t][j]=1
        for label in ss:A[ri[label]][j]+=1
    b=[int(-N<label<N) for label in labels]+[h]*6
    H=hermite_normal_form(Matrix(A))
    z=H.gauss_jordan_solve(Matrix(b))[0]
    assert H*z==Matrix(b) and all(x.q==1 for x in z)
    print("HNF",H.shape,"integer membership",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--hnf",action="store_true")
    args=parser.parse_args()
    random.seed(35)
    for L in (4,8,16,32,64):
        for _ in range(200):check(sample(0),sample(1),L,1)
        print("generic",L,200,flush=True)
    for seed,shuffle,n,powers in [(3501,False,10,(1,2,4,8)),(3502,True,50,(1,2,4))]:
        random.seed(seed)
        for m in (3,5,7,9,15):
            for mult in powers:
                count=0
                for _ in range(n):
                    u,v=force(m,0,shuffle),force(m,1,shuffle)
                    if gcd(*u,*v)!=1:continue
                    j=J(u,v);check(u,v,m*mult,j//gcd(j,3));count+=1
                print("forced",seed,m,mult,count,flush=True)
    random.seed(3503)
    for m in (3,5,7,9,15):
        for mult in (1,2,4,8):
            count=0
            for _ in range(20):
                u,v=special(m,0),special(m,1)
                if gcd(*u,*v)!=1:continue
                check(u,v,m*mult,1);count+=1
            print("mixed/zero",m,mult,count,flush=True)
    if args.hnf:hnf_check()

if __name__=="__main__":main()

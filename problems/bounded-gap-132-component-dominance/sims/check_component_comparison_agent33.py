"""Exact reduced transfer matrices and finite spectral comparison.
Every final certificate uses only integer arithmetic and strict Collatz bounds.
"""
from math import comb
from functools import lru_cache
from collections import Counter
import argparse

@lru_cache(None)
def catalan(n): return comb(2*n,n)//(n+1)

@lru_cache(None)
def w(s,c):
    if c==0: return int(s==1)
    if c>=s: return 0
    k=s-c-1
    return c*comb(2*k+c,k)//(2*k+c)

def matrices(m,p,q):
    D=q**m
    powers=[p**s*q**(m-s) for s in range(m+1)]
    W=[[w(s,c)*powers[s] for c in range(m)] for s in range(1,m+1)]
    P=[[0]*m]
    for row in W: P.append([a+b for a,b in zip(P[-1],row)])
    T=[P[m-a][:] for a in range(m)]
    G=[[0]*(m-1)]
    for j in range(1,m):
        qj=q**j; bj=catalan(j-1)*p**j
        g=[W[j-1][c-1]*p//q + bj*((P[m-j][c]-P[1][c])//qj) for c in range(1,m)]
        G.append([a+b for a,b in zip(G[-1],g)])
    R=[]
    for a in range(1,m):
        row=G[m-a][:]
        if a<m-1: row[a]+=powers[1]
        R.append(row)
    return T,R,D

def sign(M,D,steps=80):
    n=len(M); scale=10**30; v=[scale]*n
    for _ in range(steps):
        u=[sum(a*b for a,b in zip(row,v)) for row in M]
        if all(a<D*b for a,b in zip(u,v)):return -1,v
        if all(a>D*b for a,b in zip(u,v)):return 1,v
        z=max(u)
        if z==0:return -1,v
        v=[max(1,a*scale//z) for a in u]
    return 0,v

def certify(m,den=10**8):
    lo=den//4; hi=den
    want=1 if m>=5 else -1
    for _ in range(40):
        p=(lo+hi)//2
        T,R,D=matrices(m,p,den)
        s,u=sign(T,D);t,v=sign(R,D)
        if s==-want and t==want:
            assert all((sum(a*b for a,b in zip(row,u))-D*z)*s>0 for row,z in zip(T,u))
            assert all((sum(a*b for a,b in zip(row,v))-D*z)*t>0 for row,z in zip(R,v))
            return p,den
        if s<0: lo=p
        elif s>0:hi=p
        else:
            for k in (p-1,p+1,(lo+p)//2,(hi+p)//2):
                if not lo<k<hi:continue
                A,B,d=matrices(m,k,den);a,_=sign(A,d);b,_=sign(B,d)
                if a==-want and b==want:return k,den
            raise RuntimeError(('undecided',m,p))
        if hi-lo<=1:break
    raise RuntimeError(('not separated',m,lo,hi))

@lru_cache(None)
def av(n):
    if n==0:return ((),)
    return tuple(tuple(x+r for x in l)+(n,)+rr for r in range(n) for l in av(n-r-1) for rr in av(r))

def checks():
    for s in range(1,11):
        hist=Counter(s-l[0] if l else 0 for l in av(s-1))
        assert all(w(s,c)==hist[c] for c in range(s))
    for m in range(2,9):
        p,q=2,7;T,R,D=matrices(m,p,q)
        for a in range(1,m):
            hist=Counter()
            def walk(total,last,mult):
                if total:hist[last+1,total+1]+=mult
                for s in range(1,m-total):
                    if total==0 and s>m-a:continue
                    for c in range(s):
                        if w(s,c):walk(total+s,c,mult*w(s,c))
            walk(0,0,1)
            if a<m-1:hist[a+1,1]+=1
            for c in range(1,m):
                assert R[a-1][c-1]==sum(v*p**k*q**(m-k) for (d,k),v in hist.items() if d==c)
    print('PASS Catalan weights through 10 and exact return matrices through 8',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-m',type=int,default=60);args=ap.parse_args()
    checks()
    for m in range(2,args.max_m+1):
        p,q=certify(m);print(m,p,q,flush=True)

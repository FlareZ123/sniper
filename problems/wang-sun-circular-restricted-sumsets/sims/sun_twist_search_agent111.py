"""Exact cyclic words in prime-field semidirect cosets; affine normalization."""
from itertools import combinations
from math import isqrt
import sys

def prime(x): return x>1 and all(x%d for d in range(2,isqrt(x)+1))
def rotate(b,i,q): return ((b<<i)|(b>>(q-i)))&((1<<q)-1) if i else b
def sizes(A,q,lam,nmax):
    k=len(A)
    W=[[0]*k for _ in A]
    for i,a in enumerate(A): W[i][i]=1<<a
    c=1
    for n in range(2,nmax+1):
        c=c*lam%q
        V=[[0]*k for _ in A]
        for i in range(k):
            for j,b in enumerate(A):
                mask=0
                for l in range(k):
                    if l!=j: mask|=W[i][l]
                V[i][j]=rotate(mask,c*b%q,q)
        W=V
        mask=0
        for i in range(k):
            for j in range(k):
                if i!=j: mask|=W[i][j]
        yield n,mask.bit_count()

if __name__=='__main__':
    count=0
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 60
    for p in (5,7,11,13,17,19,23,29,31):
        for q in range(p+1,lim+1):
            if not prime(q) or (q-1)%p: continue
            for lam in range(2,q):
                if pow(lam,p,q)!=1: continue
                for k in (3,4):
                    if k==4 and q>60: continue
                    for rest in combinations(range(2,q),k-2):
                        A=(0,1)+rest
                        nmax=2*((p-1+k-3)//(k-2))+3
                        for n,z in sizes(A,q,lam,nmax):
                            b=min(p,n*(k-2)+(1 if n%2==0 else -2))
                            if z<b:
                                print('COUNTEREXAMPLE',p,q,lam,A,n,z,b,flush=True);raise SystemExit
                            if z>=p and n>=4:
                                # Retaining saturation at every later n isn't automatic. DP still checks all lengths.
                                pass
                        count+=1
            print('DONE',p,q,count,flush=True)
    print('NO COUNTEREXAMPLES',count,flush=True)

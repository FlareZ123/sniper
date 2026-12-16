"""Exact corroboration of the rank-binomial Hessian proof (not a proof of coverage).
No third-party packages. Enumerates all subsets of small binary and uniform matroids.
"""
from fractions import Fraction as Q
from math import comb
from random import Random

def C(n,k): return comb(n,k) if 0<=k<=n else 0

def rank_binary(cols, mask):
    pivots={}
    for i,c in enumerate(cols):
        if not (mask>>i)&1: continue
        while c:
            h=c.bit_length()-1
            if h in pivots: c ^= pivots[h]
            else: pivots[h]=c; break
    return len(pivots)

def check_psd(M):
    """Exact symmetric elimination, allowing zero pivots only for zero rows."""
    M=[[Q(v) for v in row] for row in M]
    for k in range(len(M)):
        d=M[k][k]
        assert d>=0, ('negative pivot',M,k)
        if d==0:
            assert all(M[k][j]==0 for j in range(k+1,len(M)))
            continue
        for i in range(k+1,len(M)):
            for j in range(i,len(M)):
                M[i][j]-=M[i][k]*M[k][j]/d
                M[j][i]=M[i][j]

def check_rank(n,r,p,s):
    full=(1<<n)-1
    coeff=[0]*(n+1)
    for A in range(full+1):
        k=A.bit_count(); R=r[full^A]; w=1
        for i in range(n):
            if (A>>i)&1:w*=p[i]
        for b in range(R+1):coeff[k+b]+=w*C(R,b)*s**b
    for j in range(1,n):
        assert j*coeff[j]**2>=(j+1)*coeff[j-1]*coeff[j+1]
    checks=0
    for B in range(full+1):
        es=[i for i in range(n) if (B>>i)&1]; R=r[B]
        for b in range(len(es)-1):
            pivot=C(R,b)
            if not pivot: continue
            H=[[0]*(len(es)+2) for _ in range(len(es)+2)]
            H[0][0]=pivot
            H[0][1]=H[1][0]=(R-b)*pivot
            H[1][1]=(R-b)*(R-b-1)*pivot
            for i,e in enumerate(es,2):
                Ri=r[B^(1<<e)]; ci=C(Ri,b)
                H[0][i]=H[i][0]=ci
                H[1][i]=H[i][1]=(Ri-b)*ci
                for j,f in enumerate(es[:i-2],2):
                    H[i][j]=H[j][i]=C(r[B^(1<<e)^(1<<f)],b)
            check_psd([[H[0][i]*H[0][j]-pivot*H[i][j]
                        for j in range(1,len(H))] for i in range(1,len(H))])
            checks+=1
    return checks

def main():
    rng=Random(10920261212); matroids=hess=0
    for n in range(2,8):
        for R in range(n+1):
            r=[min(R,b.bit_count()) for b in range(1<<n)]
            hess+=check_rank(n,r,[Q(rng.randrange(9),rng.randrange(1,9)) for _ in range(n)],Q(rng.randrange(9),rng.randrange(1,9)))
            matroids+=1
        for _ in range(12):
            cols=[rng.randrange(1<<rng.randrange(1,n+1)) for _ in range(n)]
            r=[rank_binary(cols,b) for b in range(1<<n)]
            hess+=check_rank(n,r,[Q(rng.randrange(9),rng.randrange(1,9)) for _ in range(n)],Q(rng.randrange(9),rng.randrange(1,9)))
            matroids+=1
    assert Q(5,3)**2 < 4*Q(7,9)
    print(f'{matroids} exact matroids/weight vectors, {hess} exact Hessian Schur complements, ULC obstruction PASS')
if __name__=='__main__': main()

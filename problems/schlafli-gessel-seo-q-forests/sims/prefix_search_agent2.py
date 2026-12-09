"""Exact coefficientwise counterexample search for B(q), packed integer method."""
from math import comb,prod,factorial
from functools import lru_cache
from itertools import combinations,permutations
import random

def run(n,samples=2000,kmax=4):
    bound=max(prod(2*i-1 for i in range(1,h+1))*comb(h-1,j-1)*comb(n+j,h+j) for h in range(1,n+1) for j in range(1,h+1))
    b=(factorial(kmax)*bound**kmax).bit_length()+2
    q=1<<b;mask=q-1;half=q>>1
    @lru_cache(None)
    def G(a,c,step=1):
        if c<0 or c>a:return 0
        if c==0 or c==a:return 1
        return G(a-1,c,step)+(G(a-1,c-1,step)<<(b*step*(a-c)))
    @lru_cache(None)
    def O(h):
        return prod(((1<<(b*(2*i-1)))-1)//(q-1) for i in range(1,h+1))
    @lru_cache(None)
    def B(h,j):
        if h<j:return 0
        p=sum((-1)**k*(G(h-1,k,2)*G(h-1-k,j-1)*G(n+h-k,2*h)<<(b*k*(k+j+1))) for k in range(h-j+1))
        return (O(h)*p)<<(b*(h*h-j*(h-j)))
    def det(I,J):
        k=len(I)
        return sum((-1)**sum(a>b for t,a in enumerate(P) for b in P[t+1:])*prod(B(I[t],J[a]) for t,a in enumerate(P)) for P in permutations(range(k)))
    def nonnegative(x):
        if x<0:return False
        while x:
            if x&mask>=half:return False
            x>>=b
        return True
    rng=random.Random(28677+n); tested=0
    for k in range(2,kmax+1):
        if n<=12 and k==2:
            pairs=((I,J)for I in combinations(range(1,n+1),k)for J in combinations(range(1,n+1),k))
        else:
            pairs=((tuple(sorted(rng.sample(range(1,n+1),k))),tuple(sorted(rng.sample(range(1,n+1),k)))) for _ in range(samples))
        c=0
        for I,J in pairs:
            if any(i<j for i,j in zip(I,J)):continue
            v=det(I,J)
            if not nonnegative(v):print('FAIL',n,k,I,J,flush=True);return False
            c+=1;tested+=1
        print('n',n,'k',k,'checks',c,'packing bits',b,flush=True)
    return True
if __name__=='__main__':
    for n in (8,10,12,14,16):
        if not run(n,1000):break

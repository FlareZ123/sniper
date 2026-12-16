from fractions import Fraction
from itertools import combinations_with_replacement, product
from functools import lru_cache
from math import gcd,lcm
from ramsey_folded_agent27 import vals,obstruction

@lru_cache(None)
def six_offsets(m,n):
    zero=(0,)*n;cycles=[]
    def rec(path):
        u=path[-1]
        if len(path)==6:
            if sum(min(x,m-x) for x in u)==1:
                if path[1]<path[-1]: cycles.append(tuple(path))
            return
        for i in range(n):
            for s in (-1,1):
                v=list(u);v[i]=(v[i]+s)%m;v=tuple(v)
                if v not in path and sum(min(x,m-x) for x in v)<=6-len(path):rec(path+[v])
    rec([zero]);return cycles

def walk(m,M,w):
    q=w.denominator;A=int(M*w)
    signs=[1]*m if m%q==0 else [1,-1]*((m-q)//2)+[1]*q
    z=0;W=[]
    for s in signs:
        W.append(z);z=(z+s*A)%M
    assert z==0 and len(set(W))==q
    return W

def brute_bad_offsets(m,w):
    n=len(w);M=lcm(*(x.denominator for x in w));W=[walk(m,M,x) for x in w]
    mask=(1<<M)-1;even=sum(1<<r for r in range(0,M,2))
    E=[((even>>s)|(even<<(M-s)))&mask for s in range(M)]
    bad=0
    # Actual translated simple cycles, not quotient classification.
    for x in product(range(m),repeat=n):
        U=[[W[i][(x[i]+j)%m] for j in range(m)] for i in range(n)]
        for cyc in six_offsets(m,n):
            yes=mask;no=mask
            for v in cyc:
                s=sum(U[i][v[i]] for i in range(n))%M
                yes &= E[s]; no &= mask^E[s]
                if not (yes|no):break
            bad|=yes|no
            if bad==mask:return bad
    return bad

def predicted_bad_offsets(m,w):
    n=len(w);M=lcm(*(x.denominator for x in w));mask=(1<<M)-1
    if obstruction(m,w) in ('rectangle','opposite cube corners','adjacent cube corners'):return mask
    A=[int(M*x) for x in w];bad=0
    for i in range(n):
        if m%w[i].denominator==0:continue
        g=gcd(M,*(x for j,x in enumerate(A) if i!=j))
        L=A[i]+max(x for j,x in enumerate(A) if i!=j)-M
        if L<=0:continue
        if L>=g:return mask
        residues={r%g for r in range(M-L,M)}
        for b in range(M):
            if b%g in residues:bad|=1<<b
    return bad

if __name__=='__main__':
    total=0;offsets=0
    for m in (5,7):
        for n in (2,3):
            for w in combinations_with_replacement(vals(m),n):
                got=brute_bad_offsets(m,w);want=predicted_bad_offsets(m,w)
                assert got==want,(m,w,got,want)
                M=lcm(*(x.denominator for x in w))
                assert (got==(1<<M)-1)==bool(obstruction(m,w)),(m,w)
                total+=1;offsets+=M
            print('passed m,n',m,n,'cumulative',total,offsets,flush=True)
    print('verified tuples:',total,'offsets:',offsets)

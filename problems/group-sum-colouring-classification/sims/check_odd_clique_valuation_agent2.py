from itertools import combinations
from random import Random
from math import prod

def v2(x):
    if not x:return 10**9
    x=abs(x);return (x&-x).bit_length()-1

def falling(m,k):return prod(m-j for j in range(k)) if k<=m else 0

def literal(m,parents,marks):
    n=len(parents);z=0
    for s in range(1<<n):
        w=1
        for i,N in enumerate(parents):
            same=(N&s).bit_count() if s>>i&1 else (N&~s).bit_count()
            w*=m-same
            if not w:break
        z+=(-1 if (s&marks).bit_count()%2 else 1)*w
    return z

def run():
    checked=0
    for m in range(1,257):
        b=v2(m)
        for k in range(1,min(2*m,2**(b+1),32)+1):
            d=b+v2(prod(range(1,k)))
            weights=[falling(m,a)*falling(m,k-a) for a in range(k+1)]
            assert all(v2(w)>=d for w in weights)
            assert v2(falling(2*m,k))==d+1
            checked+=1
    rng=Random(4085);tests=0
    for _ in range(180):
        m=rng.choice([2,4,8,12,16,24,32]);b=v2(m)
        k=rng.randint(1,min(8,2*m,2**(b+1)))
        parents=[(1<<i)-1 for i in range(k)]
        cliques=[sum(1<<j for j in C) for d in range(1,k+1,2) for C in combinations(range(k),d)]
        for i in range(k,rng.randint(k,13)+1):
            options=[N for N in cliques if N.bit_count()<2*m]
            N=rng.choice(options);parents.append(N)
            for sub in range(1<<i):
                if sub&~N==0 and sub.bit_count()%2==0:cliques.append(sub|(1<<i))
        n=len(parents);mask=rng.randrange(1<<n)
        if mask.bit_count()%2:mask^=1
        z=literal(m,parents,mask)
        assert v2(z)==v2(falling(2*m,k)),(m,k,parents,mask,z)
        tests+=1
    print('PASS',checked,'root arithmetic cases;',tests,'literal odd-clique graphs')
if __name__=='__main__':run()

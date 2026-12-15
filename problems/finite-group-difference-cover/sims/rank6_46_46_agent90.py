"""Exact integer count certificate; no factor-assignment search."""
from itertools import combinations, permutations
def parts(n,m):
    if n==0:
        yield ()
    for x in range(min(n,m),0,-1):
        for p in parts(n-x,x):
            yield (x,)+p
def walsh(x):
    x=list(x);step=1
    while step<len(x):
        for i in range(0,len(x),step*2):
            for j in range(i,i+step):
                x[j],x[j+step]=x[j]+x[j+step],x[j]-x[j+step]
        step*=2
    return x
def configs():
    for p in parts(17,17):
        if sum(x*x for x in p)<83 or len(p)<5:
            continue
        k=len(p)
        for r in range(4,min(k-1,5)+1):
            if k>2**r:
                continue
            base=[0]+[1<<i for i in range(r)]
            pool=[i for i in range(2**r) if i not in base]
            seen=set();tails=set(permutations(p[1:]))
            for extras in combinations(pool,k-r-1):
                supp=base+list(extras)
                for tail in tails:
                    weights=(p[0],)+tail
                    shift=0
                    for a,w in zip(supp,weights):
                        if w%2:
                            shift^=a
                    f=[0]*32
                    for a,w in zip(supp,weights):
                        f[a^shift]=w
                    seen.add(tuple(f))
            yield from sorted(seen)
def main():
    n=scalar=origin=dot=0
    seen=set()
    for F in configs():
        assert F not in seen
        seen.add(F);n+=1
        Z=walsh(F);L=Z[1:].count(9);K=Z[1:].count(-15)
        f=sum(a*a for a in F);P=max(F)
        assert sum(F)==17 and all(z%4==1 for z in Z)
        for l in range(L+1):
            for k in range(K+1):
                if (l+k)%2 or l+k<2*(P-2) or 3*l+k<20 or f+25-2*l-6*k<96:
                    continue
                scalar+=1
                if 2+(l-k)//2<F[0]+1:
                    continue
                origin+=1
                if 68+9*l+15*k<2*(f+F[0]):
                    continue
                dot+=1
    print("SUMMARY",n,scalar,origin,dot)
    assert (n,scalar,origin,dot)==(11300,87,42,0)
if __name__=="__main__":
    main()

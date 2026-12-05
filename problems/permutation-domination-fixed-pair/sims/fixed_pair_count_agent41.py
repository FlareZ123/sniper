from math import comb, factorial
from functools import lru_cache
from itertools import permutations, combinations

@lru_cache(None)
def A(n):
    return factorial(n)-sum(A(w-1)*factorial(n-w) for w in range(1,n+1))

@lru_cache(None)
def R(m,rectangles):
    coeff=[1]
    for a,b in rectangles:
        q=[comb(a,j)*comb(b,j)*factorial(j) for j in range(min(a,b)+1)]
        nxt=[0]*(len(coeff)+len(q)-1)
        for i,x in enumerate(coeff):
            for j,y in enumerate(q): nxt[i+j]+=x*y
        coeff=nxt
    return sum((-1)**j*x*factorial(m-j) for j,x in enumerate(coeff))

@lru_cache(None)
def D(n,u,v):
    assert 1<=u<v<=n
    a,b,c=u-1,v-u-1,n-v
    total=0
    for p,q in combinations(range(1,n+1),2):
        l,h,r=p-1,q-p-1,n-q
        total+=R(n-2,((a,l),(b,h),(c,r)))
        total+=R(n-2,((a,l),(c,r)))
    return total

@lru_cache(None)
def F(n,u,v):
    return (D(n,u,v)
        -sum(A(w-1)*D(n-w,u-w,v-w) for w in range(1,u))
        -sum(A(w-1)*factorial(n-w) for w in range(u,v+1))
        -sum(F(w-1,u,v)*factorial(n-w) for w in range(v+1,n+1)))

@lru_cache(None)
def closed_F(n,u,v):
    return A(n)-sum((1 if l==0 else -A(l-1))*(1 if h==n+1 else -A(n-h))*(factorial(h-l-1)-D(h-l-1,u-l,v-l)) for l in range(u) for h in range(v+1,n+2))

def check(n):
    pairs=list(combinations(range(1,n+1),2)); d=dict.fromkeys(pairs,0); f=d.copy(); a=0
    allmask=(1<<n)-1
    for perm in permutations(range(1,n+1)):
        pos=[0]*(n+1)
        for i,x in enumerate(perm): pos[x]=i
        masks=[0]+[(1<<(x-1))|sum(1<<(y-1) for y in range(1,n+1) if (x-y)*(pos[x]-pos[y])<0) for x in range(1,n+1)]
        no_universal=all(m!=allmask for m in masks[1:]); a+=no_universal
        for u,v in pairs:
            if masks[u]|masks[v]==allmask:
                d[u,v]+=1; f[u,v]+=no_universal
    assert a==A(n),(n,a,A(n))
    for u,v in pairs:
        assert d[u,v]==D(n,u,v),(n,u,v,d[u,v],D(n,u,v))
        assert f[u,v]==F(n,u,v)==closed_F(n,u,v),(n,u,v,f[u,v],F(n,u,v),closed_F(n,u,v))
    return a,sum(d.values()),sum(f.values())

if __name__=='__main__':
    import sys
    for n in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 9):
        print(n,*check(n),flush=True)

"""Exact middle-size diagnostics for mixed-component deletion.
The infinite proof uses character sums and Dirichlet nonvanishing.
"""
from itertools import product, combinations
from math import comb, gcd, lcm, prod
from middle_cyclic_pureodd22 import group


def expected(f,A,B,x):
    N=f[0];m=prod(f[1:]);b=x[0];c=x[1:]
    if any((2*t+a)%d for t,a,d in zip(c,B,f[1:])):return False
    if (2*b-N//2+A)%N==0:return True
    d=m//3
    while d>0 and d%5==0:d//=5
    cyclic=lcm(*f[1:])==m
    order=lcm(*(q//gcd(q,v) for q,v in zip(f[1:],B)))
    return N>=8 and A==N//2 and m%3==0 and d==1 and cyclic and order==5 and b in (N//4,3*N//4)


def profile(f,G,ix,add,shift,A,B):
    n=len(G);k=n//2-1;a=ix[(A,)+B];U=[i for i in range(n) if i not in (0,a)]
    dp=[[0]*n for _ in range(k+1)];dp[0][0]=1
    for y in U:
        sy=shift[y]
        for j in range(k,0,-1):
            prev=dp[j-1];dp[j]=[v+prev[z] for v,z in zip(dp[j],sy)]
    eligible=[x for x,v in enumerate(dp[k]) if v>0]
    for y in U:
        sy=shift[y];survive=[]
        for x in eligible:
            z=x; r=0
            for j in range(1,k+1):
                z=sy[z];r+=(-1)**(j-1)*dp[k-j][z]
            if 2*r==dp[k][x]:survive.append(x)
        eligible=survive
    expect=[i for i,x in enumerate(G) if expected(f,A,B,x)]
    assert eligible==expect,(f,A,B,[G[x] for x in eligible],[G[x] for x in expect])
    if n==12:
        counts=[0]*n;R=[[0]*n for _ in range(n)]
        for block in combinations(U,k):
            t=0
            for y in block:t=add[t][y]
            counts[t]+=1
            for y in block:R[y][t]+=1
        assert counts==dp[k]
        assert [x for x,v in enumerate(counts) if v and all(2*R[y][x]==v for y in U)]==eligible
    return n,len(eligible),min(dp[k][x] for x in eligible)


def scalar_checks():
    count=0
    for r in range(5,1000):
        assert 3**r>9*r*r;count+=1
    for m in range(15,302,2):
        q=m//3
        if q%2==0:q-=1
        assert comb(m-1,(m-1)//2)>(m*m-1)*comb(q-1,(q-1)//2);count+=1
    # Exact half-sign Fourier support at q=20. All characters are chi4^a times
    # chi5^b, with chi5(2)=i. Record the Gaussian-integer coefficients.
    pow2={pow(2,b,5):b for b in range(4)}
    for a,b in product(range(2),range(4)):
        c=[0,0,0,0]
        for u in range(1,20):
            if gcd(u,20)!=1:continue
            j=(2*a*((u%4-1)//2)+b*pow2[u%5])%4
            c[j]+=1 if u<10 else -1
        value=(c[0]-c[2],c[1]-c[3])
        assert (value!=(0,0))==(a==1 and b==2)
        # Only a=1 occurs in the anti-primary-shift subspace.
        if a==1 and value!=(0,0):assert (2*a+b*pow2[3])%4==0
        count+=1
    return count


def main(large=False):
    types=[(4,3),(4,5),(4,7),(4,9),(4,3,3),(4,11),(4,13),(4,15),(4,21),(4,25),(4,27),(4,9,3),
           (8,3),(8,5),(8,7),(8,9),(8,3,3),(8,15),(8,21),(8,25),(8,3,5),(8,3,7),
           (16,3),(16,5),(16,9),(16,15),(32,3)]
    directions=profiles=positive=extras=0;least=None
    for f in types:
        G,ix,add,shift=group(f);N=f[0]
        reps=list(product(*[sorted({gcd(x,q)%q for x in range(q)}) for q in f[1:]]))
        if len(G)<=36:reps=list(product(*map(range,f[1:])))
        for h in range(1,N.bit_length()-1):
            for B in reps:
                if not any(B):continue
                q,p,z=profile(f,G,ix,add,shift,2**h,B);profiles+=q;positive+=p;directions+=1;extras+=p-2
                least=z if least is None else min(least,z)
    # High-order and noncyclic contrasts, not part of small profile selection.
    extra=[((4,75),2,(15,)),((8,75),4,(15,)),((8,3,5,5),4,(0,1,0)),
           ((8,45),4,(9,)),((8,105),4,(21,))]
    if not large:extra=[]
    for f,A,B in extra:
        G,ix,add,shift=group(f)
        q,p,z=profile(f,G,ix,add,shift,A,B);profiles+=q;positive+=p;directions+=1;extras+=p-2
        least=z if least is None else min(least,z)
    print('scalar checks PASS',scalar_checks())
    print('exact DP PASS: types, directions, profiles, positive, extra, minimum block count',len(types)+len(extra),directions,profiles,positive,extras,least)

if __name__=='__main__':
    import sys
    main('--large' in sys.argv)

"""Exact finite-field diagnostic of the central connected-ideal residue lemma.
Not a premise of the general proof. Only small path examples are enumerated.
"""
from random import Random
from functools import lru_cache
from collections import Counter
from math import isqrt

rng = Random(320042)

def prime(n):
    return n >= 2 and all(n % p for p in range(2, isqrt(n)+1))

def primitive_root_order(k):
    ell = k+1
    while not prime(ell):
        ell += k
    pp = [p for p in range(2,k+1) if k%p==0 and prime(p)]
    for a in range(2,ell):
        z = pow(a,(ell-1)//k,ell)
        if all(pow(z,k//p,ell)!=1 for p in pp):
            return ell,z
    raise AssertionError('no primitive root')

def path(A,B,T,c):
    # A,B outer cumulative masses; T inner cumulative masses on right.
    s=sum(T); d=A[0]+B[0]-s; D=s+d
    L=len(A); R=len(B); Q=len(T)
    w = [A[0]] + [v-u for u,v in zip(A,A[1:])] + [s-A[-1],c]
    w += [v-u for u,v in reversed(list(zip(T,T[1:])))]
    w += [T[0]-B[-1]] + [v-u for u,v in reversed(list(zip(B,B[1:])))] + [B[0]]
    signs = [-1]*L+[1]+[-1]*Q+[1]*R
    assert len(w)==len(signs)+1 and min(w)>0
    n=len(w); M=sum(w)
    edges=[(i,i+1) if sig==1 else (i+1,i) for i,sig in enumerate(signs)]
    E=[w[i]+M*(1-sum(u==i for u,v in edges)) for i in range(n)]
    assert sum(E)==2*M and M==s+T[-1]+c
    return E,edges,M,D,d

def verify(A,B,T,c):
    E,edges,M,D,d=path(A,B,T,c); n=len(E); s=sum(T)
    ideals={}
    for i in range(n):
        for j in range(i,n):
            S=frozenset(range(i,j+1))
            if all(not(v in S and u not in S) for u,v in edges):
                ideals[S]=sum(E[t] for t in S)
    expected=Counter([s,*T,2*M]+[M-a for a in A]+[M-b for b in B]
                     +[-(M-s+a) for a in A]+[-(M-t+b) for t in T for b in B]
                     +[-(a+b) for a in A for b in B])
    assert Counter(ideals.values())==expected, (A,B,T,c,ideals,expected)
    if not (M<2*D and 2*M!=3*D and M-D not in A[1:] and M-D not in B[1:]):
        return None
    I=frozenset(range(1,n-1)); singular=[S for S,k in ideals.items() if k%D==0]
    J=I
    if A[0]==M-D:
        J=I|{n-1}
    elif B[0]==M-D:
        J=I|{0}
    assert set(singular)=={I,J}, (A,B,T,c,singular,I,J)
    assert ideals[I]==-D
    if J!=I: assert ideals[J]==D
    ell,z=primitive_root_order(D)
    def inv_factor(k):
        return pow((1-pow(z,k,ell))%ell,-1,ell)
    def compatible(X,Y):
        return X<=Y or Y<=X or not(X&Y)
    remaining=[S for S in ideals if S not in singular and all(compatible(S,K) for K in singular)]
    weights=[pow(z,ideals[S],ell)*inv_factor(ideals[S])%ell for S in remaining]
    masks=[sum(1<<j for j,T0 in enumerate(remaining) if i!=j and not compatible(S,T0)) for i,S in enumerate(remaining)]
    @lru_cache(None)
    def laminar_sum(mask):
        if not mask: return 1
        i=(mask&-mask).bit_length()-1
        rest=mask^(1<<i)
        return (laminar_sum(rest)+weights[i]*laminar_sum(rest&~masks[i]))%ell
    # (1-X^D) z_J/(1-z_J) at a primitive D root is +1 or -1.
    actual=-laminar_sum((1<<len(remaining))-1)%ell
    # Formula from the internal edge-product at z_J=1, and outside singletons.
    expected=-1
    lo,hi=min(J),max(J)
    for u,v in edges:
        if u not in J or v not in J: continue
        K=frozenset(range(lo,u+1) if u<v else range(u,hi+1))
        if J!=I and K==I: continue
        expected=expected*inv_factor(sum(E[t] for t in K))%ell
    for t in set(range(n))-J:
        expected=expected*inv_factor(E[t])%ell
    assert actual==expected and actual!=0,(A,B,T,c,ell,z,actual,expected)
    return 'double' if I!=J else 'simple'

counts=Counter(); geom=0
for _ in range(3500):
    Q=rng.choice([1,3]); d=rng.randrange(2,16)
    T=sorted(rng.sample(range(3*d+2,6*d+10),Q)); s=sum(T)
    b=rng.randrange(d+1,T[0]); a=s+d-b
    A=[a]+sorted(rng.sample(range(a+1,s),min(rng.randrange(4),s-a-1)))
    B=[b]+sorted(rng.sample(range(b+1,T[0]),min(rng.randrange(4),T[0]-b-1)))
    # Force integral extension f, then add some exact collision samples even
    # when f is not integral (the pole lemma is independent of it).
    c0=(-s-T[-1])%d or d
    c=rng.choice([c0,c0+d,a-T[-1]+d,b-T[-1]+d,rng.randrange(1,2*d+1)])
    if c<=0: continue
    geom+=1; tag=verify(A,B,T,c)
    if tag: counts[tag]+=1
print('connected-ideal exponent classifications:',geom)
print('nonzero finite-field central top coefficients:',dict(counts))
assert counts['simple']>500 and counts['double']>50

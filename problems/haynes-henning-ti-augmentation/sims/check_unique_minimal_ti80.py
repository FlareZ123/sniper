#!/usr/bin/env python3
"""Literal unique-minimal-neighborhood block checks."""
from check_rank_three_saturation80 import bits, costs, quotient_expand
from check_higher_rank_saturation80 import exact_transversal, strong_parts
from fractions import Fraction
import random,itertools,math

def check_twinfree_blocks_full(adj,A):
    n=len(adj);B=((1<<n)-1)^A
    N=[adj[x] for x in bits(A)]
    assert min(map(int.bit_count,adj))>=3
    minimal=[e for e in N if not any(z!=e and z&e==z for z in N)]
    if len(set(minimal))!=len(minimal):return None
    S=strong_parts(adj,A,min_first=True)
    s=S.bit_count()
    blocks=[adj[x] for x in bits(S)]
    assert all(N.count(adj[x])==1 for x in bits(S))
    B0=B
    for block in blocks:B0&=~block
    U=0
    for y in bits(B0):U|=adj[y]&A
    W=A^(S|U)
    F=sum(1<<y for y in bits(B^B0) if not adj[y]&U)
    u,w,b0,f=map(int.bit_count,[U,W,B0,F]);g=B.bit_count()-b0-f
    for x in bits(W):
        assert sum(bool(adj[x]&block) for block in blocks)>=2
    R=exact_transversal(n,[adj[y]&W for y in bits(F)])
    J=(S|B0|W)^R
    assert costs(adj,J)[1:]==(R.bit_count(),0)
    k=n//6
    P=S|exact_transversal(n,[adj[y]&U for y in bits(B0)])
    J2=(A^P)|sum(1<<y for y in bits(B) if not adj[y]&~P)
    easy=min(R.bit_count(),(costs(adj,J2)[0]+1)//2)<=k
    if s==1:
        assert easy and w==0
        return s,0,False,len(set(N))<len(N)
    p=Fraction(11,20);q=1-p
    K=(11*s)//20;theta=p*s-K
    delta=(s*p*q-theta*(1-theta))/(s*(s-1))
    expectation=Fraction(0)
    low=2*n
    checks=0
    for j,prob in [(K,1-theta),(K+1,theta)]:
        if not prob:continue
        for inds in itertools.combinations(range(s),j):
            C=0
            for z in inds:C|=blocks[z]
            M=(B^C)|sum(1<<x for x in bits(A) if not adj[x]&~C)
            L,D,F_=costs(adj,M)
            assert D==0
            expectation+=prob*L/math.comb(s,j)
            low=min(low,L);checks+=1
    assert expectation<=q*(s+u)+(q*q-delta)*w+(p*p-delta)*f
    assert easy or low<=2*k
    return s,checks,not easy,len(set(N))<len(N)

def main():
    rng=random.Random(80122029)
    valid=total=checks=hard=dup=nontrivial=0
    for k in range(5000):
        a=rng.randrange(3,19);b=rng.randrange(3,19)
        es=[sum(1<<x for x in rng.sample(range(a),rng.randrange(3,a+1))) for y in range(b)]
        for x in range(a):
            inds=[j for j,e in enumerate(es) if not e>>x&1]
            z=b-len(inds)
            if z<3:
                for j in rng.sample(inds,3-z):es[j]|=1<<x
        adj,_=quotient_expand(a,es,[1]*a);A=(1<<a)-1
        for Q in (A,((1<<len(adj))-1)^A):
            total+=1
            z=check_twinfree_blocks_full(adj,Q)
            if z is not None:
                valid+=1;checks+=z[1];hard+=z[2];dup+=z[3];nontrivial+=z[0]>1
    print("random PASS",total,valid,nontrivial,checks,hard,dup)
    rng=random.Random(80122030)
    structured=[0,0,0,0,0]
    for k in range(2500):
        s=rng.randrange(2,9);w=rng.randrange(max(3,s//2),3*s+1);b=3*s
        A=s+w
        es=[1<<(j//3) for j in range(b)]
        for x in range(s,A):
            d=rng.randrange(4,min(b,7)+1)
            for j in rng.sample(range(b),d):es[j]|=1<<x
        for j in range(b):
            while es[j].bit_count()<3:es[j]|=1<<rng.randrange(s,A)
        adj,_=quotient_expand(A,es,[1]*A)
        z=check_twinfree_blocks_full(adj,(1<<A)-1)
        if z:
            structured[0]+=1;structured[1]+=z[0]>1;structured[2]+=z[1];structured[3]+=z[2];structured[4]+=z[3]
    print("structured PASS",structured)
if __name__=="__main__":main()

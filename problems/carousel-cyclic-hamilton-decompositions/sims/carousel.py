"""Construct cyclic Hamilton decompositions using quotient starters.
No external packages required. Run python3 carousel.py --test.
"""
from collections import Counter, defaultdict
from itertools import chain
from math import gcd, isqrt
import argparse


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))


def w(n):
    return [i//2 if i%2==0 else n-1-i//2 for i in range(n)]


def walecki(k, scale):
    h=k//2
    P=w(h+1)+[2*h-x for x in reversed(w(h))]
    assert len(P)==k and len(set(P))==k
    return [scale*(b-a)%k for a,b in zip(P,P[1:]+P[:1])]


def zigzag(k, scale):
    h=k//2
    P=[0]+list(chain.from_iterable((i,-i) for i in range(1,h+1)))
    return [scale*(b-a)%k for a,b in zip(P,P[1:]+P[:1])]


def verify(n, blocks):
    D=list(range(1,n//2+1))
    assert sorted(chain.from_iterable(blocks))==D,(n,'partition')
    for B in blocks:
        k=len(B)
        assert n%k==0 and gcd(sum(B),n)==k,(n,B,k,gcd(sum(B),n))
        x=0;seen={0}
        for v in B[:-1]:
            x=(x+v)%k
            assert x not in seen,(n,B,x)
            seen.add(x)
        assert (x+B[-1])%k==0
    return True


def fill(n, b, residues, reserve=(), prioritize=None):
    used=set(reserve); B=[]
    if prioritize is None: prioritize=lambda a: a%(n//b)!=0
    for r in residues:
        poss=[a for a in range(r,n//2+1,b) if a not in used]
        a=min(poss,key=prioritize)
        B.append(a);used.add(a)
    return B,used


def build_3q(q):
    assert q>=11 and prime(q)
    n=3*q; h=q//2; S={3*j%q for j in range(1,h+1)}
    if q==11:
        B=[15,10,9,16,3,4,8,6,13,12,14]; C=[11,2,5]
    elif q==13:
        B=[18,11,12,17,6,10,5,3,7,9,14,15,16]; C=[13,1,4]
    else:
        out=[r for r in range(1,h+1) if r not in S]
        C=[q]+out[:2]
        B,used=fill(n,q,walecki(q,3),C)
        if sum(B)%3==0:
            for i,a in enumerate(B):
                cand=[v for v in range(a%q,n//2+1,q) if v not in used and a%3 and v%3]
                if cand:
                    B[i]=cand[0]; break
    blocks=[B,C]+[[a] for a in sorted(set(range(1,n//2+1))-set(B)-set(C))]
    verify(n,blocks);return blocks


def build_5q(q):
    assert q>=7 and prime(q)
    n=5*q;h=q//2; j=(3*q+9)//10
    C0=[q,2*q,q-5,2*q-5,4*q-5*j]
    # Match the five-block to the scaled zigzag residue sequence.
    pool=defaultdict(list)
    for a in C0:pool[a%5].append(a)
    C=[pool[r].pop() for r in zigzag(5,(-q*pow(2,-1,5))%5)]
    R=zigzag(q,(-5*pow(2,-1,q))%q)
    B,used=fill(n,q,R,C)
    if sum(B)%5==0:
        for i,a in enumerate(B):
            cand=[v for v in range(a%q,n//2+1,q) if v not in used and a%5 and v%5]
            if cand:
                B[i]=cand[0];break
    blocks=[B,C]+[[a] for a in sorted(set(range(1,n//2+1))-set(B)-set(C))]
    verify(n,blocks);return blocks


def build_3power(q,s):
    assert prime(q) and q>=5 and s>=2
    b=q**s; n=3*b;h=b//2;D=set(range(1,n//2+1));S={3*j%b for j in range(1,h+1)}
    B,used=fill(n,b,walecki(b,3),prioritize=lambda a:(a%3!=0,a%3==b%3))
    if sum(B)%3==0:
        for i,a in enumerate(B):
            if a%b>h or a%b in S or a%q==0:continue
            cand=[v for v in range(a%b,n//2+1,b) if v not in used]
            if cand:
                used.remove(a);used.add(cand[0]);B[i]=cand[0];break
    assert sum(B)%3!=0
    blocks=[B]
    rem=D-used
    for r in (1,2):
        N=sorted(a for a in rem if a%3==r and a%q==0)
        U=sorted(a for a in rem if a%3==r and a%q!=0)
        assert len(U)>=len(N)//2+(2 if len(N)%2 else 0)
        if len(N)%2:
            a=N.pop();ii,jj=next((i,j) for i in range(len(U)) for j in range(i+1,len(U)) if (U[i]+U[j])%q!=0)
            c=U.pop(jj);d=U.pop(ii);blocks.append([a,c,d])
        while N:
            blocks.append([N.pop(),N.pop(),U.pop()])
        blocks.extend([a] for a in U)
    verify(n,blocks);return blocks


def build_ppower(p,q,s):
    """p >= 5, p < q primes, s >= 2."""
    assert 5<=p<q and prime(p) and prime(q) and s>=2
    b=q**s;n=p*b;h=b//2
    D=set(range(1,n//2+1));S={p*j%b for j in range(1,h+1)}
    R=walecki(b,p);used=set();B=[];load=Counter();fillers=[]
    for r in R:
        poss=[a for a in range(r,n//2+1,b) if a not in used]
        req=[a for a in poss if a%p==0]
        if req:
            assert len(req)==1
            a=req[0]
        else:
            a=min(poss,key=lambda a:(load[a%p],a))
            load[a%p]+=1;fillers.append(len(B))
        B.append(a);used.add(a)
    if sum(B)%p==0:
        for i in fillers:
            a=B[i]
            cand=[v for v in range(a%b,n//2+1,b) if v not in used and v%p]
            if cand:
                used.remove(a);used.add(cand[0]);B[i]=cand[0];break
    assert gcd(sum(B),n)==b
    blocks=[B]; rem=defaultdict(list)
    for a in D-used:rem[a%p].append(a)
    assert not rem[0]
    for r in range(1,p):
        N=sorted(a for a in rem[r] if a%q==0)
        U=sorted(a for a in rem[r] if a%q!=0)
        while len(N)>=p-1:
            T=[N.pop() for _ in range(p-1)]+[U.pop()]
            blocks.append(T)
        if N:
            k=p-len(N);T=N+[U.pop() for _ in range(k-1)]
            j=next(j for j,a in enumerate(U) if (sum(T)+a)%q)
            blocks.append(T+[U.pop(j)])
        blocks.extend([a] for a in U)
    verify(n,blocks);return blocks


def test():
    count=0;largest=0;families=Counter()
    for q in range(7,300):
        if not prime(q):continue
        if q>=11:build_3q(q);count+=1;families['3q']+=1;largest=max(largest,3*q)
        build_5q(q);count+=1;families['5q']+=1;largest=max(largest,5*q)
    for q in range(5,150):
        if not prime(q):continue
        for s in range(2,7):
            b=q**s
            if 3*b>500000:break
            build_3power(q,s);count+=1;families['3q^s']+=1;largest=max(largest,3*b)
            for p in range(5,q):
                if p*b>500000:break
                if prime(p):
                    build_ppower(p,q,s);count+=1;families['pq^s (p>=5)']+=1;largest=max(largest,p*b)
    print('PASS',count,'largest',largest,'families',dict(families))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true');args=ap.parse_args()
    if args.test:test()

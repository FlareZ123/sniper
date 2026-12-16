"""Exact diagnostics for first-failing binary content and adjacent injection."""
from collections import defaultdict
from itertools import combinations
from math import comb
import random

def literal(A,B,T,m,H):
    n=A+B;q=[];H=set(H)
    for i in range(1,m+1):
        p=A+1 if i in H else 1
        y=next((x for x in range(p,n+1) if x not in q),None)
        if y is None:return False
        q.append(y)
        if len(q)==T:q.pop(0)
    return True

def binom(a,b):
    return comb(a,b) if a>=b>=0 else 0

def count_dp(A,B,T,M,hmax):
    qcap=T-1;mask=(1<<qcap)-1
    D={0:[1]+[0]*hmax}
    yield [1]+[0]*hmax
    for i in range(M):
        p=min(i,qcap);E=defaultdict(lambda:[0]*(hmax+1))
        for q,v in D.items():
            ones=q.bit_count();low=p-ones;hi=ones<B
            r=(q<<1)&mask
            if low<A or hi:
                R=E[r+(low>=A)]
                for j,a in enumerate(v):R[j]+=a
            if hi:
                R=E[r+1]
                for j in range(hmax):R[j+1]+=v[j]
        D=E
        yield [sum(v[j] for v in D.values()) for j in range(hmax+1)]

def first_fails(A,T,m,h):
    return sum(binom(min(A,m-j*T),h) for j in range(1,m//T+1))

def inject(T,H):
    h=len(H);j=(H[-1]-1)//(T-1)
    assert j>=1
    r=[p-j*(T-1) for p in H]
    return tuple(H) if j==1 else tuple([T+x for x in r[:-1]]+[H[-1]])

def main():
    coeff_checks=0;maps=0
    for A in range(1,8):
        for B in range(1,8):
            for T in range(max(A,B)+1,A+B+1):
                d=A+B-T;h=d+1;M=3*T+A
                for m,c in enumerate(count_dp(A,B,T,M,h)):
                    assert all(c[j]==binom(m,j) for j in range(h))
                    assert binom(m,h)-c[h]==first_fails(A,T,m,h),(A,B,T,m,h,c)
                    coeff_checks+=h+1
                if T-1<=max(A,B):continue
                h=d+2;used=set()
                for j in range(1,M//(T-1)+1):
                    for rs in combinations(range(1,min(A,M-j*(T-1))+1),h):
                        H=tuple(j*(T-1)+r for r in rs);p=H[-1]
                        assert not literal(A,B,T-1,p,H)
                        J=inject(T,H)
                        assert len(J)==h and len(set(J))==h and J[-1]==p and J not in used
                        assert not literal(A,B,T,p,J),(A,B,T,H,J)
                        used.add(J);maps+=1
    rng=random.Random(14)
    random_checks=0
    for _ in range(2000):
        A=rng.randint(2,30);B=rng.randint(2,30)
        if max(A,B)+2>A+B:continue
        T=rng.randint(max(A,B)+2,A+B)
        h=A+B-T+2;j=rng.randint(1,10)
        rs=sorted(rng.sample(range(1,A+1),h))
        H=tuple(j*(T-1)+r for r in rs);J=inject(T,H)
        assert not literal(A,B,T-1,H[-1],H)
        assert not literal(A,B,T,H[-1],J)
        random_checks+=1
    print(f'PASS: {coeff_checks} exact coefficients, {maps} exhaustive mapped failure sets, {random_checks} seeded larger literal maps')

if __name__=='__main__':main()

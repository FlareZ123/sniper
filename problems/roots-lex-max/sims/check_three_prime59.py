#!/usr/bin/env python3
"""Independent exact regression for the three-prime lex theorem and A131 witness.

The unbounded proof is the cyclic cost inequality, not these finite regressions.
No external dependencies, solver, floating point or authored A131 checker.
"""
from itertools import product
from functools import lru_cache

POW = ((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))

def rot(r, k):
    x,y=r
    for _ in range(k%6): x,y=-y,x+y
    return x,y

def norm(r):
    x,y=r
    return x*x+x*y+y*y

def masks():
    out={}
    for b in range(64):
        r=tuple(sum(POW[j][d] for j in range(6) if b>>j&1) for d in range(2))
        out.setdefault(r,[]).append(b)
    return out

R=masks()
C1=(1,2,3,4,3,2)
C2=(3,3,5,None,None,5)

def table_check():
    assert {norm(r) for r in R}=={0,1,3,4}
    for r,bs in R.items():
        if norm(r)>=3:
            assert all(b.bit_count()>=2 for b in bs)
            assert any(not any(b&1 for b in R[rot(r,j)]) for j in range(6))
    assert set(R[(0,0)])=={0,9,18,21,27,36,42,45,54,63}
    for a,r in enumerate(POW):
        assert min(b.bit_count() for b in R[r] if b&1)==C1[a]
        assert min((b.bit_count() for b in R[r] if b&3==3),default=None)==C2[a]
    for a,d in product(range(6),(1,-1)):
        v=[C1[(a+d*i)%6]-3 for i in range(6)]
        assert sum(v)==-3
        assert all(2*sum(v[:k])>=-k-5 for k in range(6))
        for j in range(6):
            seq=[(a+d*i)%6 for i in range(j)]
            if all(C2[x] is not None for x in seq):
                assert j<=4
                assert sum(C2[x]-C1[x]-2 for x in seq)>=-1
    for a in range(6):
        assert all(7+sum(C1[(a-i)%6]-1 for i in range(k))>2*k+1 for k in range(8))
        for j in range(5):
            seq=[(a-i)%6 for i in range(j)]
            if all(C2[x] is not None for x in seq):
                assert sum(C1[(a-i)%6] for i in range(7))+sum(C2[x]-C1[x] for x in seq)>2*(7+j)+1


def candidate(n,m):
    if m%2==0:
        return set(range(m//2))|set(range(n//2,n//2+m//2))
    l=n//6;k=max(0,min((m-1)//2,2*l-1)-l)
    s={k,k+2*l,k+4*l};left=(m-3)//2
    for i in range(3*l):
        if left and i not in s and i+3*l not in s:
            s|={i,i+3*l};left-=1
    assert left==0 and len(s)==m
    return s


def small_first_difference(p=5):
    n=6*p; u=pow(p,-1,6); checks=0
    for m in range(3,n-1,2):
        c=candidate(n,m)
        for r in R:
            if r==(0,0): continue
            for j in range(n):
                if j in c: continue
                checks+=1; groups=[]
                for i in range(p):
                    local=R[rot(r,-u*i)]
                    ws=[b.bit_count() for b in local if all(i+k*p>j or bool(b>>k&1)==(i+k*p==j or i+k*p in c) for k in range(6))]
                    if not ws: break
                    groups.append(ws)
                assert len(groups)<p or sum(map(min,groups))>m or sum(map(max,groups))<m
    return checks


def score(n,S): return sum(1<<(n-1-i) for i in S)

def source_best(n,m):
    if m%2==0:return score(n,candidate(n,m))
    out=[]
    for k in range(n//3):
        s={k,k+n//3,k+2*n//3};left=(m-3)//2
        for i in range(n//2):
            if left and i not in s and i+n//2 not in s:s|={i,i+n//2};left-=1
        assert left==0;out.append(score(n,s))
    return max(out)


def exact_component(p):
    n=6*p;u=pow(p,-1,6);best={}
    for r in R:
        dp={0:0}
        for i in range(p):
            nxt={}
            for b in R[rot(r,-u*i)]:
                w=b.bit_count();s=score(n,(i+j*p for j in range(6) if b>>j&1))
                for k,v in dp.items():nxt[k+w]=max(nxt.get(k+w,-1),v|s)
            dp=nxt
        for k,v in dp.items():best[k]=max(best.get(k,-1),v)
    return best


def exact_lift(p,r):
    n=6*p*r;base=exact_component(p);dp={0:0}
    for h in range(r):
        opts={k:score(n,(h+r*i for i in range(6*p) if s>>(6*p-1-i)&1)) for k,s in base.items()}
        nxt={}
        for k,v in dp.items():
            for l,w in opts.items():nxt[k+l]=max(nxt.get(k+l,-1),v|w)
        dp=nxt
    for m in range(2,n-1):assert dp[m]==source_best(n,m)
    return n-3


def trim(a):
    while a and not a[-1]:a.pop()
    return a

def divmod_monic(a,b):
    a=trim(list(a));b=trim(list(b));assert b and b[-1]==1
    q=[0]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        k=len(a)-len(b);q[k]=a[-1]
        for j,x in enumerate(b):a[k+j]-=q[k]*x
        trim(a)
    return trim(q),a

@lru_cache(None)
def cyclo(n):
    f=[-1]+[0]*(n-1)+[1]
    for d in range(1,n):
        if n%d==0:
            f,r=divmod_monic(f,cyclo(d));assert not r
    return tuple(f)


def original_witness():
    n=210;B=[6,8,10,11,13,14,15,17,40,44,47,66,98,105,128,130,131,132,134,135,136,137,139]
    assert len(set(B))==23 and max(B)<140
    poly=[int(i in B) for i in range(n)]
    q,r=divmod_monic(poly,cyclo(n));assert not r and len(cyclo(n))==49
    A=set(range(n))-{b+70 for b in B}
    assert len(A)==187 and set(range(70))<=A and score(n,A)>source_best(n,187)
    q2,r2=divmod_monic([int(i in A) for i in range(n)],cyclo(n));assert not r2
    return len(q)-1,len(q2)-1

if __name__=='__main__':
    table_check()
    print('six-root norm, phase, costs, orbit and universal-cycle bases: PASS')
    print('p=5 first-difference min/max exclusions:',small_first_difference())
    print('p=7 first-difference min/max exclusions (extra check):',small_first_difference(7))
    checks=sum(exact_lift(p,r) for p,r in [(5,1),(7,1),(11,1),(13,1),(17,1),(5,5),(7,2),(11,3),(13,2),(19,1),(23,1),(29,1)])
    print('independent exact optimizer comparisons, including prime powers:',checks)
    print('A131 exact cyclotomic divisions, quotient degrees:',original_witness())

#!/usr/bin/env python3
"""Literal tests of monotone-zero insertion and exact count recurrence."""
from collections import Counter
from math import comb, factorial, isqrt, log
import argparse
import random


def parking(w):
    occupied = set()
    d = []
    slots = []
    for a in w:
        t = a
        while t in occupied:
            t += 1
        occupied.add(t)
        slots.append(t)
        d.append(t-a)
    assert occupied == set(range(1, len(w)+1))
    return tuple(d), tuple(slots)


def verify_word(w):
    for a in range(1,len(w)//2+1):
        x = w.index(a)
        y = w.index(a,x+1)
        assert all(v>a for v in w[x+1:y])


def inverse(n,e):
    markers = [t for t in range(n,2*n-1) if e[t] == t+1-n and e[t+1] == t+2-n]
    if markers:
        assert len(markers)==1
        p = markers[0]
        return 'L',p,e[:p]+tuple(x-2 for x in e[p+2:])
    p = max(i for i,x in enumerate(e) if x==0)
    assert e[p:p+2]==(0,1)
    return 'Z',p,e[:p]+e[p+2:n+1]+tuple(x-2 for x in e[n+1:])


def extend(state,n,kind,p):
    w,d,s,z=state
    c=s+1
    assert len(w)==2*n-2
    if kind=='L':
        assert n<=p<=2*n-2 and c<=p
        e=d[:p]+(p+1-n,p+2-n)+tuple(x+2 for x in d[p:])
        ss,zz=s,z
    else:
        assert s+2<=n and z<=p<=n-1
        e=d[:p]+(0,1)+d[p:n-1]+tuple(x+2 for x in d[n-1:])
        ss,zz=n,p+1
    u=w[:p]+(n,n)+w[p:]
    verify_word(u)
    actual,slots=parking(u)
    assert e==actual,(state,n,kind,p,e,actual)
    assert set(slots[:ss+1])==set(range(1,ss+2))
    assert slots[ss+1:]==tuple(range(ss+2,2*n+1))
    assert all(x>0 for x in e[ss+1:])
    assert zz==max(i+1 for i,x in enumerate(e) if x==0)
    assert inverse(n,e)==(kind,p,d)
    return (u,e,ss,zz)


def rows(N):
    out=[None, [0,1], [0,1,0]]
    for n in range(3,N+1):
        u=[0]*(n+1)
        for q,a in enumerate(out[-1]):
            u[q]+=(n-1)*a
        acc=0
        for q in range(1,n+1):
            if q-1<len(out[-2]): acc+=out[-2][q-1]
            u[q]+=(n-2)*acc
        out.append(u)
    return out


def schedule_count(n):
    """Independent exact product weighting over all zero schedules, small n."""
    ans=Counter()
    def visit(j,s,z,a):
        if j>n:
            ans[z]+=a
            return
        visit(j+1,s,z,a*(j-1))
        if j>=s+2:
            for q in range(z+1,j+1):
                visit(j+1,j,q,a)
    visit(2,1,1,1)
    return ans


def block_bound(n):
    k=isqrt(isqrt(n))
    J=isqrt(n)//k
    logB=0.0
    for j in range(1,J+1):
        b=(j*k)**2
        ell=(2*j-1)*k*k-2
        r=ell//(j*k)
        if r<0 or ell-2*r+1<2*r: return None
        count=comb(ell-2*r+1,2*r)*comb(2*r,r)//(r+1)
        logB+=log(count)-r*log(b)
    return logB-log(n)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--exact',type=int,default=7)
    ap.add_argument('--random',type=int,default=100)
    ap.add_argument('--max-random-n',type=int,default=100)
    args=ap.parse_args()
    dp=rows(max(args.exact,500))
    family=[((1,1),(0,1),1,1)]
    count=0
    for n in range(2,args.exact+1):
        new=[]
        outputs=set()
        byz=Counter()
        for state in family:
            _,_,s,z=state
            choices=[('L',p) for p in range(n,2*n-1)]
            if n>=s+2: choices.extend(('Z',p) for p in range(z,n))
            for kind,p in choices:
                u=extend(state,n,kind,p)
                assert u[1] not in outputs
                outputs.add(u[1]); new.append(u); byz[u[3]]+=1
                count+=1
        assert byz==Counter({i:x for i,x in enumerate(dp[n]) if x})
        assert byz==schedule_count(n)
        print(f'n={n}: {len(new)} distinct invertible outputs')
        family=new
    rng=random.Random(51009)
    random_steps=0
    for _ in range(args.random):
        st=((1,1),(0,1),1,1)
        for n in range(2,args.max_random_n+1):
            _,_,s,z=st
            if s+2<=n and rng.randrange(2)==0:
                st=extend(st,n,'Z',rng.randint(z,n-1))
            else:
                st=extend(st,n,'L',rng.randint(n,2*n-2))
            random_steps+=1
    for n in (10,30,100,300,500):
        val=log(sum(dp[n]))-log(factorial(n))
        print(f'n={n}: log(H_n/n!)/sqrt(n) = {val/n**0.5:.9f}')
    for n in (10000,1000000,100000000):
        print(f'n={n}: explicit block lower log ratio /sqrt(n) = {block_bound(n)/n**0.5:.9f}')
    print(f'PASS: {count} literal invertible histories; {random_steps} random extensions; exact recurrence/schedule comparison')

if __name__=='__main__': main()

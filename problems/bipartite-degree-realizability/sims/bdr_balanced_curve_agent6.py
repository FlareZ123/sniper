"""Exact BDR algorithm on (a+b)^2 <= 2*a*n (Agent 6, 2026-12-05)."""
from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache

def gr(A,B):
    A=sorted(A,reverse=True)
    return sum(A)==sum(B) and all(sum(A[:k])<=sum(min(k,d) for d in B) for k in range(1,len(A)+1))

def brute(D):
    n=len(D); total=sum(D)
    if total%2:return False
    if total==0:return True
    S=total//2
    counts=list(Counter(D).items())
    def rec(j,A,B,s):
        if s>S:return False
        if j==len(counts):return s==S and gr(A,B)
        d,c=counts[j]
        return any(rec(j+1,A+[d]*x,B+[d]*(c-x),s+d*x) for x in range(c+1))
    return rec(0,[],[],0)

def exact(D):
    n=len(D)
    if not D:return True
    a,b=min(D),max(D)
    assert 0<=a<=b<n and (a+b)**2<=2*a*n
    total=sum(D)
    if total%2:return False
    if total==0:return True
    S=total//2
    K=(a+b-1)//2 # largest integer strictly below T=(a+b)/2
    H=sorted((d for d in D if 2*d>a+b),reverse=True)
    L=sorted(d for d in D if 2*d<=a+b)
    htot,ltot=len(H),len(L)
    lowtotal=sum(L)
    for ell in range(1,n//2+1):
        m=n-ell
        if ell<a or S>m*ell:continue
        for h in range(htot+1):
            hb=htot-h; lb=ell-hb
            if not 0<=lb<=ltot:continue
            if h>m or sum(d<=ell for d in H)<h:continue
            # State: next high index, high-A sum, low-B count, low-B sum.
            states={(0,0,0,0)}
            z=0
            def low_step(states,d):
                out=set()
                for i,u,c,v in states:
                    if d<=ell:out.add((i,u,c,v))
                    if c<lb and v+d<=S:out.add((i,u,c+1,v+d))
                return out
            for k in range(1,h+1):
                while z<ltot and L[z]<=k:
                    states=low_step(states,L[z]);z+=1
                out=set()
                for i,u,c,v in states:
                    for j in range(i,htot-(h-k)):
                        d=H[j]
                        if d>ell or u+d>S:continue
                        w=u+d
                        if k<=K and w>k*(ell-c)+v:continue
                        out.add((j+1,w,c,v))
                states=out
                if not states:break
            while states and z<ltot:
                states=low_step(states,L[z]);z+=1
            if any(c==lb and u+lowtotal-v==S for i,u,c,v in states):return True
    return False

def reduced_gr(A,B):
    n=len(A)+len(B)
    a,b=min(A+B),max(A+B)
    assert (a+b)**2<=2*a*n and len(A)>=len(B) and sum(A)==sum(B)
    if max(A)>len(B) or max(B)>len(A):return False
    K=(a+b-1)//2
    H=sorted((d for d in A if 2*d>a+b),reverse=True)
    return all(sum(H[:k])<=sum(min(k,d) for d in B) for k in range(1,min(K,len(H))+1))

if __name__=='__main__':
    import random
    checked=gap=0
    for n in range(2,15):
        for a in range(n//2+1):
            for b in range(a,n//2+1):
                if (a+b)**2>2*a*n:continue
                if a==b:
                    ds=[(a,)*n]
                else:
                    ds=((a,)+d+(b,) for d in combinations_with_replacement(range(a,b+1),n-2))
                for D in ds:
                    want=brute(D);got=exact(D)
                    assert got==want,(D,got,want)
                    checked+=1
                    if b*b>a*(n-a):gap+=1
        print('n',n,'cumulative',checked,'gap',gap,flush=True)
    # Direct reduced-cut test on random compatible equal-sum pairs, including negatives.
    R=random.Random(6005);pairs=0
    for _ in range(20000):
        n=R.randrange(4,51);m=R.randrange((n+1)//2,n);l=n-m
        a=R.randrange(0,l+1);b=R.randrange(a,n//2+1)
        if (a+b)**2>2*a*n:continue
        A=[R.randint(a,min(b,l)) for _ in range(m)]
        B=[R.randint(a,min(b,m)) for _ in range(l)]
        if sum(A)!=sum(B):continue
        assert gr(A,B)==reduced_gr(A,B),(A,B)
        pairs+=1
    assert not exact((23,)*29+(9,)*31)
    print('PASS',checked,'sequences',gap,'in new gap',pairs,'random pairs',flush=True)

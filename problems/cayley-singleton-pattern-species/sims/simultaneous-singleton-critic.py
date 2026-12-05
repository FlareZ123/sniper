from collections import Counter
from itertools import product, combinations
from math import comb

def ranks(T,r):
    return [t for t in range(r+1) if all(t<m or r-t<l for m,l in T)]

def anti(T):
    return sorted((m,l) for m,l in T if not any((a,b)!=(m,l) and a<=m and b<=l for a,b in T))

def signature(T):
    A=anti(T)
    s=Counter(m+l for m,l in A)
    s.subtract(A[i+1][0]+A[i][1] for i in range(len(A)-1))
    return {k:v for k,v in s.items() if v}

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def table(T,nmax):
    D=[Counter({(0,0):1})]
    for n in range(1,nmax+1):
        out=Counter({(1,n-1):1})
        for r in range(1,n):
            N=n-r; A=ranks(T,r); q=len(A); a=int(0 in A); c=int(r in A)
            for (k,e),v in D[N].items():
                for b in range(min(N-1,q-1)+1):
                    for h in range(max(0,b-(N-1-e)),min(e,b)+1):
                        for i,j in product(range(a+1),range(c+1)):
                            f=choose(q-a-c,b+1-i-j)
                            E=e-h+r-b-2+i+j
                            if f:
                                assert E>=0
                                out[k+1,E]+=v*choose(e,h)*choose(N-1-e,b-h)*f
        D.append(out)
    return D

def words(n):
    if n==0:
        yield ();return
    for k in range(1,n+1):
        for w in product(range(k),repeat=n):
            if len(set(w))==k: yield w

def avoids(w,T):
    for j,x in enumerate(w):
        for y in range(x):
            a=w[:j].count(y);b=w[j+1:].count(y)
            if any(a>=m and b>=l for m,l in T):return False
    return True

if __name__=='__main__':
    universe=[(m,d-m) for d in range(1,5) for m in range(d+1)]
    cases=[(t,) for t in universe]+list(combinations(universe,2))+list(combinations([(i,4-i) for i in range(5)],3))
    allw=[list(words(n)) for n in range(7)]
    ct=0
    for T in cases:
        S=signature(T)
        for r in range(20):
            assert len(ranks(T,r))==r+1-sum(v*max(0,r-d+1) for d,v in S.items())
        D=table(T,6)
        for n,W in enumerate(allw):
            brute=Counter((max(w)+1 if w else 0,sum(x==y for x,y in zip(w,w[1:]))) for w in W if avoids(w,T))
            assert D[n]==brute,(T,n,D[n],brute)
            ct+=1
    print('PASS',len(cases),'families;',ct,'exact length/max/adjacency tables;',20*len(cases),'signature checks')
    seen={}
    for T in combinations(universe,3):
        if len(anti(T))!=3:continue
        S=tuple(sorted(signature(T).items())); rev=tuple(sorted((b,a) for a,b in T)); canon=tuple(sorted(T))
        if S in seen and seen[S] not in (canon,rev):
            print('non-reversal example',seen[S],canon,'signature',S);break
        seen[S]=canon

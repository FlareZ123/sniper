"""Exact finite-gap marker optimizer; independent exhaustive suffix checks."""
from math import comb
from itertools import combinations
from collections import Counter

def optimize(r, K, g):
    assert 1 <= r <= K and g >= 1
    B = 1 << (r+1)
    # states: total weight in units 2^(N-r-1) -> (savings, group list)
    dp = {0: (0, [])}
    for j in range(1, r):
        A = 1 << (r+1-j)
        # extra weight -> shortest list of suffix b-counts
        extra = {0: []}
        for l in range(1, min(g, r-j)+1):
            w = A >> l
            for _ in range(min(comb(g,l), (B-A)//w)):
                old = list(extra.items())
                for v, ls in old:
                    if v+w <= B-A and (v+w not in extra or len(extra[v+w]) > len(ls)+1):
                        extra[v+w] = ls+[l]
        patterns = [(A+e,e-len(ls),ls) for e,ls in extra.items() if e]
        for _ in range(min(comb(K,j), B//A)):
            nd = dp.copy()
            for v,(s,plan) in dp.items():
                for w,z,ls in patterns:
                    if v+w <= B and (v+w not in nd or nd[v+w][0] < s+z):
                        nd[v+w] = (s+z,plan+[(j,ls)])
            if nd == dp:
                break
            dp = nd
    w,(s,plan)=max(dp.items(),key=lambda x:x[1][0])
    return B-s, plan, B-w

def exhaustive_relaxation(r,K,g):
    # Independent exhaustive enumeration of every nonempty suffix subset
    # (including groups without all-a and leaves above rank r+1).
    # All higher-rank roots are relaxed to unlimited rank-(r+1) fillers.
    B=1<<(r+1)
    target=1<<(r+g)
    filler=1<<(g-1)
    dp={0:0}
    for j in range(r+1):
        gamma=(1<<(r-j+1))-1
        weights=[1<<(r+g-j-x.bit_count()) for x in range(1<<g)]
        patterns={}
        for mask in range(1,1<<(1<<g)):
            w=sum(v for i,v in enumerate(weights) if mask>>i&1)
            c=gamma+mask.bit_count()
            if w<=target and c<=B:
                patterns[w]=min(c,patterns.get(w,B+1))
        for _ in range(min(comb(K,j),B//(gamma+1))):
            nd=dp.copy()
            for v,c in dp.items():
                for w,d in patterns.items():
                    if v+w<=target and c+d<=B:
                        nd[v+w]=min(c+d,nd.get(v+w,B+1))
            if nd==dp: break
            dp=nd
    return min(c+(target-v)//filler for v,c in dp.items() if (target-v)%filler==0)

def words(k,j,last_b=False):
    if last_b:
        for ps in combinations(range(k-1),j-1):
            s=set(ps)
            yield ''.join('b' if i in s else 'a' for i in range(k-1))+'b'
    else:
        for ps in combinations(range(k),j):
            s=set(ps)
            yield ''.join('b' if i in s else 'a' for i in range(k))

def construct(r,g,delta):
    # Small literal profile with several earlier occupied depths.
    K=r+5
    while True:
        L=sum((1<<(r-j))*comb(K,j) for j in range(r))
        E=L+delta
        early={r:1,r+1:min(2,r),K-1:min(3,comb(K-2,r-1))}
        U=sum(early.values())
        if comb(K-1,r)-U >= 2*E: break
        K+=1
    n=comb(K,r)+E
    earlier=[w for k,c in early.items() for w in list(words(k,r,True))[:c]]
    opt,plan,F=optimize(r,K,g)
    reserves={j:[] for j in range(r)}
    for j,ls in plan: reserves[j].append(ls)
    W=sum(len(p)*(1<<(r-j)) for j,p in reserves.items())
    short=list(earlier)
    marker=[]
    for j in range(r):
        stock=list(words(K,j))
        for v,ls in zip(stock,reserves[j]):
            marker.append(v+'a'*g)
            for l,c in Counter(ls).items():
                marker.extend(v+s for s in list(words(g,l))[:c])
        short.extend(stock[len(reserves[j]):])
    available=lambda v: not any(v.startswith(w) for w in earlier)
    short.extend(v for v in words(K,r) if available(v))
    filler_stock=[v for v in words(K,r+1,True) if available(v)]
    take=2*(E-L+W)
    assert 0<=take and take+F<=len(filler_stock)
    short.extend(filler_stock[:take])
    marker.extend(v+'a'*g for v in filler_stock[take:take+F])
    allwords=sorted(short+marker)
    assert all(not b.startswith(a) for a,b in zip(allwords,allwords[1:]))
    actual=Counter()
    for w in allwords: actual[len(w)]+=1<<w.count('a')
    expected=Counter({k:c<<(k-r) for k,c in early.items()})
    expected[K]=(n-U)<<(K-r)
    expected[K+g]=1<<(K+g)
    assert actual==expected
    Bstar=2*n-sum(((1<<(r-j+1))-1)*comb(K,j) for j in range(r+1))
    assert len(allwords)==Bstar+opt
    assert max(w.count('b') for w in allwords)<=r+1
    return K,len(allwords)

if __name__=='__main__':
    count=0
    for r in range(1,6):
        for g in range(1,4):
            for K in (r,r+4,30):
                assert optimize(r,K,g)[0]==exhaustive_relaxation(r,K,g)
                count+=1
    print('Independent exhaustive suffix-subset comparisons:',count)
    count=0
    for r in range(1,8):
        t=max(1,(1<<(r//2+1))-2)
        J=(1<<((r+1)//2+1))+(1<<(r//2+1))-2
        prev=1<<(r+1)
        for g in range(1,t+2):
            val=optimize(r,128,g)[0]
            assert J<=val<=prev
            assert (val==J)==(g>=t)
            prev=val; count+=1
    assert optimize(2,1024,1)[0]==7
    assert optimize(2,1024,2)[0]==6
    print('Sharp threshold and monotonicity checks:',count)
    count=0
    for r in (1,2,3):
        for g in (1,2,3,5):
            for delta in (0,2):
                construct(r,g,delta); count+=1
    print('Literal prefix/weight/cardinality witnesses:',count)

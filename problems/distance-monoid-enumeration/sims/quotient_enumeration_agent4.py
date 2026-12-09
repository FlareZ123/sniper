"""Exact recurrence and brute-force comparison for weighted quotient counts."""
from collections import defaultdict
from itertools import product
from bell_quotients_agent4 import partitions,deps

def mul(a,b,N):
    return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(N+1)]

def reciprocal(a,N):
    assert a[0]==1
    b=[1]
    for i in range(1,N+1):
        b.append(-sum(a[j]*b[i-j] for j in range(1,i+1)))
    return b

def word_counts(k,N,w):
    a=[1]+[-w*sum(j**(m-1) for j in range(1,k+1)) for m in range(1,N+1)]
    return mul([k**m for m in range(N+1)],reciprocal(a,N),N)

def brute_words(k,m,w):
    total=0
    for a in product(range(k),repeat=m):
        d=[next((1<<s for s in range(t-1,-1,-1) if a[s]>a[t]),0) for t in range(m)]
        for mask in range(1<<m):
            if all(not (mask>>t&1) or mask&d[t]==d[t] for t in range(m)):
                total+=w**mask.bit_count()
    return total

def dp(N,w):
    D={():1}; out=[1]
    for _ in range(N):
        E=defaultdict(int)
        for a,count in D.items():
            k=len(a)
            for j in range(k+1):
                for bit in (0,1):
                    if j<k and bit and a[j]!=2:continue
                    b=tuple((0 if x==0 else 1+bit) if i<j else x for i,x in enumerate(a))
                    if j==k:b+=(2 if bit else 0,)
                    E[b]+=count*w**bit
        D=E
        out.append(sum(D.values()))
    return out

def brute_partitions(n,w):
    total=0
    for a in partitions(n):
        d=deps(a)
        for mask in range(1<<n):
            if all(not(mask>>(t-1)&1) or d[t]&mask==d[t] for t in range(1,n+1)):
                total+=w**mask.bit_count()
    return total

if __name__=='__main__':
    for w in (0,1,2,3):
        for k in range(1,5):
            a=word_counts(k,6,w)
            for m in range(7):
                assert a[m]==brute_words(k,m,w),(k,m,w,a[m])
        seq=dp(12,w)
        assert seq[:8]==[brute_partitions(n,w) for n in range(8)]
        print('weight',w,'Q_0..12:',seq,flush=True)
    print('PASS 112 word counts, 32 partition totals',flush=True)

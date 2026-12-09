from math import comb, factorial
from functools import lru_cache
from collections import defaultdict
from itertools import combinations
import random

def jet(n, edges):
    edges=set(edges)
    triples=[t for t in combinations(range(n),3) if all(e in edges for e in combinations(t,2))]
    out=defaultdict(int)
    for mask in range(1<<n):
        s=mask.bit_count()
        p=sum(all(mask>>i&1 for i in e) for e in edges)
        q=sum(all(mask>>i&1 for i in t) for t in triples)
        for k in range(min(p,n//2)+1):
            for l in range(min(q,(n-2*k)//3)+1):
                b=comb(p,k)*comb(q,l)
                for h in range(min(s,n-2*k-3*l)+1):
                    out[h,k,l]+=(-1)**(s-h)*comb(s,h)*b
    return {k:v for k,v in out.items() if v}

def match(n, edges):
    adj=[0]*n
    for a,b in edges: adj[a]|=1<<b;adj[b]|=1<<a
    @lru_cache(None)
    def rec(m):
        if m==0:return (1,)
        i=(m&-m).bit_length()-1
        m^=1<<i
        r=list(rec(m))
        for j in range(n):
            if m&adj[i]&(1<<j):
                p=rec(m^(1<<j))
                if len(r)<=len(p):r.extend([0]*(len(p)+1-len(r)))
                for k,c in enumerate(p):r[k+1]+=c
        return tuple(r)
    return rec((1<<n)-1)

def expected(n,edges,s):
    p=match(n,edges)
    out=defaultdict(int)
    def fall(a,k):return factorial(a)//factorial(a-k) if k<=a else 0
    for k,c in enumerate(p):
        h=n-2*k
        for i in range(min(s,h)+1):
            for j in range(min(s-i,k)+1):
                out[h+s-2*i-j,k-j+i,j]+=(-1)**j*comb(s,i)*comb(s-i,j)*fall(h,i)*fall(k,j)*c
    return {k:v for k,v in out.items() if v}

count=0
for n in range(2,5):
    es=list(combinations(range(n),2))
    for mask in range(1<<len(es)):
        E={e for k,e in enumerate(es) if mask>>k&1}
        if any(all(e in E for e in combinations(t,2)) for t in combinations(range(n),3)):continue
        for s in (1,2):
            H=E|{(i,j) for i in range(n) for j in range(n,n+s)}
            assert jet(n+s,H)==expected(n,E,s),(n,E,s)
            count+=1
rng=random.Random(4873)
for _ in range(50):
    n=rng.randrange(3,8);a=rng.randrange(1,n);s=rng.randrange(1,3)
    E={(i,j) for i in range(a) for j in range(a,n) if rng.random()<.5}
    H=E|{(i,j) for i in range(n) for j in range(n,n+s)}
    assert jet(n+s,H)==expected(n,E,s),(n,E,s)
    count+=1
print('exact weighted jets:',count)

def P(a,b):return [comb(a,k)*comb(b,k)*factorial(k) for k in range(a+1)]
def mul(A,B):
    out=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):out[i+j]+=a*b
    return out

def calc(A,N):
    d=len(A)-1
    p=sum(c*(-1)**k*N**(d-k) for k,c in enumerate(A))
    dp=sum(k*c*(-1)**(k-1)*N**(d-k) for k,c in enumerate(A) if k)
    assert p and dp
    return p,dp

count2=0
for _ in range(1000):
    aa=rng.sample(range(1,36),rng.randrange(1,8));mode=rng.randrange(3)
    pairs=[(a,a) for a in aa]
    c=mode==1
    if mode==2:
        a=rng.randrange(1,36);pairs.append((a,a+1))
    N=sum(a+b for a,b in pairs)+c
    A=[1]
    for a,b in pairs:A=mul(A,P(a,b))
    p,dp=calc(A,N)
    count2+=1
print('exact derivative nonvanishing evaluations:',count2)

from math import factorial, lcm
from collections import Counter
from fractions import Fraction

def parts(n, least=1):
    if n==0:
        yield ()
    for k in range(least,n+1):
        for p in parts(n-k,k):
            yield (k,)+p

def size(p):
    n=sum(p); z=1
    for k,m in Counter(p).items():
        z*=k**m*factorial(m)
    q,r=divmod(factorial(n),z)
    assert r==0
    return q

def counts(n,check_map=True):
    A,B,preimages=Counter(),Counter(),Counter()
    for p in parts(n):
        q=size(p); o=lcm(*p)
        if (n-len(p))%2:
            assert o%2==0
            B[o//2]+=q
            if check_map:
                k=min(j for j in p if j%2==0)//2
                a=list(p);a.remove(2*k)
                if k in a:
                    a.remove(k);a.append(3*k)
                else:
                    a.extend((k,k))
                target=tuple(sorted(a))
                assert sum(target)==n and (n-len(target))%2==0
                assert 2*lcm(*target)%o==0
                preimages[target]+=q
        else:A[o]+=q
    assert sum(A.values())==sum(B.values())==factorial(n)//2
    for p,v in preimages.items():assert v<=n*size(p)
    return A,B

E=[1,1];O=[0,0];b=[1,1]
for n in range(2,1001):
    E.append(E[-1]+(n-1)*O[-2]);O.append(O[-1]+(n-1)*E[-3])
    b.append((2*n-1)*b[-1]-(n-1)*(n-2)*b[-2])
for n in range(1001):assert E[n]%(2**(n//4))==O[n]%(2**(n//4))==0
assert 6*b[33]<=7*33*b[32]
for n in range(8,1001):assert 4*b[n]<n*factorial(n)*2**(n//4+1)
print('A85 recurrence, base comparisons and ratio: PASS')
small=[]
for n in range(3,40):
    A,B=counts(n)
    a=b=0;strict=False;max_ratio=Fraction(0);C=2**(n//4)
    for t in sorted(set(A)|set(B),reverse=True):
        a+=A[t];b+=B[t]
        if b:
            assert a
            max_ratio=max(max_ratio,Fraction(b,a))
        assert b<=C*a, (n,t,a,b)
        strict|=b<C*a
    assert strict
    sA=sum(t*q for t,q in A.items());sB=sum(2*t*q for t,q in B.items())
    if n<=7:small.append((sA,sB))
    if n<=19:print(n,max_ratio,C)
assert small==[(7,6),(31,36),(211,260),(1411,1860),(12601,18732)]
print('All small exact order sums, strict tails (3..39), and split/merge class-map diagnostics: PASS')

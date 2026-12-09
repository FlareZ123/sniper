"""Exact formula for all C4-free complements, tested against literal subset counts."""
from itertools import combinations
from math import comb
from random import Random
from fractions import Fraction as Q

def adjacency(n,edges):
    a=[0]*n
    for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
    return a

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def triangles(a):return sum((a[i]&a[j]).bit_count() for i in range(len(a)) for j in bits(a[i]) if j>i)//3

def formula(a):
    n=len(a);allmask=(1<<n)-1
    assert all((a[i]&a[j]).bit_count()<=1 for i,j in combinations(range(n),2))
    if any((s|1<<i)==allmask for i,s in enumerate(a)):return 0
    D=[0]*n;A2=A3=0;z=0
    for s in a:
        k=s.bit_count();A2+=comb(k,2);A3+=comb(k,3);z+=k==0
        for i in bits(s):D[i]|=s^(1<<i)
    k2=sum(s.bit_count()==1 and a[next(bits(s))].bit_count()==1 for s in a)//2
    return z+comb(n-z,2)-A2-k2+triangles(D)-A3-triangles(a)

def literal(a):
    n=len(a);allmask=(1<<n)-1;H=[allmask^s^(1<<i) for i,s in enumerate(a)]
    def dom(s):return all(H[i]&s for i in bits(allmask^s))
    def fort(s):return all((H[i]&s).bit_count()!=1 for i in bits(allmask^s))
    count=0
    # C4-free implies no minimal dominating set of size >=4; still enumerate all for independent test.
    for s in range(1,allmask+1):
        if not dom(s) or any(dom(s^(1<<i)) for i in bits(s)):continue
        t=s
        while t and not fort(t):t=(t-1)&s
        count+=t==0
    return count

def prime_plane(q):
    vs=[v for v in __import__('itertools').product(range(q),repeat=3) if any(v) and next(x for x in v if x)==1]
    k=len(vs);assert k==q*q+q+1
    return adjacency(2*k,[(i,k+j) for i,v in enumerate(vs) for j,w in enumerate(vs) if sum(x*y for x,y in zip(v,w))%q==0])

if __name__=='__main__':
    ct=0
    for n in range(1,7):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            a=adjacency(n,[e for i,e in enumerate(es) if mask>>i&1])
            if any((a[i]&a[j]).bit_count()>1 for i,j in es):continue
            assert formula(a)==literal(a);ct+=1
    print(ct,'all labeled C4-free graphs through six vertices: PASS')
    rng=Random(170004)
    for _ in range(500):
        n=rng.randrange(7,13);a=[0]*n;edges=list(combinations(range(n),2));rng.shuffle(edges)
        for i,j in edges:
            if rng.random()<0.5:
                a[i]|=1<<j;a[j]|=1<<i
                if any((a[u]&a[v]).bit_count()>1 for u,v in edges):a[i]^=1<<j;a[j]^=1<<i
        assert formula(a)==literal(a)
    print('500 larger C4-free graphs: PASS')
    for q in (2,3,5,7,11):
        a=prime_plane(q);d=q+1;n=len(a);k=d*(d-1);g=Q(k*(k-d-2),6)
        assert formula(a)==comb(n,2)+g*n
        print('PG(2,%d), order'%q,n,'count',formula(a),'PASS')

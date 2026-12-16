"""Exact certificates for finite TT_k-normality. Python 3, no dependencies."""
from functools import lru_cache

def circulant(n, positive_mask):
    return [sum(1 << ((i+d) % n) for d in range(1,n)
                if bool(positive_mask & (1 << (min(d,n-d)-1))) != (d>n//2))
            for i in range(n)]

def paley(p):
    assert p%4==3 and all(p%d for d in range(2, int(p**.5)+1))
    q={i*i%p for i in range(1,p)}
    return [sum(1<<((i+d)%p) for d in q) for i in range(p)]

def bits(s):
    while s:
        t=s&-s; s-=t; yield t.bit_length()-1

def exact_count(a,s,k):
    """Every transitive k-set has a unique first vertex."""
    @lru_cache(None)
    def f(S,k):
        if k==0:return 1
        if S.bit_count()<k:return 0
        if k==1:return S.bit_count()
        return sum(f(S&a[v],k-1) for v in bits(S))
    return f(s,k)

def find(a,s,k):
    @lru_cache(None)
    def f(S,k):
        if not k:return ()
        if S.bit_count()<k:return None
        for v in bits(S):
            tail=f(S&a[v],k-1)
            if tail is not None:return (v,)+tail
        return None
    return f(s,k)

def verify(k,a,ds):
    n=len(a);allv=(1<<n)-1
    assert all(not ((a[i]>>i)&1) for i in range(n))
    assert all(((a[i]>>j)&1)+((a[j]>>i)&1)==1 for i in range(n) for j in range(i))
    assert all(bool(a[i]>>j&1)==bool(a[0]>>((j-i)%n)&1) for i in range(n) for j in range(n))
    # Translation makes the first vertex zero. TT_k exists iff its out-neighbors contain TT_(k-1).
    c=exact_count(a,a[0],k-1)
    assert c==0
    assert exact_count(a,a[0],k-2)>0
    print(f'TT_{k}, n={n}: rooted counts size {k-1},{k} = {exact_count(a,a[0],k-2)},{c}')
    for d in ds:
        b=a.copy();b[0]^=1<<d;b[d]^=1
        w=find(b,allv,k)
        assert w is not None and len(w)==k and len(set(w))==k and 0 in w and d in w
        assert all(b[w[i]]>>w[j]&1 for i in range(k) for j in range(i+1,k))
        print(d,','.join(map(str,w)))

if __name__=='__main__':
    verify(7,circulant(25,141),range(1,13))
    verify(8,circulant(35,2353),range(1,18))
    verify(9,paley(67),[1])
    verify(10,paley(79),[1])

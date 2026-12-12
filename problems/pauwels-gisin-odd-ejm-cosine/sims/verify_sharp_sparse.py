from itertools import combinations

def rows(n):
    m=n-1;last=1<<m
    for j in range(n):
        zrow=(last,(1<<n)-(1<<j))
        if j==0:yield 1,1;yield 1+last,(1<<n)-2
        elif j==m:yield last//2,last//2+last;yield last//2+last,last//2
        else:
            a=(1<<(j-1))+(1<<j)
            yield a,a;yield a+last,(1<<(j-1))+((1<<n)-(1<<(j+1)))
        yield zrow

def chi(b,z):return 1-2*((b&z).bit_count()%2)
def check(n,T):
    for d,b in rows(n):
        odd=(d&b).bit_count()%2
        if (d in T)!=bool(odd): return False
        if odd:
            if sum(chi(b,z) for z in T):return False
        elif sum(chi(b,z) for z in T if z^d not in T):return False
    return True

def forced(n):return {a+c*(1<<(n-1)) for a in (0,1,1<<(n-2)) for c in (0,1)}
def word(n,t,a,b,c):return a+(b<<(n-2))+(c<<(n-1))+sum((t^(j%2))<<(j+1) for j in range(n-3))
def construct(n):
    F=forced(n)
    yield F|{word(n,0,a,b,c) for a,b in ((1,0),(0,1),(1,1)) for c in (0,1)}
    for p in (0,1):
        for h in (0,1):
            yield F|{word(n,0,1,1,c) for c in (0,1)}|{word(n,1,a,b,c) for a in (0,1) for b in (0,1) for c in (0,1) if (a^(b if h==0 else c))==p}

if __name__=='__main__':
    for n in range(8,21):
        F=forced(n);V=[word(n,t,a,b,c) for t in (0,1) for a in (0,1) for b in (0,1) for c in (0,1)]
        all_found={frozenset(F|set(R)) for R in combinations(V,6) if check(n,F|set(R))}
        expect={frozenset(x) for x in construct(n)} if n%2==0 else set()
        assert all_found==expect,(n,len(all_found),len(expect))
        print(n,len(all_found))
    for n in (100,102,1000):
        assert all(check(n,T) for T in construct(n));print('explicit witnesses',n,5)

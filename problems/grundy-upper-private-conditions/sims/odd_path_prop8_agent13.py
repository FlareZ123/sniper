from functools import lru_cache

def g_number(C):
    @lru_cache(None)
    def f(U):
        return max((1+f(U|c) for c in C if c&~U),default=0)
    return f(0)

def upper_sets(C):
    n=len(C);full=(1<<n)-1;best=[];k=0
    for D in range(1,1<<n):
        if D.bit_count()<k:continue
        P=[sum(1<<j for j in range(n) if C[j]&D==1<<i) for i in range(n) if D>>i&1]
        if not all(P):continue
        U=0
        for i in range(n):
            if D>>i&1:U|=C[i]
        if U!=full:continue
        if D.bit_count()>k:best=[];k=D.bit_count()
        best.append((D,P))
    return k,best

def check(n):
    N=[sum(1<<j for j in range(n) if abs(i-j)==1) for i in range(n)]
    C=[x|1<<i for i,x in enumerate(N)]
    k,Ds=upper_sets(C)
    assert len(set(N))==len(set(C))==n
    assert k==(n+1)//2 and len(Ds)==1
    assert Ds[0][0]==sum(1<<i for i in range(0,n,2))
    for D,P in Ds:
        ds=[i for i in range(n) if D>>i&1]
        U=0
        for p in P:U|=p
        X=((1<<n)-1)&~(D|U)
        for v in range(n):
            I=[i for i,p in zip(ds,P) if not(p&~C[v])]
            if not(D>>v&1):assert len(I)>=2
            for i,p in zip(ds,P):
                if p>>v&1:
                    assert i in I
                    assert all(any(N[j]>>a&1 for a in I) for j in I if j!=i)
            if X>>v&1:
                assert all(N[i]>>v&1 or any(N[i]>>a&1 for a in I) for i in I)
        assert g_number([C[i]&X for i in range(n) if X>>i&1])<=k
    assert g_number(C)==n-1>k
    return n,k,n-1

if __name__=='__main__':
    for n in range(5,16,2):print(check(n))

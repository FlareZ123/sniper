"""Exact F2 boundary checker for the unsaturated cobipartite rank theorem.
Python 3, stdlib only. The infinite-field proof is analytic.
"""
def rank2(rows):
    piv = {}
    for x in rows:
        while x:
            k = x.bit_length() - 1
            if k not in piv:
                piv[k] = x
                break
            x ^= piv[k]
    return len(piv)

def build_graph(m, n, c):
    N = m+n
    a = [sum(1<<j for j in range(m) if j!=i) for i in range(m)]
    a += [sum(1<<j for j in range(m,N) if j!=i) for i in range(m,N)]
    for i in range(m):
        for j in range(n):
            if (c>>(i*n+j))&1:
                a[i] |= 1<<(m+j)
                a[m+j] |= 1<<i
    return a

def mr2(a):
    N = len(a)
    return min(rank2([a[i] | (((s>>i)&1)<<i) for i in range(N)])
               for s in range(1<<N))

def sub2(a,keep):
    return [sum(1<<j for j,y in enumerate(keep) if (a[x]>>y)&1)
            for x in keep]

def main():
    count = 0
    bad = []
    minrank_fail = []
    for N in range(6):
        for m in range(N+1):
            n=N-m
            for c in range(1<<(m*n)):
                cr=[(c>>(i*n))&((1<<n)-1) for i in range(m)]
                t=rank2(cr)
                a=build_graph(m,n,c)
                keep=[i for i in range(m) if cr[i]]
                keep += [m+j for j in range(n) if any(x>>j&1 for x in cr)]
                k1=m-sum(i<m for i in keep)
                k2=n-sum(i>=m for i in keep)
                eps=int(k1>0 and m>=2)+int(k2>0 and n>=2)
                v=mr2(a)
                h=mr2(sub2(a,keep))
                assert v>=t+eps, (N,m,n,c,v,t,eps)
                if v!=h+eps:
                    bad.append((N,m,n,c,v,h,eps))
                if v!=t+eps:
                    minrank_fail.append((N,m,n,c,v,t,eps))
                count+=1
    assert count==213
    assert len(bad)==18 and min(x[0] for x in bad)==5
    assert len(minrank_fail)==30 and min(x[0] for x in minrank_fail)==5
    # m=3,n=2, all four edges between first two left vertices and both right.
    assert (5,3,2,15,3,1,1) in bad
    print("PASS",count,"partitioned graphs; 18 relative failures, 30 cross-rank failures, all order five")
if __name__=="__main__":
    main()

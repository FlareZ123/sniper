"""Constructive odd partition and linear-regime comb bounds; no dependencies."""
from math import isqrt, ceil
def partition(n,L,t=None):
    assert L>=2*n>=2
    if t is None:t=4*(L*L//(4*n))
    assert t%4==0 and 0<=n*t<=L*L
    c=4*(L-n)
    if t<=c:
        groups=[[2*(L-2*n+i)+1,2*(L-1-i)+1] for i in range(n)]
        groups[0].extend(range(1,2*(L-2*n),2))
        return groups
    if L>=4*n:
        groups=partition(n,L-2*n,t-c)
        for i in range(n):groups[i].extend([2*(L-2*n+i)+1,2*(L-1-i)+1])
        return groups
    k=L-t//4
    assert 0<k<n
    groups=partition(n-k,L-2*k,t)
    return groups+[[2*(L-2*k+i)+1,2*(L-1-i)+1] for i in range(k)]
def small_partition(n,L):
    assert n<=L<=2*n
    h=L-n
    return ([[2*i+1,4*h-2*i-1] for i in range(h)] + [[2*i+1] for i in range(2*h,L)])
def construct(n,T,k):
    assert 1<=k<=n and T-k>=n
    cuts=[i*n//k for i in range(k+1)]
    roots=[(cuts[i]+cuts[i+1]-1)//2 for i in range(k)]
    prefix=[max(T-i-abs(j-p) for i,p in enumerate(roots)) for j in range(n)]
    L=T-k
    groups=small_partition(n,L) if L<2*n else partition(n,L)
    m=min(p+sum(g) for p,g in zip(prefix,groups))
    centers={T-1-i:(p,0) for i,p in enumerate(roots)}
    for j,(p,g) in enumerate(zip(prefix,groups)):
        for w in g:
            r=(w-1)//2
            d=min(m-1,p+r)
            centers[r]=(j,d)
            p+=w
    assert len(centers)==T and set(centers)==set(range(T))
    for j in range(n):
        intervals=[]
        for r,(i,d) in centers.items():
            if i==j: a,b=max(0,d-r),min(m-1,d+r)
            else:a,b=0,min(m-1,r-d-abs(i-j))
            if a<=b:intervals.append((a,b))
        end=-1
        for a,b in sorted(intervals):
            if a>end+1:break
            end=max(end,b)
        assert end==m-1,(n,T,k,j,m,end)
    return m,centers
def run():
    count=0
    for n in range(1,81):
        for L in range(2*n,8*n+1):
            groups=partition(n,L)
            assert len(groups)==n
            assert sorted(w for g in groups for w in g)==list(range(1,2*L,2))
            assert min(map(sum,groups))>=4*(L*L//(4*n))
            count+=1
    print('odd partitions:',count)
    covers=0
    for n in range(3,61):
        for T in {n+1,n+max(2,n//10),n+n//2,2*n,2*n+max(2,n//10),3*n,4*n+3}:
            k=max(1,min(n,T-n,isqrt(n//10)))
            m,_=construct(n,T,k)
            L=T-k
            minsum=4*(L-n) if L<2*n else 4*(L*L//(4*n))
            assert m>=T-k+1-ceil(n/(2*k))+minsum
            covers+=1
    print('actual ball covers:',covers)
    for n in range(7,101):
        T=n+7;m=n+29
        groups=[[1,21],[5,19],[7,17],[9,15],[11,13],[3,23]]+[[w] for w in range(25,2*(T-1),2)]
        distances=sorted(abs(i-(n-1)//2) for i in range(n))
        assert len(groups)==n
        assert sorted(w for g in groups for w in g)==list(range(1,2*(T-1),2))
        assert all(T-d+sum(g)>=m for d,g in zip(distances,groups))
    print('near-balanced witnesses:',94)
if __name__=='__main__':run()

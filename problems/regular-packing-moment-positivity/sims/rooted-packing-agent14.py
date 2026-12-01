"""Exact arithmetic for rooted packing family; no numerical PSD decisions."""
from functools import lru_cache
from math import comb

def pattern(D,b,W,g):
    m=2*D
    L=[1,W+2]
    for j in range(2,D+1): L.extend((W+4*j-5,W+4*j-2))
    R=[]
    for j in range(1,D): R.extend((W+4*j,W+4*j+1))
    R.extend((L[-1]+g,L[-1]+g+1))
    K=R[-1]+b
    assert len(set(L+R))==2*m and K>=2*m
    assert all((L[i+1]-L[i]-1)*(R[i+1]-R[i]-1)==0
               for i in range(m-1))
    assert L[0]==1 and L[-1]<R[-1]<K
    active={i for i in range(m-1) if L[i+1]>L[i]+1}
    generation={i for i in active if R[i]>L[-1]}
    weights=[]
    while generation:
        weights.append(sum(L[i+1]-L[i]-1 for i in generation))
        generation={h for h in active for i in generation
                    if L[i]<R[h]<R[h+1]<L[i+1]}
    assert weights==[2]*(D-1)+[W]
    return L+[i for i in range(1,K+1) if i not in L+R]+R

def moments(D,b,W,c,n):
    weights=[2]*(D-1)+[W]
    C=c
    a=[1]
    for k in range(n):
        a.append(a[-1]*comb(C+b,b))
        C+=c+sum(weights[:k+1])
    return a

def ideal_count(pi,m,j):
    """Independent linear-extension count from actual prescribed windows."""
    K=len(pi); d=K-m; n=K+(j-1)*d
    positions=sorted(range(K),key=pi.__getitem__)
    pre=[0]*n
    for q in range(j):
        for a,b in zip(positions,positions[1:]):
            pre[q*d+b]|=1<<(q*d+a)
    succ=[[] for _ in range(n)]
    for i,p in enumerate(pre):
        while p:
            bit=p&-p;p-=bit
            succ[bit.bit_length()-1].append(i)
    full=(1<<n)-1
    @lru_cache(None)
    def rec(s,available):
        if s==full:return 1
        val=0
        t=available
        while t:
            bit=t&-t;t-=bit;i=bit.bit_length()-1
            ss=s|bit;aa=available^bit
            for z in succ[i]:
                if not(pre[z]&~ss):aa|=1<<z
            val+=rec(ss,aa)
        return val
    return rec(0,sum(1<<i for i,x in enumerate(pre) if not x))

def bareiss(matrix):
    a=[r[:] for r in matrix];p=1
    for i in range(len(a)-1):
        q=a[i][i]
        assert q!=0
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)):
                v=a[j][k]*q-a[j][i]*a[i][k]
                a[j][k],rem=divmod(v,p)
                assert rem==0
        p=q
    return a[-1][-1]

if __name__=="__main__":
    for D in (2,3,4):
        pi=pattern(D,3,1,1)
        a=moments(D,3,1,5,3)
        assert [ideal_count(pi,2*D,j) for j in range(1,5)]==a
        print("independent small ideal count",D,a)
    pi=pattern(9,3,20,1)
    assert len(pi)==59
    a=moments(9,3,20,5,13)
    for n in range(1,8):
        det=bareiss([[a[i+j+1] for j in range(n)] for i in range(n)])
        assert (det>0)==(n<7)
    assert det==-1202151623953163618471983091861978725075631478697830644823984869492754864482538991126515292063193331469938305202478986309096221655144244268537271257916597926355074754407301120000000000000000000
    print("negative shifted Hankel determinant",det)

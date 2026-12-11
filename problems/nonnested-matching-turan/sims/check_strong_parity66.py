"""Independent exact regression for the general parity first-block construction.
The uniform proof is analytic; this code checks counts and searches crossing
blocks by bipartite increasing-matching DP, not by the parity proof."""
from itertools import combinations

def missing(k,t,x,y):
    r=t+2
    return y<=r or (x<=r<y and y-x<=k+t and y%2==r%2)

def count_surplus(k,t):
    return (k-2)**2//4 - max(k-t-2,0)**2//4

def crossing_max(k,t,a,masks):
    n=2*a+t
    # A crossing matching has all its left endpoints before its right endpoints;
    # only cuts with >=a vertices on each side could give a forbidden block.
    best=0
    for cut in range(a,n-a+1):
        # LCS bit-vector DP for any allowed-entry relation. State bit j marks
        # where the increasing-matching DP prefix length first increases.
        S=0
        for x in range(1,cut+1):
            mask=(masks[x]>>cut)&((1<<(n-cut))-1)
            X=mask|S
            S=X&~(X-((S<<1)|1))
        best=max(best,S.bit_count())
    return best

def ordinary_dp(k,t,a):
    # Independent scalar DP cross-check of the bit-vector implementation.
    n=2*a+t;best=0
    for cut in range(a,n-a+1):
        row=[0]*(n-cut+1)
        for x in range(1,cut+1):
            prev=0
            for j,y in enumerate(range(cut+1,n+1),1):
                old=row[j]
                row[j]=max(row[j],row[j-1],prev+(not missing(k,t,x,y)))
                prev=old
        best=max(best,row[-1])
    return best

def check():
    profiles=0;blocks=0;patterns=0
    for k in range(2,31):
        for t in range(0,2*k+1):
            n=2*k+t
            count=sum(not missing(k,t,x,y) for x,y in combinations(range(1,n+1),2))
            assert count==(k-1)*n+count_surplus(k,t),(k,t,count)
            profiles+=1
            masks=[0]+[sum(1<<(y-1) for y in range(x+1,n+1) if not missing(k,t,x,y)) for x in range(1,n+1)]
            for a in range(1,k+1):
                m=crossing_max(k,t,a,masks)
                assert m<a,(k,t,a,m)
                blocks+=1
                if k<=8:
                    assert m==ordinary_dp(k,t,a)
                    if t<=3:
                        for U in combinations(range(1,2*a+t+1),2*a):
                            assert any(missing(k,t,x,y) for x,y in zip(U[:a],U[a:])),(k,t,a,U)
                            patterns+=1
    print('Exact edge counts:',profiles,'profiles PASS')
    print('Bipartite crossing-block bit-vector DP:',blocks,'profiles PASS; scalar DP cross-check for k<=8')
    print('Literal first-block combinations:',patterns,'patterns PASS')
if __name__=='__main__':check()

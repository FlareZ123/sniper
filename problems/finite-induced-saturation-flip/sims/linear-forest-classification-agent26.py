"""Exact finite bases for the linear-forest classification (standard library)."""
from itertools import combinations

def bits(x):
    while x:
        a=x&-x;yield a.bit_length()-1;x^=a

def base(n,D,t,count,extra=False):
    full=(1<<n)-1
    A=[sum(1<<j for j in range(n) if min((i-j)%n,(j-i)%n) in D) for i in range(n)]
    def paths(B,k,allowed=full,root=None):
        def dfs(seq,can):
            if len(seq)==k:
                if root is not None or k==1 or seq[0]<seq[-1]:yield tuple(seq)
                return
            for v in bits(B[seq[-1]]&can):
                yield from dfs(seq+[v],can&~((1<<v)|B[seq[-1]]))
        for u in ([root] if root is not None else bits(allowed)):
            yield from dfs([u],allowed&~(1<<u))
    def anti(B,P):
        U=full
        for v in P:U&=~(B[v]|(1<<v))
        return U
    def check(B,P,Q):
        assert len(set(P+Q))==len(P)+len(Q)
        for R in (P,Q):
            for i,j in combinations(range(len(R)),2):
                assert bool(B[R[i]]>>R[j]&1)==(j==i+1)
        assert all(not(B[u]>>v&1) for u in P for v in Q)
    ct=0
    for P in paths(A,t):
        ct+=1
        assert next(paths(A,t,anti(A,P)),None) is None
    assert ct==count
    for d in range(1,n//2+1):
        B=A[:];B[0]^=1<<d;B[d]^=1
        P,Q=next((P,Q) for P in paths(B,t) for Q in paths(B,t,anti(B,P)))
        assert 0 in P+Q and d in P+Q
        check(B,P,Q)
    for a in {t//2,t-t//2}:
        P,Q=next((P,Q) for P in paths(A,a,root=0) for Q in paths(A,t,anti(A,P)))
        check(A,P,Q);print('root',a,P,Q)
    if extra:
        P,Q,z=( (0,11,26),(1,16,36,17),10 )
        check(A,P,Q);assert anti(A,P+Q)>>z&1
        print('extra root port',P,Q,z)
    print('PASS',n,t,ct,n//2)

base(19,{1,2,3,5,7,8},2,114)
base(20,{2,5,6},3,300)
base(42,{2,3,8,11,13,14,15,18,19,20,21},4,22638,True)
base(36,{3,4,12,13,18},6,61596)
base(36,{3,4,13,18},7,100332)

# Exact ranks of the small ternary norm-one blocks.
def rank(A):
    A=[row[:] for row in A];n=len(A);r=0
    for j in range(n):
        i=next((i for i in range(r,n) if A[i][j]%3),None)
        if i is None:continue
        A[r],A[i]=A[i],A[r];v=A[r][j]%3
        A[r]=[(v*x)%3 for x in A[r]]
        for k in range(n):
            if k!=r:
                v=A[k][j]%3;A[k]=[(x-v*y)%3 for x,y in zip(A[k],A[r])]
        r+=1
    return r
for n,delete,expected in [(4,(1,2),(4,2,3)),(6,(0,1),(6,5,4))]:
    A=[[int(i==j or abs(i-j)==1) for j in range(n)] for i in range(n)]
    B=[x[:] for x in A];i,j=delete;B[i][j]=B[j][i]=0
    C=[x[:] for x in A];C[0][-1]=C[-1][0]=1
    assert tuple(map(rank,(A,B,C)))==expected
print('PASS ternary block ranks')

"""Exact Gaussian-integer fixtures for the squarefree criterion."""
from itertools import combinations, permutations, product
from functools import lru_cache

Z=(0,0)
ONE=(1,0)
def add(a,b): return (a[0]+b[0], a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def conj(a): return (a[0],-a[1])
def total(xs):
    s=Z
    for x in xs: s=add(s,x)
    return s
def subsets(n):
    for k in range(1,n+1):
        yield from combinations(range(n),k)
def cycle_weight(B,cyc):
    x=ONE
    for j in range(len(cyc)):
        x=mul(x,B[cyc[j]][cyc[(j+1)%len(cyc)]])
    return x
def direct(B,S):
    return total(cycle_weight(B,(S[0],)+p) for p in permutations(S[1:]))
def path_dp(B):
    @lru_cache(None)
    def p(v,T,j):
        if len(T)==1: return B[v][j]
        U=tuple(i for i in T if i!=j)
        return total(mul(p(v,U,i),B[i][j]) for i in U)
    ans={}
    for S in subsets(len(B)):
        v,*T=S
        ans[S]=B[v][v] if not T else total(mul(p(v,tuple(T),j),B[j][v]) for j in T)
    return ans
def check(B):
    ans=path_dp(B)
    for S,c in ans.items():
        assert c==direct(B,S) and c[1]==0
    return ans
def complex_fixture():
    # 5 times B in the proof, preserving signs.
    B=[[Z]*4 for _ in range(4)]
    for i in range(4):
        B[i][i]=(20,0)
        for j in range(i+1,4):
            B[i][j]=(5,0) if i==0 else (3,4)
            B[j][i]=conj(B[i][j])
    c=check(B)
    assert all(x[0]>0 for x in c.values())
    assert c[(0,1,2,3)]==(2150,0)
    assert cycle_weight(B,(0,1,2,3))[0]==-175
    # Direct closed-walk coefficient sums for total degrees <=8.
    for d in range(1,9):
        counts={}
        for w in product(range(4),repeat=d):
            m=tuple(w.count(i) for i in range(4))
            counts[m]=add(counts.get(m,Z),cycle_weight(B,w))
        assert all(x[0]>=0 and x[1]==0 for x in counts.values())
    print("PASS complex fixture, all visit counts through degree 8")
def sharp_cycle(n):
    B=[[Z]*n for _ in range(n)]
    for i in range(n):
        B[i][i]=(3,0)
        j=(i+1)%n
        B[i][j]=B[j][i]=(-1,0) if i==n-1 else (1,0)
    c=check(B)
    assert c[tuple(range(n))]==(-2,0)
    assert all(x[0]>=0 for S,x in c.items() if len(S)<n)
if __name__=="__main__":
    complex_fixture()
    for n in range(3,10):
        sharp_cycle(n)
    print("PASS signed cycle fixtures N=3..9, exact subset DP")

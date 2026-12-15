from fractions import Fraction as Q
from math import comb
from itertools import combinations

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def H(N,k,h):
    assert 0<=h<=N and 0<=k<=N
    return Q(C(N-h,k), C(N,k))
def F(N,k,h):
    return H(N,k//2,h)+H(N,(k+1)//2,h)-H(N,k,h)

assert 3+20*F(3,3,2)==Q(29,3)
assert 4+19*F(4,4,2)==Q(31,3)
assert 8+16*F(23,8,9)==Q(427888,37145)<12
for d,r,w,cap,m,budget in [(5,2,4,4,18,7),(6,3,4,8,17,6),(7,3,3,15,16,6)]:
    U=set(range(d))
    splits=list(map(set,combinations(U,r)))
    for k in range(2,d+1):
        for S in map(set,combinations(U,k)):
            z=sum((1 if k==2 else w) for s in splits if S<=s or S<=U-s)
            assert z<=cap
    assert m*cap<len(splits)*(budget+1)
    print("weighted split",d,"PASS")

def cost(n,g,h,j,a):
    d=8;m=n-d-1;u,r,s,t,v=a
    M=m if g else d
    k=t+v if g else r+s
    if k==M:return Q(1)
    N=d-(not g);W=m-g
    B=H(N,s,h)*H(W,v,j)
    R=Z=Q(0)
    if not(u and not g):
        R=H(N,r,h)*H(W,t,j)
        Z=H(N,r+s,h)*H(W,t+v,j)
    return Q(k,M)+Q(M-k,M)*(R+B-Z)
alloc=[(0,5,1,0,3),(1,0,0,3,5),(1,0,1,3,4)]
weights=[Q(3,4),Q(1,20),Q(1,5)]
assert sum(weights)==1
for n,exp in [(23,(Q(4763,7000),Q(43681,104000),Q(4212777,364000))),
              (24,(Q(961,1400),Q(4728,11375),Q(15569,1300)))]:
    m=n-9;maxima=[]
    for g in (0,1):
        vals=[]
        for h in range(2,8+g):
            for j in range(m+1-g):
                if h+j+(not g)<8:continue
                vals.append(sum(w*cost(n,g,h,j,a) for w,a in zip(weights,alloc))+Q(3,500)*(j if not g else -h))
        maxima.append(max(vals))
    total=Q(1,4)+8*maxima[0]+m*maxima[1]
    assert (*maxima,total)==exp and total<12
    print(n,*maxima,total)
print("exact rational checks PASS")

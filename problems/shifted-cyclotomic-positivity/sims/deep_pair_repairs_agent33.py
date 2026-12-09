"""Exact diagnostic for Agent33 deep pair repair theorem; no third-party deps."""
from itertools import combinations
from math import gcd, lcm

def members(ds,M):
    A=bytearray(M+1); A[0]=1
    for d in ds:
        for i in range(d,M+1):
            if A[i-d]: A[i]=1
    return A

def c2(nums,dens):
    M=max(nums)
    for k in range(1,len(dens)+1):
        for I in combinations(range(len(dens)),k):
            A=members([dens[i] for i in I],M)
            if sum(A[n] for n in nums)<k:
                return False
    return True

def quot(nums,dens):
    D=sum(nums)-sum(dens)
    assert D>=0
    M=D+max(nums+dens)
    f=[0]*(M+1);f[0]=1
    for d in dens:
        for i in range(d,M+1): f[i]+=f[i-d]
    for n in nums:
        for i in range(M,n-1,-1): f[i]-=f[i-n]
    assert not any(f[D+1:]),(nums,dens,D)
    return f[:D+1]

def add_shift(out,v,t):
    assert len(v)+t<=len(out)
    for i,x in enumerate(v): out[i+t]+=x

def conv_box(f,step,n,limit):
    if n==0: return [0]
    g=[0]*min(limit+1,len(f)+(n-1)*step)
    for i,x in enumerate(f):
        for j in range(min(n,(len(g)-1-i)//step+1)):
            g[i+j*step]+=x
    return g

def check(C,a,b,c,d,V,v0):
    W=[a,b,c,d]+V
    N=[C-w for w in W]
    P=quot(N,W);assert min(P)>=0
    T=C-d; K=T+C-b-c; g=gcd(b,c)
    assert all(T%w==0 and C%w for w in [a,b,c])
    assert C%d==0 and all(C%v==0 for v in V)
    assert all(2*w<C for w in W)
    assert all([n for n in N if n%w==0]==[T] for w in [a,b,c])
    assert not c2(N,W)
    # A unique target plus three distinct necessary pair repairs proves
    # minimality among subquotients retaining all three exceptions.
    for i,j in [(a,b),(a,c),(b,c)]:
        h=gcd(i,j)
        assert C%h
        assert sum(n%h==0 for n in N)==2
        assert sum((C-v)%h==0 for v in V)==1
    assert len(set(next(v for v in V if (C-v)%gcd(i,j)==0)
                   for i,j in [(a,b),(a,c),(b,c)]))==3
    assert not members([b,c],C)[C-v0]
    U=V.copy()
    U.remove(v0); assert (C-v0)%g==0
    for x in [b,c]:
        A=members([a,x],C)
        assert A[C-a] or any(A[C-v] and C-v>=a and A[C-v-a] for v in U)
    m=C//v0-1
    pairs=[(K-v0+C-v0,0)]+[(K-v0,j*v0) for j in range(1,m)]
    R=[0]*len(P)
    for Q,t in pairs:
        nums=[T,Q,C-a]+[C-v for v in U];dens=[a,b,c]+U
        assert c2(nums,dens),(nums,dens)
        f=quot(nums,dens);assert min(f)>=0
        add_shift(R,f,t)
    F=quot([C-a,T],[a,d]);assert min(F)>=0
    F=conv_box(F,b,T//b-1,len(P)-1)
    F=conv_box(F,c,T//c-1,len(P)-1)
    for v in V: F=conv_box(F,v,C//v-1,len(P)-1)
    add_shift(R,F,d)
    assert R==P
    return len(P),len(pairs),min(P),max(P)

def family(r,s,t):
    x,y,z=2**r,3**s,5**t
    T=x*y*z;d=T//30;C=31*d
    return C,T//x,T//y,T//z,d,[C//3,C//4,C//6],C//3

if __name__=="__main__":
    examples=[(861,12,56,210,21,[287,1,3],287)]
    examples += [family(*e) for e in [(3,2,2),(4,2,2),(3,3,2),(3,2,3)]]
    total=0
    for e in examples:
        n,k,lo,hi=check(*e); total+=n
        print("PASS",e,"coefficients",n,"transformed summands",k,"range",(lo,hi))
    print("TOTAL",total,"full coefficient comparisons")

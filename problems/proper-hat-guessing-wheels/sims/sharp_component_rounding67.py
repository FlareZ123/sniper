"""Exact odd-blocked paired-word rounding and two new step-two boundary families.

Only fixed-word, ordinary target-window feasibility is decided. A negative
result for one word is not a negative result for the path game.
"""
from math import gcd


def prefix(a):
    p = [0]
    for v in a:
        p.append(p[-1] + v)
    return p


def graph_round(R, D, certificate=False):
    """Split the two-period aggregate, own zero at 0 and m.

    Return (row0,row1), or None precisely on a fixed-word obstruction.
    With certificate=True also return the two mirrored connectivity bits.
    """
    m = len(R)
    assert m % 2 == 0 and R[0] == 0 and sum(R) % 2 == 1
    assert set(R) <= {0, 1} and m // 2 < D < m
    a = [2-r-int(i == 0) for i, r in enumerate(R)] * 2
    q = 2*m
    C = prefix(a*2)
    assert C[m] % 2 == 0
    assert max(C[i+D]-C[i] for i in range(q)) <= m
    p = list(range(q))
    size = [1]*q

    def root(i):
        while p[i] != i:
            p[i] = p[p[i]]
            i = p[i]
        return i

    def join(i,j):
        i,j = root(i % q),root(j % q)
        if i == j:
            return
        if size[i] < size[j]:
            i,j = j,i
        p[j] = i
        size[i] += size[j]

    for i,v in enumerate(a):
        if v == 2:
            join(i,i+1)
        if C[i+D]-C[i] == m:
            join(i,i+D)
    u,v = root(0)==root(m), root(1)==root(m+1)
    if u and v:
        return (None,(u,v)) if certificate else None
    if not v:
        r = root(m+1)
        e = [0 if C[i]%2==0 else (1 if root(i)==r else -1)
             for i in range(q)]
    else:
        r = root(m)
        e = [-1 if C[i]%2 else (-2 if root(i)==r else 0)
             for i in range(q)]
    e.append(e[0])
    X = [(C[i]+e[i])//2 for i in range(q+1)]
    row0 = [X[i+1]-X[i] for i in range(q)]
    row1 = [v-u for u,v in zip(row0,a)]
    assert set(row0)<= {0,1} and set(row1)<= {0,1}
    assert row0[0]==0 and row0[m]==1
    assert sum(row0)==sum(row1)==C[m]
    for row in (row0,row1):
        P = prefix(row*2)
        assert max(P[i+D]-P[i] for i in range(q))<=m//2
    pair = (row0,row1)
    return (pair,(u,v)) if certificate else pair


def orbit_certificate(R,D):
    """Independent exact contraction of the equality graph to singleton ranks."""
    m,d=len(R),sum(R)
    assert m%2==0 and R[0]==0 and d%2==1
    a=[2-r-int(i==0) for i,r in enumerate(R)]
    T=m-d-1;S=m-T;H=m-D;b=T-H;K=H-b
    assert 0<=b<H and 0<K<S
    P=prefix(a*2)
    assert max(P[i+D]-P[i] for i in range(m))<=m
    g=gcd(S,K);n=S//g;k=K//g
    B=[0]*S;rank=0
    for v in a:
        if v==1:
            rank+=1
        else:
            B[rank%S]+=1
    assert rank==S and sum(B)==T
    Q=prefix(B*2)
    saturated=[True]*g
    for r in range(S):
        I=Q[r+K]-Q[r+1]
        assert I+B[(r+K)%S]>=b
        if I>b:
            saturated[r%g]=False
    U=[sum(B[r::g]) for r in range(g)]
    delta=T*H-m*b
    assert all(not sat or g*u>=delta for sat,u in zip(saturated,U))
    mirrored=tuple(saturated[r] and (n+k)%2==1 for r in (0,1))
    return mirrored, (g,n,k,delta,T,U)


def arithmetic_rounds_all(m,d,D):
    """Sufficient criterion for every aggregate-admissible own-zero word."""
    assert m%2==0 and d%2==1
    T=m-d-1;S=d+1;H=m-D;b=T-H;K=H-b
    if not (0<=b<H and 0<K<S):
        return False
    g=gcd(S,K)
    return (S//g+K//g)%2==0 or 2*(T*H-m*b)>g*T


def boundary(x,k):
    """Both newly admitted low-slack step-two families; even x>=10, k=0,1."""
    assert x>=10 and x%2==0 and k in (0,1)
    H=x-3;h=x-1;a=(x-2)//2
    m=x*x-6*x+12-2*k;s=m//2;w=m+x;d=m-x+1;t=m+x-2;D=m-x+3
    assert m*m//w==d and m*m//t==D
    z=[0]*h;z[-1]=z[a-1]=1+k;z[0]=H-1;z[a]=H-4
    gaps=[H-v for v in z]
    assert sum(gaps)==m and min(gaps)>0
    R=[1]*m;p=0
    for v in gaps:
        R[p]=0;p+=v
    assert sum(R)==d and R[0]==0
    P=prefix(R*2)
    assert max(P[i+w//2]-P[i] for i in range(m))<=s
    mirrored, data=orbit_certificate(R,D)
    g,n,k2,delta,T,U=data
    if k==0:
        assert g==2 and min(U)==1 and delta>2
    else:
        assert g==H-1 and (n+k2)%2==0
    pair,bits=graph_round(R,D,certificate=True)
    assert bits==mirrored and pair is not None
    return (s,w,d,D),R,pair


def split_ok(s,w,d):
    g=gcd(gcd(s,w),d);S=s//g;W=w//g;D=d//g
    for V in (W,D):
        A=V//gcd(V,S)
        if gcd(A//gcd(A,4),S)==1:
            return True
    return False


def test():
    from itertools import combinations
    checked=bad=0
    for m in range(4,17,2):
        for d in range(m//2+1,m):
            if d%2==0:
                continue
            for red in combinations(range(1,m),d):
                R=[int(i in red) for i in range(m)]
                P=prefix([2-r-int(i==0) for i,r in enumerate(R)]*2)
                for D in range(d+1,m):
                    T=m-d-1;H=m-D;b=T-H
                    if not (0<=b<H):
                        continue
                    if max(P[i+D]-P[i] for i in range(m))>m:
                        continue
                    pair,bits=graph_round(R,D,True)
                    orb,_=orbit_certificate(R,D)
                    assert orb==bits
                    if arithmetic_rounds_all(m,d,D):
                        assert pair is not None
                    checked+=1;bad+=pair is None
    print('small admissible words:',checked,'obstructed:',bad)
    for x in range(10,101,2):
        for k in (0,1):
            boundary(x,k)
    params,_,_=boundary(316,0)
    assert params==(48986,98288,97657,97659) and not split_ok(*params[:3])
    print('92 boundary cases + large non-split case:',params,'PASS')


if __name__=='__main__':
    test()

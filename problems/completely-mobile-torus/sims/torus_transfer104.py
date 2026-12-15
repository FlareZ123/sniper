"""Exact constructive checks for the antipodal-gap transfer theorem."""
from itertools import combinations, product
from random import Random

def dist(a,b,n):
    z=(a-b)%n
    return min(z,n-z)

def gp(points,widths):
    if len(set(points))!=len(points): return False
    for a,b,c in combinations(points,3):
        u,v,w=(sum(dist(x,y,n) for x,y,n in zip(p,q,widths))
               for p,q in ((a,b),(b,c),(a,c)))
        if u+v<=w or u+w<=v or v+w<=u: return False
    return True

def signature(xs,n):
    return tuple(dist(xs[a],xs[b],n)+dist(xs[b],xs[c],n)==dist(xs[a],xs[c],n)
                 for a,b,c in product(range(len(xs)),repeat=3)
                 if a!=b and b!=c and a!=c)

def generic(xs,n):
    return len({(2*x+e*n)%(2*n) for x in xs for e in (0,1)})==2*len(xs)

def compress(xs,n):
    k=len(xs); Q=4*k+2; N=n*Q
    a=[Q*x+i for i,x in enumerate(xs)]
    assert generic(a,N)
    order=sorted(a+[(x+N//2)%N for x in a])
    y=[order.index(x) for x in a]
    assert generic(y,2*k)
    assert signature(a,N)==signature(y,2*k)
    assert all(not t or s for s,t in zip(signature(xs,n),signature(y,2*k)))
    return y

def expand(xs,n,N):
    assert N>=n and n==2*len(xs) and generic(xs,n)
    ys=[N*x//n for x in xs]
    assert generic(ys,N) and signature(ys,N)==signature(xs,n)
    return ys

def sweep(xs,N):
    k=len(xs)
    assert N>2*k and generic(xs,N)
    order=sorted(((2*x+e*N)%(2*N),i) for i,x in enumerate(xs) for e in (0,1))
    gaps=[(order[(i+1)%(2*k)][0]-order[i][0])%(2*N) for i in range(2*k)]
    assert gaps[:k]==gaps[k:] and sum(gaps[:k])==N
    i=next(i for i,g in enumerate(gaps[:k]) if g>=3)
    moves=[order[(i-j)%(2*k)][1] for j in range(k)]
    assert len(set(moves))==k
    return moves

def check_sweep(xs,N):
    ss=signature(xs,N); initial=xs[:]; states=[tuple(xs)]
    for i in sweep(xs,N):
        xs=xs[:]; xs[i]=(xs[i]+1)%N
        assert generic(xs,N) and signature(xs,N)==ss
        states.append(tuple(xs))
    assert xs==[(x+1)%N for x in initial]
    return states

def transfer(S,widths,target):
    k=len(S); d=len(widths)
    cols=[expand(compress(list(xs),n),2*k,N) for xs,n,N in zip(zip(*S),widths,target)]
    P=list(zip(*cols)); assert gp(P,target)
    for a,N in enumerate(target):
        for ys in check_sweep(cols[a],N):
            Q=[tuple(ys[i] if j==a else P[i][j] for j in range(d)) for i in range(k)]
            assert gp(Q,target)
    return P

def directions(a,b,widths):
    s=tuple(1 if 2*((y-x)%n)<n else -1 for x,y,n in zip(a,b,widths))
    return tuple(s[0]*t for t in s)

def blow_up(S,widths):
    d=len(widths)
    allc=[(1,)+c for c in product((1,-1),repeat=d-1)]
    unused=[[c for c in allc if c not in {directions(p,q,widths) for q in S if p!=q}] for p in S]
    R=(1<<max(map(len,unused)))-1; L=6*R+1
    target=[n*L for n in widths]; out=[]
    for p,C in zip(S,unused):
        for bits in product((0,1),repeat=len(C)):
            offset=[sum(bit*c[j]*(1<<(len(C)-1-i)) for i,(bit,c) in enumerate(zip(bits,C))) for j in range(d)]
            out.append(tuple((L*x+z)%n for x,z,n in zip(p,offset,target)))
    assert gp(out,target)
    return out,target

def main():
    checked=0
    for k in range(2,5):
        for N in range(2*k+1,2*k+5):
            for T in combinations(range(N),k):
                xs=list(T)
                if generic(xs,N): check_sweep(xs,N); checked+=1
    rng=Random(104); perturbed=0
    for k in range(2,8):
        for n in range(3,13):
            for _ in range(8):
                xs=[rng.randrange(n) for _ in range(k)]; y=compress(xs,n)
                for N in (2*k+1,2*k+2,2*k+7): check_sweep(expand(y,2*k,N),N)
                perturbed+=1
    S=[(0,0),(1,4),(2,8),(4,12),(6,2),(10,6),(12,10)]
    assert gp(S,[14,14]) and all(generic(list(xs),14) for xs in zip(*S))
    P,widths=blow_up([(x,y,x) for x,y in S],[14]*3)
    assert len(P)==28
    Q=transfer(P,widths,[57,58,61]); assert len(Q)==28
    print('sweep subsets:',checked,'perturbed coordinate lists:',perturbed)
    print('28-robot certificate in C57 x C58 x C61:',Q)
    print('PASS')

if __name__=='__main__': main()

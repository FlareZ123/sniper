"""Exact coefficientwise per-cut diagnostic for Agent 42's one-low theorem."""
from itertools import combinations
from math import prod, factorial
from functools import lru_cache

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        if u:
            for j,v in enumerate(b):
                c[i+j]+=u*v
    return tuple(c)

def mp(seq):
    a=(1,)
    for b in seq:a=mul(a,b)
    return a

@lru_cache(None)
def R(n):return mp((i,1) for i in range(n))

@lru_cache(None)
def omit(n,i):return mp((j,1) for j in range(n) if j!=i)

def cut(M,q):
    # Return V*(P_q-B_q), exact integer coefficients in increasing order.
    V=prod(b-a for i,a in enumerate(M) for b in M[i+1:])
    out=[0]*(sum(M)+len(M))
    for j,m in enumerate(M):
        if m<q:continue
        H=mp(R(v) for i,v in enumerate(M) if i!=j)
        P=mul(H,omit(m,m-q))
        B=mp((H,R(m-q),mp((q-v,-1) for i,v in enumerate(M) if i!=j)))
        den=prod(m-v for i,v in enumerate(M) if i!=j)
        assert V%den==0
        for i,v in enumerate(P):out[i]+=V*v
        for i,v in enumerate(B):out[i]-=V//den*factorial(q-1)*v
    return out

if __name__=='__main__':
    count=0
    for r in range(2,9):
        for M in combinations(range(11),r):
            for q in range(M[0]+1,M[1]+1):
                assert min(cut(M,q))>=0,(M,q,cut(M,q))
                count+=1
    assert count==3938
    assert cut((0,1,2),2)[3]==-1
    print(count,'exact one-low cuts PASS; two-low obstruction reproduced')

# Order-three aggregate and exceptional-pair tests (analytic §6).
if __name__ == "__main__":
    n3 = 0
    for M in combinations(range(19), 3):
        sums = [0] * (sum(M) + 3)
        for q in range(1, M[-1]+1):
            for i, t in enumerate(cut(M, q)):
                sums[i] += t
        assert min(sums) >= 0, M
        n3 += 1
    for c in range(2, 61):
        assert min(a+b for a,b in zip(cut((0,1,c),1),cut((0,1,c),2))) >= 0, c
    assert cut((0,3,4,5,6,7),6)[24] == -449280
    print("order-three aggregate", n3, "exceptional pairs", 59, "rank-six obstruction verified")

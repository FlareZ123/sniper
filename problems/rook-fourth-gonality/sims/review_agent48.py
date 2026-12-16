#!/usr/bin/env python3
"""Independent exact demand and arithmetic tests for Agent 48's fourth-gonality review."""
from itertools import combinations_with_replacement
from math import comb

def witnesses(n):
    for p in range(4):
        yield (p,) * n + (3-p,) * n
    for p in (1, 2):
        base = [p]*n + [3-p]*n
        for j in range(n):
            for S in ((j,), (n+j,), (j, n+j)):
                x = base.copy()
                for v in S:
                    x[v] += n
                    for u in range(2*n):
                        if u != v and (u//n == v//n or u%n == v%n):
                            x[u] -= 1
                assert min(x) >= 0 and sum(x) == 3*n
                yield tuple(x)

def check_rank5(n):
    ws = list(witnesses(n))
    count = 0
    for demand in combinations_with_replacement(range(2*n), 5):
        e = {v: demand.count(v) for v in set(demand)}
        assert any(all(w[v] >= k for v,k in e.items()) for w in ws), (n,demand)
        count += 1
    assert count == comb(2*n+4, 5)
    return count

def higher_witnesses(m,n):
    p=[m-1]+[1]*(m-1)
    def lift(x): return tuple(z for z in x for _ in range(n))
    yield lift(p)
    for v in range(m):
        x=[0]*m; x[0]=m-2; x[v]+=m
        yield lift(x)
    yield lift([0]+[2]*(m-1))
    base=list(lift(p))
    for v in range(m*n):
        x=base.copy(); x[v]+=m+n-2
        for u in range(m*n):
            if u!=v and (u//n==v//n or u%n==v%n): x[u]-=1
        assert min(x)>=0 and sum(x)==2*(m-1)*n
        yield tuple(x)
    for j in range(n):
        x=tuple(z+n-1 if u%n==j else z-1 for u,z in enumerate(base))
        assert min(x)>=0 and sum(x)==2*(m-1)*n
        yield x

def check_rank4(m,n):
    ws=list(higher_witnesses(m,n)); count=0
    for demand in combinations_with_replacement(range(m*n),4):
        e={v:demand.count(v) for v in set(demand)}
        assert any(all(w[v]>=k for v,k in e.items()) for w in ws),(m,n,demand)
        count+=1
    assert count==comb(m*n+3,4)
    return count

def row_arithmetic(n, m):
    c=n-m+1
    for k,W in ((3,4),(4,4),(3,5),(4,5),(5,5),(4,6),(5,6)):
        if k>n: continue
        A=k*(k+1)//2-W
        for s in range(k,n+1):
            num=2*s*n*(k-2)-2*n*A+c*s*(n-s)
            if (k,W)==(3,4) and c==1:
                if s>=4: assert num >= 2*s*(n-2)
            else:
                bound={(3,4):n-2,(4,4):n-2,(3,5):n-1,(4,5):n-1,
                       (5,5):n,(4,6):n,(5,6):n}[k,W]
                assert num>=2*s*bound, (m,n,k,W,s)
    assert (2*n-1)*m > 2*(m-1)*n-1
    assert (2*n-2)*m > 2*(m-1)*n-1
    assert 3*(m-2)*n >= 2*(m-1)*n if m>=4 else True
    assert all(3*k-min(k,2)-k*(k-1)+k <= 4 for k in range(n+1))

if __name__ == '__main__':
    total=0
    for n in range(3,11):
        q=check_rank5(n); total+=q
        print(f'n={n}: all {q} demands covered',flush=True)
    for n in range(3,101):
        for m in range(3,n+1): row_arithmetic(n,m)
    print(f'{total} degree-five demands covered; row arithmetic checked for 4851 rectangles through n=100.')
    total4=sum(check_rank4(m,n) for n in range(3,8) for m in range(3,n+1))
    print(f'{total4} degree-four demands covered on all 15 rectangles 3<=m<=n<=7.')

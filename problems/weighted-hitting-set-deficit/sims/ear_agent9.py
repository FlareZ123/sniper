"""Exact diagnostics for frequency-two ear attachment (not a proof premise)."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from random import Random


def W(n, edges):
    a = [F(1) for _ in range(n)]
    b = [[F(0) for _ in range(n)] for _ in range(n)]
    for (i, j), x in edges.items():
        a[i] -= x; a[j] -= x
        b[i][j] = b[j][i] = x
    assert min(a, default=F(0)) >= 0
    @lru_cache(None)
    def go(S):
        if not S:
            return F(1)
        v, *rest = S
        total = a[v] * go(tuple(rest))
        for center in S:
            leaves = [u for u in S if u != center and b[center][u]]
            for k in range(1 if center == v else 2, len(leaves) + 1):
                for L in combinations(leaves, k):
                    if center != v and v not in L:
                        continue
                    weight = F(1)
                    for u in L:
                        weight *= b[center][u]
                    total += weight * go(tuple(u for u in S if u != center and u not in L))
        return total
    return go(tuple(range(n)))


def P(a,b,c):
    A,B = 1-a,1-b
    return A*B*((A-c)*(B-c)+c)+a*B*B+b*A*A+a*b


def core_order_checks():
    q1,q2,q3=F(3,4),F(19,27),F(175,256)
    p=F(55,87)
    R=q1*q3/q2**2; T=q1/q2; Q=R**2*T
    assert R**3>=T and T**3>=R**4 and T**2>=R
    assert q3**(-1)*(q2/q3)**(-3)/Q>1
    assert q3**2*q2**3>p**4
    assert sum(F(1, __import__('math').factorial(i)) for i in range(7))+F(8,7*5040)<F(87,32)
    fail=[]
    for n in range(9,39,2):
        i=(3*n+7)//8 if n not in (11,19) else (3*n+5)//8
        b=n-i;D=(3*(b-i)+1)//2;u=max(0,2*b-3*i)
        if (q3**b*(q2/q3)**D)**5*Q**u < p**(5*((n-1)//2)):
            fail.append(n)
    assert fail == [9,11,13,15,19,21,23,29]
    print('Exact packing constants and finite odd-order table PASS')


def main():
    rng = Random(93419)
    count = 0
    for n in range(2,7):
        for _ in range(160):
            budget = [12]*n
            edges = {}
            pairs = [(i,j) for i in range(n) for j in range(i+1,n) if (i,j)!=(0,1)]
            rng.shuffle(pairs)
            for i,j in pairs:
                x = rng.randrange(min(budget[i],budget[j])+1)
                if x:
                    edges[i,j] = F(x,12)
                    budget[i]-=x;budget[j]-=x
            ai=rng.randrange(budget[0]+1);bi=rng.randrange(budget[1]+1)
            ci=rng.randrange(12-max(ai,bi)+1)
            a,b,c = F(ai,12),F(bi,12),F(ci,12)
            new = dict(edges)
            new[0,n]=a; new[1,n+1]=b; new[n,n+1]=c
            assert W(n+2,new) >= W(n,edges)*P(a,b,c)
            assert P(a,b,c) >= F(9,16)
            count+=1
    grid=0
    for ci in range(25):
        for ai in range(25-ci):
            for bi in range(25-ci):
                a,b,c=F(ai,24),F(bi,24),F(ci,24)
                assert W(4,{(0,2):a,(1,3):b,(2,3):c}) == P(a,b,c) >= F(9,16)
                grid+=1
    print(f'{count} arbitrary-core attachments; {grid} path profiles PASS')
    core_order_checks()


if __name__ == '__main__':
    main()

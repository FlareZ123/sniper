"""Direct signed-prime-jump determinant diagnostic (Python 3, stdlib)."""
from collections import defaultdict
from itertools import combinations
from math import factorial


def insert(mask, indices):
    sign = 1
    for i in reversed(indices):
        bit = 1 << (i-1)
        if mask & bit:
            return 0, 0
        if (mask & (bit-1)).bit_count() % 2:
            sign = -sign
        mask |= bit
    return mask, sign


def jump(v, p):
    out = defaultdict(int)
    for mask, a in v.items():
        remaining = mask
        while remaining:
            bit = remaining & -remaining
            remaining ^= bit
            target = bit << p
            if not (mask & target):
                crossed = (mask & (target-2*bit)).bit_count()
                out[mask ^ bit ^ target] += a * (-1 if crossed % 2 else 1)
        for indices, c in [((p,), 1)] + [((i,p-i), 2*(-1)**i) for i in range(1,(p+1)//2)]:
            target, sign = insert(mask, indices)
            if sign:
                out[target] += a*c*sign
    return {s:a%p for s,a in out.items() if a%p}


def moments(mask, p, L):
    v = {mask:1}
    ans = []
    for m in range(L+1):
        ans.append(sum(v.values())*pow(factorial(m),-1,p)%p)
        if m < L:
            v = jump(v,p)
    return ans


def det(A,p):
    A = [r[:] for r in A]
    result=1
    for i in range(len(A)):
        j=next((j for j in range(i,len(A)) if A[j][i]%p),None)
        if j is None:
            return 0
        if j!=i:
            A[i],A[j]=A[j],A[i]
            result=-result
        pivot=A[i][i]%p
        result=result*pivot%p
        for j in range(i+1,len(A)):
            a=A[j][i]*pow(pivot,-1,p)%p
            A[j]=[(x-a*y)%p for x,y in zip(A[j],A[i])]
    return result%p


def main():
    cases=0
    for p,L in [(7,3),(11,5),(13,6),(17,4)]:
        cols=[moments((1<<l)-1,p,L) for l in range(L+1)]
        actual=det(list(map(list,zip(*cols))),p)
        expected=pow(5,sum(l//2 for l in range(L+1)),p)
        assert actual==expected,(p,L,actual,expected)
        b=(p-1)//2
        for l in range(L+1):
            # Extremal and central small-index subsets, not exhaustive.
            samples=list(combinations(range(b),l))
            for sub in {samples[0],samples[-1],samples[len(samples)//2]}:
                assert moments(sum(1<<i for i in sub),p,L)==cols[l],(p,L,sub)
                cases+=1
        print(f'p={p}, L={L}: normalized determinant={actual} (expected {expected})')
    print(f'PASS: 4 determinants, {cases} independent small-index moment comparisons')

if __name__=='__main__':
    main()

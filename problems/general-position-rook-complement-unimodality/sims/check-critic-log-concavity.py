from math import comb, factorial
from itertools import combinations


def coeff(a, b):
    n = a*b
    if a == 1 or a == b == 2:
        return [comb(n,k) for k in range(n+1)]
    if a == 2:
        return [1,n,comb(n,2)]+[2*comb(b,k) for k in range(3,b+1)]
    return [1,n,comb(n,2)]+[a*comb(b,k)+b*comb(a,k)+factorial(k)*comb(a,k)*comb(b,k)+comb(a,2)*comb(b,2)*comb(4,k) for k in range(3,max(b,4)+1)]


def direct(a,b):
    # Enumerate vertex subsets by forbidden metric triples, not formula.
    cells = [(i,j) for i in range(a) for j in range(b)]
    n = len(cells)
    d = [[0 if x == y else 1 if x[0] != y[0] and x[1] != y[1] else n+1 for y in cells] for x in cells]
    for k in range(n):
        for i in range(n):
            for j in range(n):
                d[i][j] = min(d[i][j],d[i][k]+d[k][j])
    forbidden=[]
    for i,j,k in combinations(range(n),3):
        u,v,w=sorted([d[i][j],d[i][k],d[j][k]])
        if w <= n and u+v == w:
            forbidden.append((1<<i)|(1<<j)|(1<<k))
    out=[0]*(n+1)
    for m in range(1<<n):
        if all(m&f != f for f in forbidden):
            out[m.bit_count()] += 1
    while out[-1]==0: out.pop()
    return out


def failures(c):
    return [k for k in range(1,len(c)-1) if c[k]**2 <= c[k-1]*c[k+1]]


def is_unimodal(c):
    down=False
    for u,v in zip(c,c[1:]):
        if v<u: down=True
        if down and v>u: return False
    return True


def expected_valley(a,b):
    return (a==2 and b==8) or (a==3 and 11<=b<=17) or (a==4 and 12<=b<=39) or (a>=5 and 2*a+4<=b<=(a+1)*factorial(a-1)+2*a+1)


def main():
    count=0
    for a in range(1,5):
        for b in range(a,19//a+1):
            assert direct(a,b)==coeff(a,b),(a,b)
            count+=1
    total=0
    for a in range(1,51):
        for b in range(a,221):
            c=coeff(a,b)
            assert is_unimodal(c) != expected_valley(a,b),(a,b)
            if a>=4:
                assert failures(c)==([a+1] if b>=a+2 else []),(a,b,failures(c))
                if b>=a+2: assert c[a+1]**2<c[a]*c[a+2]
            total+=1
    # Factorial-size b boundary: no giant full polynomials needed.
    for a in range(5,101):
        r=(a+1)*factorial(a-1)+2*a+1
        for b in (r,r+1):
            ca=(a+factorial(a))*comb(b,a)+b
            nxt=a*comb(b,a+1)
            assert (nxt>ca)==(b==r+1)
    print(f'{count} direct metric enumerations; {total} exact sequences; 192 factorial-boundary tests PASS')


if __name__=='__main__': main()

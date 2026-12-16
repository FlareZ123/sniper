from itertools import combinations
from math import gcd

def check(A):
    assert len(set(A)) == len(A)
    d = [gcd(a,b) for a,b in combinations(A,2)]
    assert len(d) == len(set(d))
    return sorted(d)

def search(N,k):
    counts=[0]*(k+1)
    def dfs(A,lo,used):
        counts[len(A)]+=1
        if len(A)==k:
            return A
        for x in range(lo,N+1):
            ds=[gcd(x,y) for y in A]
            new=set(ds)
            if len(new)==len(ds) and not (used & new):
                sol=dfs(A+[x],x+1,used|new)
                if sol is not None:
                    return sol
    sol=dfs([],1,set())
    return sol,counts

if __name__=="__main__":
    assert search(53,5)[0] is None
    assert check([4,9,12,18])
    assert check([8,24,27,36,54])
    A=[1800,2400,2673,2772,2800,2835,2970,3402,3520,3696,3780]
    assert len(check(A))==55 and max(A)<15*2**8
    print("verified P3592 known value, a(5)=54, and a(11)<=3780")
    print(check(A))

"""Exhaustive labeled incidence posets; diagonal matchings suffice for theorem."""
from itertools import product
import random

def check(rows, c, bottom):
    m = len(rows)
    t = m+c
    n = t+1+bottom
    allmask = (1<<n)-1
    up = [(1<<i) | (row<<m) | (1<<t) for i,row in enumerate(rows)]
    up += [(1<<i)|(1<<t) for i in range(m,t)] + [1<<t]
    if bottom:
        up.append(allmask)
    def minimal(mask):
        ans = mask
        while mask:
            bit = mask & -mask
            mask ^= bit
            ans &= ~(up[bit.bit_length()-1] & ~bit)
        return ans
    u = [[minimal(up[a]&up[x]) for x in range(n)] for a in range(n)]
    goal=(n-1)//2
    for a in range(n):
        for b in range(a+1,n):
            if sum(bool(u[a][x]&u[b][x]) for x in range(n) if x not in (a,b)) >= goal:
                return
    assert n==1, (rows,c,bottom,u)

def main():
    count=0
    for s in range(8):
        for c in range(s+1):
            m=s-c
            for rows in product(range(1,1<<c), repeat=m):
                for bottom in (0,1):
                    check(rows,c,bottom)
                    count+=1
    print('exhaustive incidence presentations:',count)
    rng=random.Random(513565)
    for i in range(2000):
        m=rng.randrange(1,16); c=rng.randrange(1,16)
        rows=[rng.randrange(1,1<<c) for _ in range(m)]
        check(rows,c,i%2)
    print('random larger presentations: 2000; PASS')

if __name__=='__main__':
    main()

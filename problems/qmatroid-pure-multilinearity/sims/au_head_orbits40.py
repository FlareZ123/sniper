"""All degree-d head / surviving scalar-hole pairs, modulo exact independent PGL2 and simultaneous Frobenius."""
from AULoewner40 import gf,MODS,basis
from functools import reduce
from operator import xor
import sys

def representatives(d):
    mul,power,inv,sq=gf(d,MODS[d]); Q=1<<d
    def mob(a):return {a,a^1,inv[a],inv[a]^1,inv[a^1],inv[a^1]^1}
    seen=set();reps=[]
    for a in range(2,Q):
        if len(set(sq[a]))!=d:continue
        rmax=(d+2)//4
        vals=[reduce(xor,(power(a,j) for j in range(rmax+1) if p>>j&1),0) for p in range(1<<(rmax+1))]
        betas={power(mul(x,inv[y]),4) for x in vals for y in vals if y}-{0,1}
        for b in sorted(betas):
            if (a,b) in seen:continue
            orb={(x,y) for i in range(d) for x in mob(sq[a][i]) for y in mob(sq[b][i])}
            assert min(orb)==(a,b)
            seen |= orb
            cs=[mul(b^sq[b][j],power(inv[a^sq[a][j]],2)) for j in range(1,d)]
            rank=len(basis(reduce(xor,(mul(c,sq[1<<i][j]) for j,c in enumerate(cs,1)),0) for i in range(d)))
            reps.append((a,b,rank//2,len(orb)))
    assert len(seen)==sum(len(set(sq[a]))==d for a in range(Q))*(2**(2*((d+2)//4)+1)-2)
    return reps
if __name__=='__main__':
    for d in map(int,sys.argv[1:] or [4,5,6,7,8]):
        print(d,representatives(d))

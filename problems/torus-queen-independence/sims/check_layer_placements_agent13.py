"""Exact verification of full-period toroidal queen placements, no dependencies."""
from itertools import product

SEQUENCES = {
    25: [3,18,11,7,0,15,20,4,10,24,17,-1,-1,21,2,9,16,22,-1,-1,1,19,8,14,23],
    49: [-1,31,-1,12,6,1,5,33,21,32,14,23,44,4,24,46,-1,22,35,-1,0,27,36,8,3,25,-1,-1,39,48,-1,2,40,19,29,7,26,-1,11,-1,28,10,43,-1,-1,20,38,45,-1],
}
EXPECTED = {25:525, 49:1813}
D = [e for e in product((-1,0,1), repeat=3) if next((a for a in e if a), 0)==1]
assert len(D)==13

def check(n,u):
    assert len(u)==n and all(-1<=v<n for v in u)
    levels=[(z,v) for z,v in enumerate(u) if v>=0]
    for m in range(-3,4):
        assert len({(v-m*z)%n for z,v in levels})==len(levels), (n,m)
    S={((v-2*y)%n,y,z) for z,v in levels for y in range(n)}
    assert len(S)==EXPECTED[n]
    for x in S:
        assert ((x[0]-2)%n,(x[1]+1)%n,x[2]) in S
        for e in D:
            for t in range(1,n):
                assert tuple((a+t*b)%n for a,b in zip(x,e)) not in S, (n,x,e,t)
    print(n,len(S),"PASS")

if __name__=="__main__":
    for n,u in SEQUENCES.items():
        check(n,u)

"""Literal elementary-abelian packing and difference-basis certificates.
No random search, external library, or unstated rank assumptions.
Digits in base p are vector coordinates (least significant first).
"""
from itertools import product

WITNESSES = [
 (2,5,[0,11,22,12,21,27],[17,9,27,3],[4,27]),
 (2,5,[0,26,1,24,16,4,5],[18,4],[6,8,1,15]),
 (2,5,[0,26,25,22,10,1,15,5],[16,14],[24,12,30,10]),
 (2,7,[0,84,57,122,93,119,65,7,81],[98,105,106,9,37,22,112,104],[51,102,18,9,82,33]),
 (2,6,[0,4,48,8,49,39,26,45,59,20],[53,29,51,27],[63,13]),
 (3,3,[0,22,13,5],[14,17,13,20],[23,9,7]),
 (3,4,[0,16,79,37,61],[34,21,37,62,42,77,9,58,20],[71,21,6,9,37,40,44,32]),
 (5,2,[0,12,2],[7,18,1,10,24,23,2],[24,7,13,18,4]),
 (7,2,[0,21,45,1,24,38,41,5],[34,40,9],[30,27]),
 (11,2,[0,96,37],
  [40,45,33,24,75,63,53,99,32,98,103,56,109,42,12,46,55,1,11,64,54,22,113,35,110,86,23,0,52,34,43],
  [86,76,97,63,46,44,34,45,62,109,120,100,77,79,59,42,65,94,106,108,66,78,55,43,56,37,87,48,64]),
]
BASES = [(3,3,[0,15,7,18,17,3]), (5,2,[0,22,14,16,21,11]),
         (7,2,[0,35,13,23,41,11,32,42,27])]

def check_list(p,r,xs):
    assert len(set(xs))==len(xs) and all(0<=x<p**r for x in xs)

def op(p,r,x,y,sign):
    return sum(((x//p**i + sign*(y//p**i))%p)*p**i for i in range(r))

def differences(p,r,a):
    return {op(p,r,x,y,-1) for x in a for y in a}

def maximal(p,r,a,b):
    d=differences(p,r,a)
    return (all(op(p,r,x,y,-1) not in d for x in b for y in b if x!=y)
        and len({op(p,r,x,y,1) for x in b for y in d})==p**r)

def clog(p,k):
    r=0; t=1
    while t<k:r+=1;t*=p
    return r

def main():
    for p,r,a,b,c in WITNESSES:
        for xs in (a,b,c):check_list(p,r,xs)
        assert 0 in a and len(b)!=len(c)
        assert maximal(p,r,a,b) and maximal(p,r,a,c)
        assert r<=clog(p,len(a))+3
        print(f'p={p}, r={r}, k={len(a)}: {len(b)} vs {len(c)} maximal packings')
    for p,r,a in BASES:
        check_list(p,r,a)
        assert len(differences(p,r,a))==p**r
        print(f'p={p}, r={r}, k={len(a)}: difference basis')
    # Arithmetic-only checks on the generic base inequalities.
    for p in (7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,97,101,127,997):
        for k in range(p//3+1,p//2+1):
            assert 4*k-5>=p
        k=(p+1)//2; a=(k+1)//2
        assert 3*a<=p and 3*(p-1)//2>p
    print('All literal certificates and sample arithmetic checks passed.')
if __name__=='__main__':main()

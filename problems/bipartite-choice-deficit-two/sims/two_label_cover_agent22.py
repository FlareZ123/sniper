"""Finite exact certificate for the two-label coordinate-line theorem.
No solver required. Prefix types 0..6: all three, just 1+2, just 0+1,
all 1, just 0+2, all 2, all 0. U/P/R/X/Z are the five prefix covers.
"""
from itertools import product
from collections import Counter

PREFIX = '''- R P - R U - U P
- - P - R Z U U U
P Z P P Z Z P Z P
R R U R R U R Z Z
- - P - X P U U U
U Z U U U U U Z U
P U P U U U - U P
- - Z - X Z - X U
P Z P U U U - R X'''.split()
SUFFIX = [line.split() for line in '''*100 *101 *110 2*20 00*0
*100 *101 *110 *112 *201 *211 *212 *221 1*21 1*22 2*20 00*0 21*2
*020 21*0 21*1 222*
*020 *022 *112 *212 *222 0*02 1*21 2*00 2*02 02*0 02*1 11*2 12*1 21*1 22*1 211* 212* 222*
0*10 21*0 21*1 010* 110* 111*
*100 *102 *112 *212 *221 0*01 0*10 0*11 1*01 1*11 1*21 1*22 10*0 21*1 22*1 111* 211* 212*
*102 *112 *201 *221 21*0 21*1 021* 102*'''.splitlines()]
G = {'-':[0]*7, 'U':[1]*7, 'P':[1,1,1,0,0,0,0],
     'R':[1,1,0,0,1,0,0], 'X':[1,2,0,0,0,0,0],
     'Z':[1,0,1,0,1,0,0]}
SETS = ['012','12','01','1','02','2','0']

def target(symbols):
    S=set(symbols)
    return int('1' in S and '2' in S)*(1+int('0' not in S))

def check_gadget():
    assert len(PREFIX)==81 and len(SUFFIX)==7
    for w,g in zip(product('012',repeat=4),PREFIX):
        for t,S in enumerate(SETS):
            v=G[g][t]+sum(all(a=='*' or a==b for a,b in zip(L,w))
                          for L in SUFFIX[t])
            assert v==target(S+''.join(w)), (t,w,v)
    print('gadget: 567 exact incidence equalities PASS')

def cube_path(n):
    return [i^(i>>1) for i in range(1<<n)]

def binary_two_corner(n,special):
    """Partition words meeting both parts for odd n by full lines."""
    assert n%2==1
    p=cube_path(n);start=0;end=(1<<n)-1
    a=p.index(start);b=p.index(end)
    # The reflected Gray cycle minus the two opposite-parity vertices
    # consists of paths of even length (number of vertices).
    for seg in (p[a+1:b],p[b+1:]+p[:a]):
        assert len(seg)%2==0
        for x,y in zip(seg[::2],seg[1::2]):
            i=(x^y).bit_length()-1
            fixed=[('*' if j==i else special if x>>j&1 else None) for j in range(n)]
            for w in product(*[(c,) if c is not None else tuple(a for a in '012' if a!=special) for c in fixed]):
                yield ''.join(w)

def prefix_cover(n,g):
    if g=='-':return iter(())
    if g=='U':return ('*'+''.join(w) for w in product('012',repeat=n-1))
    if g=='P':return binary_two_corner(n,'1')
    if g=='R':return binary_two_corner(n,'2')
    if g=='Z':return binary_two_corner(n,'0')
    if g=='X':return odd_cover(n)
    raise ValueError(g)

def odd_cover(n):
    assert n%2==1
    if n==1:return
    if n==3:
        for i in range(3):
            for p in ['12','21']:
                yield p[:i]+'*'+p[i:]
        return
    for w,g in zip(product('012',repeat=4),PREFIX):
        for L in prefix_cover(n-4,g):yield L+''.join(w)
    for w in product('012',repeat=n-4):
        t=SETS.index(''.join(sorted(set(w))))
        for L in SUFFIX[t]:yield ''.join(w)+L

def check_odd(n):
    seen=Counter()
    for L in odd_cover(n):
        assert L.count('*')==1
        for c in '012':seen[L.replace('*',c)]+=1
    for w in map(''.join,product('012',repeat=n)):
        assert seen[w]==target(w),(n,w,seen[w])
    print('literal odd cover',n,'PASS')

def dual_check(n,a,b=1):
    """Uniform case: Q times the stratum dual weights are integers."""
    Q=a+2*b
    assert a>=2*b
    weights={}
    for w in map(''.join,product('012',repeat=n)):
        if '1' not in w or '2' not in w:continue
        z=w.count('0');N=a**z*b**(n-z)
        if n%2:
            y=N-(-2*b)**z*b**(n-z)
        elif z:
            # c=a/(2b); z>=1, so division exact.
            y=N+a*(-1)**z*(2*b)**(z-1)*b**(n-z)
        else:
            y=Q*b**(n-1) if w.count('1')%2 else 0
        assert y>=0
        weights[w]=y
    for i in range(n):
        for p in map(''.join,product('012',repeat=n-1)):
            cost=a**p.count('0')*b**(n-1-p.count('0'))
            assert sum(weights.get(p[:i]+c+p[i:],0) for c in '012')<=Q*cost
    V=Q**n-2*(a+b)**n+a**n
    delta=(2**n-2)*b**n if n%2 else a*2**(n-1)*b**(n-1)+2*b**n
    assert sum(weights.values())==V+delta

if __name__=='__main__':
    check_gadget()
    for n in [1,3,5,7,9]:check_odd(n)
    for n in range(2,8):
        for a,b in [(2,1),(3,1),(5,2)]:dual_check(n,a,b)
    print('18 uniform rational-dual checks PASS')

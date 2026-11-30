"""Exact finite certificate for perfect restricted 3-bases, M=|A|+1."""
from itertools import combinations, combinations_with_replacement, product
from math import comb, isqrt


def order(M):
    return M + comb(M, 3)


def uniform(a, p):
    target = order(len(a)) // p
    c = [0] * p
    for x in a:
        c[x] += 1
    for x, y, z in combinations(a, 3):
        i = (x+y+z) % p
        c[i] += 1
        if c[i] > target:
            return False
    return all(x == target for x in c)


def expand(ns):
    return [x for x, n in enumerate(ns) for _ in range(n)]


def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for tail in comps(n-i, k-1):
                yield (i,) + tail


def zeros(M, p, bound):
    return [k for k in range(1, bound+1)
            if (3*M*M-3*M*(1+pow(2,k,p))+2*pow(3,k,p)+6) % p == 0]


def moment_patterns(M, p, free):
    tested, good = 0, []
    for co in product(range(p), repeat=len(free)+1):
        base = [0] + [sum(c*pow(x,(-k)%(p-1),p)
                          for c,k in zip(co,[0]+free))%p
                      for x in range(1,p)]
        if sum(base) >= M:
            continue
        for e in range((M-sum(base)-1)//p+1):
            for inds in combinations_with_replacement(range(1,p),e):
                n = base[:]
                for i in inds:
                    n[i] += p
                n[0] = M-sum(n)
                tested += 1
                if uniform(expand(n), p):
                    good.append(n)
    return tested, good


def main():
    survivors, three = [], {}
    for M in range(9,41):
        N = order(M)
        L2 = 3*M-8
        if N%2 == 0 and M%2 and isqrt(L2)**2 != L2:
            continue
        if N%3 == 0:
            good = [c for c in comps(M,3) if c[0]>=1 and uniform(expand(c),3)]
            if not good:
                continue
            three[M] = good
        survivors.append(M)
    print('survivors:', survivors, 'order-three:', three)
    assert survivors == [10,11,12,13,14,16,17,19,20,21,22,24,26,28,29,30,33,36,37,38,40]
    assert three == {14:[(5,3,6),(5,6,3)],16:[(4,6,6)],36:[(10,13,13)]}
    for M in survivors:
        if M<25:
            continue
        N=order(M); q=N&-N; L2=3*M-8
        assert N%3 != 0 or M==36
        assert isqrt(L2)**2 != L2 or M==36
        assert 16*(M*M+(q-1)*(100 if M==36 else 0))+361*N < 16*N*M
    for M,p in [(10,13),(12,29),(21,193),(22,71)]:
        assert order(M)%p==0 and p>M+1 and zeros(M,p,M)==[]
    assert zeros(11,11,9)==[] and zeros(13,13,11)==[]
    assert zeros(17,41,17)==[6]
    assert zeros(14,7,5)==[4] and zeros(19,13,11)==[10]
    assert moment_patterns(14,7,[4])==(24,[[2]*7])
    assert moment_patterns(19,13,[10])==(14,[])
    # C21 quotient: each of the seven C7 bins contains two indexed elements.
    bins=[list(combinations_with_replacement(range(x,21,7),2)) for x in range(7)]
    bins[0]=[pair for pair in bins[0] if 0 in pair]
    tested=0
    for pairs in product(*bins):
        tested+=1
        assert not uniform(sum(pairs,()),21)
    assert tested==139968
    print('C21:',tested,'excluded')
    assert zeros(20,29,20)==[4]
    roots=[i for i in range(1,29) if pow(i,4,29)==1]
    rem=set(range(1,29)); orbits=[]
    while rem:
        x=min(rem); o={x*r%29 for r in roots}; orbits.append(sorted(o));rem-=o
    tested=0
    for e in range(5):
        for inds in combinations_with_replacement(range(len(orbits)),e):
            a=[0]*(20-4*e)+[x for i in inds for x in orbits[i]]
            tested+=1
            assert not uniform(a,29)
    assert tested==330
    # C9, with C3 bin sizes 4,6,6.
    tested=0;good=[]
    for n0,n1,n2 in product(comps(4,3),comps(6,3),comps(6,3)):
        if n0[0]==0:
            continue
        n=[(n0,n1,n2)[x%3][x//3] for x in range(9)]
        tested+=1
        if uniform(expand(n),9):good.append(n)
    n=[2,2,2,1,2,2,1,2,2]
    assert tested==7840 and good==[n]
    # Joint C9 and any nontrivial C2 quotient; correct CRT lifts.
    tested=0;good=[]
    for k in product(*(range(v+1) for v in n)):
        if sum(k)!=8 or k[0]==n[0]:continue
        a=[]
        for x,v in enumerate(n):
            a += [x+9*((0-x)%2)]*(v-k[x])+[x+9*((1-x)%2)]*k[x]
        tested+=1
        if uniform(a,18):good.append(k)
    assert tested==1017 and good==[(1,1,1,0,1,1,1,1,1),(1,1,1,1,1,1,0,1,1)]
    # C36: lift the two C18 patterns to C4; zero must be present.
    tested=0
    for k in good:
        bins=[]
        for x,v in enumerate(n):
            ev=[y for y in range(x,36,9) if y%2==0]
            od=[y for y in range(x,36,9) if y%2==1]
            b=[e+o for e in combinations_with_replacement(ev,v-k[x])
                   for o in combinations_with_replacement(od,k[x])]
            if x==0:b=[pair for pair in b if 0 in pair]
            bins.append(b)
        for pairs in product(*bins):
            tested+=1
            assert not uniform(sum(pairs,()),36)
    assert tested==65536
    print('C9/C18/C36: unique C9, two C18, no C36; tested',tested)
    # Explicit binary Golay syndrome construction; polynomial division over F2.
    g=sum(1<<j for j in [11,9,7,6,5,1,0])
    def rem(x):
        while x.bit_length()>11:x ^= g << (x.bit_length()-12)
        return x
    a=[rem(1<<j) for j in range(23)]
    from functools import reduce
    from operator import xor
    sums=[reduce(xor,c,0) for k in range(4) for c in combinations(a,k)]
    assert len(sums)==2048 and set(sums)==set(range(2048))
    print('Golay: all 2048 syndromes exactly once')

if __name__=='__main__':main()

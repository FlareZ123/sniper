"""Independent exact census of binary degree-seven MRD extensions.
Requires numpy; use python3 replay_corank2_agent56.py.
Unlike corank2_agent56.cpp, uses lexicographic subspace bases, literal
six-term determinants, and vectorized filtering of entire candidate lists.
"""
import itertools
import numpy as np

Q = 128
P = 131


def rem(a, b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a


def mul(a,b):
    v = 0
    for i in range(b.bit_length()):
        if b >> i & 1:
            v ^= a << i
    return rem(v, P)


def gcd(a,b):
    while b:
        a,b = b,rem(a,b)
    return a


def frob(a,j):
    for _ in range(j):
        a=mul(a,a)
    return a


assert frob(2,7)==2 and all(gcd(frob(2,i)^2,P)==1 for i in range(1,4))
M=np.array([[mul(i,j) for j in range(Q)] for i in range(Q)],dtype=np.uint8)
F=np.array([[frob(x,j) for x in range(Q)] for j in range(7)],dtype=np.uint8)


def bases():
    for a in range(1,Q):
        for b in range(a+1,Q):
            if a^b < b:
                continue
            for c in range(b+1,Q):
                if min(c^a,c^b,c^a^b) >= c:
                    yield a,b,c


U=np.array(list(bases()),dtype=np.uint8)
assert len(U)==11811
assert len({tuple(sorted([a,b,c,a^b,a^c,b^c,a^b^c])) for a,b,c in U})==11811


def det(s,j):
    cols=[U,F[s,U],F[j,U]]
    out=np.zeros(len(U),dtype=np.uint8)
    for p in itertools.permutations(range(3)):
        out ^= M[M[cols[p[0]][:,0],cols[p[1]][:,1]],cols[p[2]][:,2]]
    return out


def census(s):
    ex=[j for j in range(1,7) if j!=s]
    H=np.stack([det(s,j) for j in ex],axis=1)
    assert np.all(np.any(H!=0,axis=1))
    mono=[j for i,j in enumerate(ex) if np.all(H[:,i]!=0)]
    assert mono==sorted({(2*s)%7,(-s)%7,(4*s)%7})
    print(f's={s}, spaces={len(U)}, allowed monomials={mono}',flush=True)
    total=0
    for a,b in itertools.combinations(range(5),2):
        arr=np.arange(Q**(4-b),dtype=np.uint32)
        n=len(arr); total+=n
        for h in H:
            d=np.full(len(arr),h[a]^h[b],dtype=np.uint8)
            for j in range(b+1,5):
                d ^= M[h[j],(arr >> (7*(j-b-1)))&127]
            arr=arr[d!=0]
            if not len(arr):break
        assert not len(arr),(s,ex[a],ex[b],arr)
        print(f'  normalized first {ex[a]},{ex[b]}: {n} reps, none survive',flush=True)
    assert total==2130308
    print(f'PASS {total} nonmonomial reps',flush=True)


if __name__=='__main__':
    for s in (1,2,3):census(s)

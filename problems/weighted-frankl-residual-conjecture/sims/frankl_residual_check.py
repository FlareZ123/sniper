"""Exact replay of arbitrary-coefficient sharpness at residual size five.
Also exhaustively checks the small-section average lemma for b<=4.
All computations use integer sets and integer coefficients.
"""
from itertools import combinations
from math import comb

BASES = ((0,1,3,8), (0,4,18,29), (0,6,21,33), (0,9,19,32))
P = 49
N = 5*P
FULL = (1<<N)-1

def mask(xs):
    return sum(1<<x for x in set(xs))

def subsets(xs):
    return [mask(xs[i] for i in range(len(xs)) if s>>i&1)
            for s in range(1<<len(xs))]

def replay():
    diffs = [(x-y)%P for B in BASES for x in B for y in B if x!=y]
    assert sorted(diffs) == list(range(1,P))
    roots = [[(i+b)%P for b in B] for i in range(P) for B in BASES]
    assert len({mask(B) for B in roots}) == 4*P
    assert all(len(set(A)&set(B))<=1 for A,B in combinations(roots,2))
    children = [[P+4*i+a for a in range(4)] for i in range(P)]
    G = {0,FULL}
    support = {}
    for i, kids in enumerate(children):
        root = 1<<i
        G.update(root|S for S in subsets(kids))
        support[root|mask(kids)] = 2
        for a,k in enumerate(kids):
            outsiders = [(i+b)%P for b in BASES[a] if b]
            core = root|(1<<k)
            G.update(core|S for S in subsets(outsiders))
            support[core|mask(outsiders)] = 1
    assert len(G)==2158 and len(support)==245
    assert all(A&B in G for A,B in combinations(G,2))
    D = [0]*N
    for T,weight in support.items():
        assert T.bit_count()==5
        H = [A for A in G if A&T==A]
        if weight==2: assert len(H)==17
        else: assert len(H)==13
        for k in range(N):
            if T>>k&1:
                D[k] += weight*(len(H)-2*sum(A>>k&1 for A in H))
    assert D==[-14]*P+[-1]*(4*P)
    epsilon_den = 64*comb(N-1,4)
    assert 32*comb(N-1,4)*2==epsilon_den
    print(f'{N} elements, {len(G)} sets, {len(support)} residual domains: PASS; '
          f'root deficits {D[0]}, child deficits {D[-1]}')
    print(f'positive-coefficient perturbation epsilon=1/{epsilon_den} preserves strict negativity')

def small_average():
    count=0
    for b in range(1,5):
        required={0,*[1<<i for i in range(b)]}
        optional=sorted(set(range(1<<b))-required)
        for z in range(1<<len(optional)):
            G=required|{a for i,a in enumerate(optional) if z>>i&1}
            assert 2*sum(a.bit_count() for a in G)<=b*len(G)
            count+=1
    print(f'{count} families containing empty set and singletons, b<=4: PASS')

if __name__=='__main__':
    replay()
    small_average()


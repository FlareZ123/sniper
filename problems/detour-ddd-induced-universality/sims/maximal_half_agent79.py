#!/usr/bin/env python3
"""Exact small certificates for maximality of Agent18's Hamiltonian DDD host.
Standard library; no numerical approximations or external solvers.
"""
from functools import lru_cache
from itertools import combinations

Q, A, B, L, R = 9, 10, 11, 12, 13
BONUS = 100
NEG = -10**9
FA = (0,1,2,4,5,5,4,3,2,2)
FB = (5,6,7,5,4,3,2,1,0,5)
GOOD_L = (1,0,0,1,1,2,2,1,0,0)
GOOD_R = (0,1,1,0,0,1,2,2,1,0)


def require(p, label):
    if not p:
        raise AssertionError(label)


def edge(adj,a,b,bonus=0):
    adj[a][b] = adj[b][a] = max(adj[a].get(b,NEG),bonus)


def special(n):
    adj = [{} for _ in range(n)]
    for i in range(8):
        edge(adj,i,i+1)
    edge(adj,A,0)
    edge(adj,B,8)
    edge(adj,Q,2)
    edge(adj,Q,3)
    for i in range(A,n):
        edge(adj,Q,i)
    return adj


def deficits(adj, target, starts, forbidden=0):
    """Ordinary vertex-count objective + bonus per compulsory edge."""
    @lru_cache(None)
    def suffix(mask,v):
        if v == target:
            return 0
        return max([b+1+suffix(mask|1<<w,w) for w,b in adj[v].items()
                    if not (mask|forbidden)>>w&1]+[NEG])
    total = len(adj)-forbidden.bit_count() + sum(
        b for a,ds in enumerate(adj) for w,b in ds.items() if a<w)
    return tuple(total-1-suffix(1<<w,w) for w in starts)


def main():
    # First independently regenerate the two selected columns used in closure.
    a = special(12)
    require(deficits(a,B,range(10),1<<A)==FA, 'FA')
    require(deficits(a,A,range(10),1<<B)==FB, 'FB')

    # Cut interior ordinary gap; both remaining ordinary chains compulsory.
    # Four other center-edge choices encompass every H.
    optional = ((A,B),(A,L),(B,R),(L,R))
    for mask in range(16):
        a = special(14)
        edge(a,B,L,BONUS)
        edge(a,A,R,BONUS)
        for j,(u,v) in enumerate(optional):
            if mask>>j&1:
                edge(a,u,v)
        dl = deficits(a,L,range(10))
        dr = deficits(a,R,range(10))
        require(max(dl+dr)<BONUS, ('compulsory edges',mask,dl,dr))
        good_l = tuple(min(x,y+1) for x,y in zip(dl,dr))
        good_r = tuple(min(x+1,y) for x,y in zip(dl,dr))
        require(good_l==GOOD_L and good_r==GOOD_R,
                ('special/ordinary',mask,good_l,good_r))
    require(set(GOOD_L)<={0,1,2},'any special seed forces good-L witness')
    forced = {i for i in range(10) if GOOD_L[i] in (FA[i],FB[i])
              or GOOD_R[i] in (FA[i],FB[i])}
    require(forced=={0,1,6,7,8}, ('initial forced special vertices',forced))

    # Both endpoints special; all ordinary gaps form one compulsory chain.
    a = special(12)
    edge(a,A,B,BONUS)
    d = [[None]*10 for _ in range(10)]
    for j in range(10):
        ii = [i for i in range(10) if i!=j]
        for i,k in zip(ii,deficits(a,j,ii)):
            d[i][j]=k
            require(0<=k<7,('ordinary-chain gap',i,j,k))
    require(all(d[i][j]==d[j][i] for i,j in combinations(range(10),2)), 'symmetry')
    # Explicit closure order; every equality uses distinct targets.
    witnesses = [(2,1,8),(3,1,2),(4,0,3),(5,0,3),(9,0,1)]
    for w,x,y in witnesses:
        require(w not in forced and x in forced and y in forced and x!=y,
                ('closure order',w,x,y,forced))
        require(d[w][x]==d[w][y],('tie',w,x,y,d[w][x],d[w][y]))
        forced.add(w)
    require(forced==set(range(10)),('final closure',forced))
    print('PASS: 20 selected local entries; 16 optional-chord masks, 320 pair entries;')
    print('      90 directed special-special deficits, all <7; 5 explicit closure ties.')
    print('GOOD_L',GOOD_L)
    print('GOOD_R',GOOD_R)
    print('special-pair matrix (diagonal omitted):')
    for row in d:
        print(' '.join('-' if x is None else str(x) for x in row))

if __name__ == '__main__':
    main()

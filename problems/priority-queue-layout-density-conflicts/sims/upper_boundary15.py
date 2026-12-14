"""Exact certificate and uniform-palette interval-factor sweep. Python 3."""
from itertools import product
from collections import defaultdict
from random import Random

COLORS = (0, 1, 2)

def check_gadget():
    h = (5,6,1,7,2,0,8,4,3,9)
    r = (9,1,4,3,8,7,6,9,9,9)
    L = ((0,1),COLORS,(0,2),COLORS,(0,1),(0,2),COLORS,(0,2),(0,1),COLORS)
    P = (1,3,6,9)
    B = tuple(i for i in range(10) if i not in P)
    E = tuple((i,j) for i in range(10) for j in range(i+1,r[i]+1) if h[i]<h[j])
    assert E == ((0,1),(0,3),(0,6),(0,9),(2,3),(2,4),(4,6),(4,7),(4,8),(5,6),(5,7),(7,9),(8,9))
    assert all(h[b]<h[p] for b in B for p in P)
    assert not any(i in P and j in P for i,j in E)
    M = [w for w in product(*L) if all(w[i]!=w[j] for i,j in E)]
    assert len(M)==12
    prefix = {tuple(w[p] for p in P[:3]) for w in M}
    assert prefix & set(product((0,2),repeat=3)) == set(product((0,2),repeat=3))-{(0,2,2)}
    for p in P:
        for c in COLORS:
            assert any(w[p]==c and all(w[i]!=w[j] for i,j in E if i in B and (j in B or j==p)) for w in product(*L))
    prior = {tuple(w[i] for i in B) for w in product(*L) if tuple(w[i] for i in P[:3])==(0,2,2) and all(w[i]!=w[j] for i,j in E if j!=9)}
    assert prior == {(1,0,1,0,2,0)}
    print('gadget: 12 full models, stable 12 unary literals, exact 7/8 ternary relation')

# An interval factor (l,r,s,t,side,w) has palette (s,t), sides in
# {0,1,2}: 2 means both sides adjacent, forcing the missing color.
# orientation 0 assigns side 0 -> s, side 1 -> t; orientation 1 swaps.
# w gives nonnegative weights of the orientations.
def mask(f,i,c):
    l,r,s,t,side,w=f
    if not l<=i<=r or c not in (s,t): return 3
    d=side[i-l]
    if d==2: return 0
    return 1 << (d ^ (c==s))

def weight(f,M):
    return sum(w for j,w in enumerate(f[5]) if M>>j&1)

def brute(lists, W, factors):
    total=0
    for p in product(*lists):
        q=1
        for i,c in enumerate(p): q*=W[i][c]
        for f in factors:
            M=3
            for i in range(f[0],f[1]+1): M &= mask(f,i,p[i])
            q*=weight(f,M)
        total+=q
    return total

def sweep(lists,W,factors):
    m=len(lists)
    touches=[[] for _ in range(m)]
    ending=[[] for _ in range(m)]
    for f in factors:
        for i in range(f[0],f[1]+1): touches[i].append(f)
        ending[f[1]].append(f)
    def history(f,st):
        M=3
        for i,c in st:
            if i>=0: M &= mask(f,i,c)
        return M
    D={((-1,-1),(-1,-1)):1}
    for i,L in enumerate(lists):
        N=defaultdict(int)
        for st,val in D.items():
            for c in L:
                if any(not (history(f,st)&mask(f,i,c)) for f in touches[i]): continue
                new=((i,c),st[1] if c==st[0][1] else st[0])
                q=val*W[i][c]
                for f in ending[i]: q*=weight(f,history(f,new))
                N[new]+=q
        D=N
    return sum(D.values())

def random_test():
    rng=Random(1515)
    trials=2500
    for trial in range(trials):
        m=rng.randrange(1,8)
        L=[tuple(c for c in COLORS if rng.randrange(4)) or (rng.randrange(3),) for _ in range(m)]
        W=[tuple(rng.randrange(4) for _ in COLORS) for _ in range(m)]
        F=[]
        for j in range(rng.randrange(9)):
            l=rng.randrange(m);r=rng.randrange(l,m)
            s,t=sorted(rng.sample(COLORS,2)); side=tuple(rng.randrange(3) for _ in range(r-l+1)); w=tuple(rng.randrange(4) for _ in range(2))
            F.append((l,r,s,t,side,w))
        a,b=brute(L,W,F),sweep(L,W,F)
        assert a==b,(L,W,F,a,b)
    print(f'{trials} exact weighted interval-factor comparisons passed')

if __name__=='__main__':
    check_gadget()
    random_test()

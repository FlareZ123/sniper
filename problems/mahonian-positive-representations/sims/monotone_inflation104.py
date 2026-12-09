"""Exact diagnostics for the monotone-inflation and canonical marker lemmas.

Proof is analytic; this checks literal counts and reconstruction, not an
extrapolation from finite experiments. Python 3 standard library only.
"""
from bisect import bisect_left
from itertools import permutations
from random import Random

RNG = Random(10420261207)

def std(xs):
    rank = {v: i+1 for i, v in enumerate(sorted(xs))}
    return tuple(rank[v] for v in xs)

def deletion_distance(w):
    tails = []
    for x in w:
        i = bisect_left(tails, x)
        if i == len(tails):
            tails.append(x)
        else:
            tails[i] = x
    return len(w) - len(tails)

def extract(w, r, K):
    n = len(w)
    adj = [set() for _ in w]
    for i in range(n):
        for j in range(i+1, n):
            if w[i] > w[j]:
                adj[i].add(j)
                adj[j].add(i)
    H = {i for i in range(n) if len(adj[i]) > r}
    R = {i for i in range(n) if i not in H and adj[i] - H}
    M = sorted(H | R | set(range(K)) | set(range(n-K,n)))
    vals = sorted(w[i] for i in M)
    cells = []
    for i in range(n):
        if i in M:
            continue
        key = (bisect_left(M,i), bisect_left(vals,w[i]))
        assert not (adj[i] - H)
        if cells and cells[-1][:2] == key:
            a,b,l = cells[-1]
            cells[-1] = (a,b,l+1)
        else:
            cells.append((*key,1))
    assert len(H) <= r and len(M) <= r+2*r*r+2*K
    assert len(cells) <= 2*len(M)+1
    return std([w[i] for i in M]), tuple(cells)

def inflate(skeleton, cells):
    p = len(skeleton)
    # Each marked token is (0, positional index); each bulk token is
    # (1, cell index, local offset). The two orders share the same tokens.
    blocks = [tuple((1,j,h) for h in range(l))
              for j,(_,_,l) in enumerate(cells)]
    bypos = [[] for _ in range(p+1)]
    byrank = [[] for _ in range(p+1)]
    for j,(a,b,_) in enumerate(cells):
        bypos[a].extend(blocks[j]); byrank[b].extend(blocks[j])
    pos = []; rank = []
    for i in range(p+1):
        pos.extend(bypos[i]); rank.extend(byrank[i])
        if i < p:
            pos.append((0,i)); rank.append((0,skeleton.index(i+1)))
    d = {v:i+1 for i,v in enumerate(rank)}
    return tuple(d[v] for v in pos)

def change(cells, updates):
    return tuple((a,b,updates.get(i,l)) for i,(a,b,l) in enumerate(cells))

def pattern(K):
    while True:
        d = RNG.randint(1,K)
        cuts = [i for i in range(1,d) if RNG.randrange(2)]
        ends = [0]+cuts+[d]
        lengths = tuple(b-a for a,b in zip(ends,ends[1:]))
        left,right = RNG.randrange(2),RNG.randrange(2)
        free = len(lengths)-min(len(lengths),left+right)
        if free <= 2:
            p = list(range(1,d+1)); RNG.shuffle(p)
            return tuple(p), lengths, left, right

def count(w, spec):
    p, blocks, left,right = spec
    n = len(w)
    if n < len(p): return 0
    if len(blocks)==1 and left and right:
        return int(n==len(p) and std(w)==p)
    suffix = [sum(blocks[i:]) for i in range(len(blocks)+1)]
    def visit(i,start,values):
        if i==len(blocks): return int(std(values)==p)
        size=blocks[i]
        if i==0 and left: starts=(0,)
        elif i==len(blocks)-1 and right: starts=(n-size,)
        else: starts=range(start,n-suffix[i]+1)
        return sum(visit(i+1,j+size,values+w[j:j+size])
                   for j in starts if start<=j<=n-suffix[i])
    return visit(0,0,())

def category(skeleton, cell, K):
    # rank gaps among the entire skeleton, but only endpoint rank cuts matter.
    b=cell[1]
    return sum(x<=b for x in skeleton[:K]+skeleton[-K:])

def check():
    rt=stable=literal=same=0
    for n in range(2,9):
        for w in permutations(range(1,n+1)):
            r=deletion_distance(w); K=1
            sk,cells=extract(w,r,K)
            assert inflate(sk,cells)==w
            rt+=1
    for _ in range(500):
        n=RNG.randint(9,24); K=RNG.randint(1,3)
        w=list(range(1,n+1))
        for __ in range(RNG.randint(0,4)):
            w.insert(RNG.randrange(n),w.pop(RNG.randrange(n)))
        w=tuple(w); r=deletion_distance(w)
        sk,cells=extract(w,r,K)
        assert inflate(sk,cells)==w
        if not cells: continue
        T=max(2*K,r+1)
        # Expand, so an already high vertex cannot become low.
        large={i:max(l,T)+RNG.randint(0,2) for i,(_,_,l) in enumerate(cells)}
        base=change(cells,large)
        w0=inflate(sk,base)
        assert extract(w0,r,K)==(sk,base)
        new={i:T+RNG.randint(0,3) for i in large}
        alt=change(base,new)
        w1=inflate(sk,alt)
        assert extract(w1,r,K)==(sk,alt)
        assert deletion_distance(w1)<=r
        stable+=1
        if len(cells)<2 or len(w0)>65: continue
        i,j=RNG.sample(range(len(cells)),2)
        li,lj=base[i][2],base[j][2]
        def word(x,y): return inflate(sk,change(base,{i:li+x,j:lj+y}))
        words={(x,y):word(x,y) for x,y in [(0,0),(1,0),(2,0),(3,0),(0,1),(0,2),(1,1),(2,1)]}
        for __ in range(8):
            spec=pattern(K)
            f={k:count(v,spec) for k,v in words.items()}
            aa=f[2,0]-2*f[1,0]+f[0,0]
            bb=f[0,2]-2*f[0,1]+f[0,0]
            ab=f[1,1]-f[1,0]-f[0,1]+f[0,0]
            assert f[3,0]-2*f[2,0]+f[1,0]==aa
            assert f[2,1]-f[2,0]-f[1,1]+f[1,0]==ab
            literal+=1
            if category(sk,base[i],K)==category(sk,base[j],K):
                assert aa==ab==bb, (sk,base,i,j,spec,f)
                same+=1
    print('PASS',rt,'canonical round trips;',stable,'stable marker inflations;',literal,'literal quadratic checks;',same,'equal-category checks')

if __name__=='__main__': check()

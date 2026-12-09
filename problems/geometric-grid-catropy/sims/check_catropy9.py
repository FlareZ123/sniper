"""Finite diagnostics for the grid catropy theorem (stdlib only)."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import log2, comb, sqrt
from random import Random


def trace(word, dep):
    heights = [0] * len(dep)
    layers = []
    for a in word:
        h = 1 + max((heights[b] for b in range(len(dep)) if dep[a][b]), default=0)
        heights[a] = h
        if len(layers) < h:
            layers.extend([0] * (h-len(layers)))
        layers[h-1] |= 1 << a
    return tuple(layers)


def predecessors(word, dep):
    pred = []
    for j, a in enumerate(word):
        p = 0
        for i in range(j):
            if dep[a][word[i]]:
                p |= pred[i] | (1 << i)
        pred.append(p)
    return pred


def universal(word, dep):
    pred = predecessors(word, dep)
    return [i for i in range(len(word))
            if pred[i] == (1 << i)-1 and all(p >> i & 1 for p in pred[i+1:])]


def multiplicity(word, dep):
    pred = predecessors(word, dep)
    target = (1 << len(word))-1
    @lru_cache(None)
    def go(mask):
        if mask == target:
            return 1
        return sum(go(mask | 1 << i) for i in range(len(word))
                   if not (mask >> i & 1) and not (pred[i] & ~mask))
    return go(0)


def spanning_walk(dep, b):
    seen = {b}
    walk = [b]
    def dfs(x):
        for y in range(len(dep)):
            if dep[x][y] and y not in seen:
                seen.add(y)
                walk.append(y)
                dfs(y)
                walk.append(x)
    dfs(b)
    return tuple(walk) if len(seen) == len(dep) else None


def guard_tests():
    rng = Random(93429)
    graphs = cases = 0
    for k in range(3, 6):
        pairs = [(i,j) for i in range(k) for j in range(i)]
        for bits in range(1 << len(pairs)):
            dep = [[i == j for j in range(k)] for i in range(k)]
            for t, (i,j) in enumerate(pairs):
                dep[i][j] = dep[j][i] = bool(bits >> t & 1)
            path = next(((a,b,c) for a,b,c in product(range(k),repeat=3)
                         if a != c and dep[a][b] and dep[b][c] and not dep[a][c]), None)
            if path is None:
                continue
            a,b,c = path
            u = spanning_walk(dep,b)
            if u is None:
                continue
            graphs += 1
            x, y = (b,a,c,b,b), (b,a,b,c,b)
            assert Counter(x) == Counter(y) and trace(x,dep) != trace(y,dep)
            assert multiplicity(x,dep) == 2 and multiplicity(y,dep) == 1
            for _ in range(2):
                pre = tuple(rng.randrange(k) for _ in range(rng.randrange(6)))
                suf = tuple(rng.randrange(k) for _ in range(rng.randrange(6)))
                wx, wy = pre+u+u+x+u+u+suf, pre+u+u+y+u+u+suf
                l, r = len(pre)+len(u)-1, len(pre)+3*len(u)+len(x)
                for w in (wx,wy):
                    uni = universal(w,dep)
                    assert l in uni and r in uni
                assert multiplicity(wx,dep) == 2*multiplicity(wy,dep)
                assert Counter(wx) == Counter(wy)
                cases += 1
    return graphs,cases


def geometry(labels, M, ts):
    """Integer local ranks on standard signed segments; fold to half-cells."""
    # labels are (row,col); ts in (0,2D), actual x normalized by 2D.
    D = 10**6
    pts = []
    for k, ((r,c),t) in enumerate(zip(labels,ts)):
        v = t if M[r][c] > 0 else 2*D-t
        ch, rh = int(t>D), int(v>D)
        u = min(t,2*D-t)
        pts.append((c*2*D+t, r*2*D+v, (2*r+rh,2*c+ch),u,k))
    xs = sorted(pts,key=lambda z:z[0]); ys = sorted(pts,key=lambda z:z[1])
    yrank = {p[4]:i for i,p in enumerate(ys)}
    perm = tuple(yrank[p[4]] for p in xs)
    cols = Counter(p[2][1] for p in pts); rows=Counter(p[2][0] for p in pts)
    gridded = (perm,tuple(sorted(rows.items())),tuple(sorted(cols.items())))
    letters = sorted({p[2] for p in pts})
    idx = {a:i for i,a in enumerate(letters)}
    dep = [[r==s or c==d for s,d in letters] for r,c in letters]
    word = tuple(idx[p[2]] for p in sorted(pts,key=lambda z:z[3]))
    return gridded,trace(word,dep),tuple(letters)


def decode(w,letters):
    # Each letter occurrence is numbered by its index within that cell.
    rows=defaultdict(list); cols=defaultdict(list)
    counts=Counter()
    for a in w:
        r,c=letters[a]; key=(a,counts[a]); counts[a]+=1
        rows[r].append(key); cols[c].append(key)
    xorder=[]; yorder=[]
    for c in sorted(cols):
        xorder.extend(cols[c] if c%2==0 else reversed(cols[c]))
    for r in sorted(rows):
        yorder.extend(rows[r] if r%2==0 else reversed(rows[r]))
    yind={a:i for i,a in enumerate(yorder)}
    return (tuple(yind[a] for a in xorder),
            tuple((r,len(rows[r])) for r in sorted(rows)),
            tuple((c,len(cols[c])) for c in sorted(cols)))


def grid_tests():
    rng=Random(93430)
    cases=0
    for _ in range(3000):
        R,C=rng.randrange(1,5),rng.randrange(1,5)
        M=[[rng.choice((-1,0,1)) for c in range(C)] for r in range(R)]
        cells=[(r,c) for r in range(R) for c in range(C) if M[r][c]]
        if not cells: continue
        n=rng.randrange(1,50)
        u=rng.sample(range(1,10**6),n)
        ts=[t if rng.randrange(2) else 2*10**6-t for t in u]
        labels=[rng.choice(cells) for _ in range(n)]
        gr,key,letters=geometry(labels,M,ts)
        canonical=tuple(a for layer in key for a in range(len(letters)) if layer>>a&1)
        assert decode(canonical,letters)==gr
        cases+=1
    return cases


def marker_tests():
    rng=Random(93431)
    cases=0
    for k in range(3,6):
        dep=[[i==j or abs(i-j)==1 for j in range(k)] for i in range(k)]
        u=spanning_walk(dep,0)
        for _ in range(100):
            chunks=[tuple(rng.randrange(k) for _ in range(rng.randrange(12)))
                    for j in range(3)]
            w=chunks[0]+u+u+chunks[1]+u+u+chunks[2]
            l=len(chunks[0])+len(u)-1
            r=len(chunks[0])+3*len(u)+len(chunks[1])-1
            assert l in universal(w,dep) and r in universal(w,dep)
            assert multiplicity(w,dep)==multiplicity(w[:l],dep)*multiplicity(w[l+1:r],dep)*multiplicity(w[r+1:],dep)
            cases+=1
    return cases


def path_counts():
    dep=[[1,1,0],[1,1,1],[0,1,1]]
    for n in range(11):
        cnt=Counter(trace(w,dep) for w in product(range(3),repeat=n))
        expected=sum(comb(i+k,k)*comb(n-k-i+k,k)
                     for k in range(n+1) for i in range(n-k+1))
        assert len(cnt)==expected
        assert sum(cnt.values())==3**n
        for tr,m in cnt.items():
            w=[a for level in tr for a in range(3) if level>>a&1]
            blocks=[]; i=j=0
            for a in w:
                if a==0:i+=1
                elif a==2:j+=1
                else:blocks.append((i,j));i=j=0
            blocks.append((i,j))
            prod=1
            for i,j in blocks:prod*=comb(i+j,i)
            assert prod==m
    return 11


def path_entropy(p_b,cut=300):
    # p_a=p_c=(1-p_b)/2. O(cut^2); tail bound from geometric block lengths.
    p=(1-p_b)/2
    H=-2*p*log2(p)-p_b*log2(p_b)
    E=0.0
    for l in range(cut+1):
        for i in range(l+1):
            c=comb(l,i)
            E+=p_b*c*p**l*log2(c) if c else 0
    v=H-p_b*E
    # Missing E <= E[L 1_{L>cut}] for geometric L, base 2.
    tail=(1-p_b)**(cut+1)*(cut+1+(1-p_b)/p_b)
    return v-p_b*tail,v


def main():
    print('guard graphs, exact surrounding cases:',guard_tests())
    print('signed-folding random cases:',grid_tests())
    print('marker factorization exact cases:',marker_tests())
    print('path exact length count/multiplicity levels:',path_counts())
    pb=1/sqrt(5)
    print('path p_b=1/sqrt(5) entropy bracket (floating diagnostic):',path_entropy(pb,100))
    print('path log growth:',log2((3+sqrt(5))/2))
    print('PASS')

if __name__=='__main__':main()

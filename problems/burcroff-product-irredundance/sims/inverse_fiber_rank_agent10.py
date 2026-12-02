"""Exact finite-field regression for the rank-preserving inverse fiber lemma.
The proof works over every field containing the distinct labels; tests are diagnostic.
"""
from itertools import product
from collections import defaultdict
from random import Random

P = 101

def rank(rows):
    pivots = {}
    for row in rows:
        row = list(row)
        for j in range(len(row)):
            if not row[j]:
                continue
            if j in pivots:
                c = row[j]
                row = [(x-c*y) % P for x,y in zip(row,pivots[j])]
            else:
                c = pow(row[j], -1, P)
                pivots[j] = [(x*c) % P for x in row]
                break
    return len(pivots)

def supp(word):
    return sum(1 << i for i,v in enumerate(word) if v)

def vec(word):
    out = [1]
    for x in word:
        out += [(x*y)%P for y in out]
    return out

def downsets(d):
    if d == 0:
        return [0,1]
    small=downsets(d-1)
    n=1 << (d-1)
    return [a | (b<<n) for a in small for b in small if b & ~a == 0]

def components(J):
    J=set(J)
    c={}
    while J:
        a=min(J); J.remove(a); todo=[a]; c[a]=a
        while todo:
            u=todo.pop()
            for v in tuple(J):
                if (u&v) in (u,v):
                    J.remove(v); todo.append(v); c[v]=a
    return c

def inverse_trials(d=2):
    grids=list(product(range(3),repeat=d)); vectors={w:vec(w) for w in grids}
    checks=good=bad=disconnected=0
    for a in downsets(d):
      for c in downsets(d):
        if c & ~a: continue
        J=[m for m in range(1<<d) if (a>>m)&1 and not (c>>m)&1]
        cc=components(J)
        if len(set(cc.values()))>1: disconnected+=1
        full=[]; single=[]
        for w in grids:
            s=supp(w); v=vectors[w]
            if (c>>s)&1:
                full += [v+[0]*len(v), [0]*len(v)+v]
            elif (a>>s)&1:
                single.append((cc[s],v))
        # Exhaustive binary choices among three tied labels 0,1; three-label random below.
        for anchors in product(range(2),repeat=len(single)):
            by={}; constant=True
            rows=full[:]
            for (key,v),z in zip(single,anchors):
                if key in by and by[key]!=z: constant=False
                by[key]=z
                rows.append(v+[(z*x)%P for x in v])
            same=rank(rows)==a.bit_count()+c.bit_count()
            assert same==constant,(a,c,anchors,same,constant)
            checks+=1; good+=same; bad+=not same
    return checks,good,bad,disconnected

def random_trials(d=4,n=3000):
    rng=Random(1706); ds=downsets(d); grids=list(product(range(3),repeat=d)); vectors={w:vec(w) for w in grids}
    positive=negative=0
    for _ in range(n):
        a=rng.choice(ds); c=rng.choice(ds)&a
        J=[m for m in range(1<<d) if (a>>m)&1 and not (c>>m)&1]
        cc=components(J); anchors={z:rng.randrange(3) for z in set(cc.values())}
        rows=[]; by={}; constant=True
        mode=rng.randrange(2)
        for w in grids:
            s=supp(w); v=vectors[w]
            if (c>>s)&1: rows += [v+[0]*len(v), [0]*len(v)+v]
            elif (a>>s)&1:
                z=anchors[cc[s]] if mode else rng.randrange(3)
                if cc[s] in by and by[cc[s]]!=z:constant=False
                by[cc[s]]=z
                rows.append(v+[(z*x)%P for x in v])
        same=rank(rows)==a.bit_count()+c.bit_count()
        assert same==constant,(d,a,c,same,constant)
        positive+=same; negative+=not same
    return positive,negative

def prefix_bands(d=10):
    checks=0
    for n in range(1,d+1):
        for k in range(1<<n | 1):
            for i in range(n):
                J=[m for m in range(1<<n) if not m&(1<<i) and m<k<=m+(1<<i)]
                # Either empty or a single interval within one zero-bit block;
                # lower bits form a downset or upset, so connected.
                assert len(set(components(J).values()))<=1,(n,k,i)
                checks+=1
    return checks

if __name__=='__main__':
    print('exhaustive 3x3 base inverse fibers (checks, equality, strict, disconnected band pairs):',inverse_trials())
    print('seeded 3^4 base inverse fibers (equality, strict):',random_trials())
    print('binary-prefix singleton bands:',prefix_bands())

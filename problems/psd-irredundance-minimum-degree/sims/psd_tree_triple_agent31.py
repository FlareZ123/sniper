"""Independent diagnostic for the closed maximal-triple terminal-tree theorem."""
from itertools import product
from random import Random

A, B, C, U, V, X, Y = range(7)
BASE = [(X,U),(X,A),(X,C),(Y,V),(Y,A),(Y,B),(U,V),(U,B),(V,C)]

def graph(n, edges):
    g = [0]*n
    for a,b in edges:
        g[a] |= 1<<b
        g[b] |= 1<<a
    return g

def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit

def components(g, mask):
    while mask:
        q = mask & -mask
        comp = 0
        while q:
            bit = q & -q
            q ^= bit
            if comp & bit:
                continue
            comp |= bit
            q |= g[bit.bit_length()-1] & mask & ~comp
        yield comp
        mask ^= comp

def closure(g, blue):
    full = (1<<len(g))-1
    while True:
        new = 0
        for c in components(g, full^blue):
            for i in vertices(blue):
                z = g[i] & c
                if z and not (z & (z-1)):
                    new |= z
        if not new:
            return blue
        blue |= new

def maximal(g):
    if closure(g, 7) != 7:
        return False
    if any(closure(g, 7^(1<<s)) & (1<<s) for s in range(3)):
        return False
    return all(any(closure(g, (7^(1<<s))|(1<<x)) & (1<<s)
                   for s in range(3)) for x in range(3,len(g)))

def eliminate(g, order):
    g = g[:]
    r = (1<<len(g))-1
    width = 0
    for i in order:
        z = g[i] & r
        width = max(width, z.bit_count())
        for j in vertices(z):
            g[j] |= z^(1<<j)
        r ^= 1<<i
    return max(width,r.bit_count()-1)

def tw3(g, r=None):
    if r is None:
        r = (1<<len(g))-1
    if r.bit_count() <= 4:
        return True
    candidates = [i for i in vertices(r) if (g[i]&r).bit_count()<=3]
    low = [i for i in candidates if (g[i]&r).bit_count()<=2]
    for i in low[:1] or candidates:
        z = g[i]&r
        h = g[:]
        for j in vertices(z):
            h[j] |= z^(1<<j)
        if tw3(h,r^(1<<i)):
            return True
    return False

def run():
    count=0
    for l,r in product((A,C),(A,B)):
        opt = [(B,C),(U,C if l==A else A),(V,B if r==A else A)]
        orders = ['bcxauvy' if (l,r)==(C,B) else 'abcuvxy',
                  'acubvxy','abvcuxy']
        for j,order in enumerate(orders):
            g = graph(7,BASE+[e for k,e in enumerate(opt) if k!=j])
            assert eliminate(g,['abcuvxy'.index(x) for x in order])<=3
            count+=1
        assert not maximal(graph(7,BASE+opt))
    rng=Random(311689)
    good=bi=0
    for _ in range(25000):
        n=rng.randrange(5,15)
        edges=[(i,rng.randrange(3,i)) for i in range(4,n)]
        for s in range(3):
            k=rng.randrange(2,min(n-3,5)+1)
            edges += [(s,i) for i in rng.sample(range(3,n),k)]
        edges += [(i,j) for i in range(3) for j in range(i+1,3) if rng.getrandbits(1)]
        g=graph(n,edges)
        full=((1<<n)-1)^7
        bif=0
        for i,j in edges:
            if i<3 or j<3:continue
            h=g[:];h[i]^=1<<j;h[j]^=1<<i
            cs=list(components(h,full))
            assert len(cs)==2
            if all(g[s]&q for q in cs for s in range(3)):
                bif+=1
        if bif!=1:continue
        bi+=1
        if maximal(g):
            good+=1
            assert tw3(g), (n,edges)
    print(f'{count} explicit core elimination orders; 4 full cores nonmaximal; {bi} unique-bi-full random trees, {good} maximal; PASS')
if __name__=='__main__':run()

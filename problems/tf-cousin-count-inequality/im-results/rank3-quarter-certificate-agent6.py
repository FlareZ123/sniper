"""Exact finite certificate for F=32,d=3,quarter occupancy. Python 3.10+ only."""
from collections import Counter
from functools import lru_cache


def insert(B, v):
    for a in B:
        if v >> (a.bit_length()-1) & 1:
            v ^= a
    if not v:
        return B
    p = v.bit_length()-1
    return tuple(sorted([a ^ v if a >> p & 1 else a for a in B]+[v], reverse=True))


def basis(vs):
    B = ()
    for v in vs:
        B = insert(B, v)
    return B


def rank(vs):
    return len(basis(vs))


def red(v, B):
    for a in B:
        if v >> (a.bit_length()-1) & 1:
            v ^= a
    return v


def lowbasis(vs):
    # Least-significant-pivot RREF for quotient coordinates.
    B = []
    for v in vs:
        for a in B:
            if v & (a & -a):
                v ^= a
        if v:
            p = v & -v
            B = [a ^ v if a & p else a for a in B]+[v]
            B.sort(key=lambda a: a & -a)
    return B


def lin(cols, v):
    w = 0
    while v:
        b = v & -v
        w ^= cols[b.bit_length()-1]
        v ^= b
    return w


def permute(v, p):
    w = 0
    while v:
        b = v & -v
        w ^= 1 << p[b.bit_length()-1]
        v ^= b
    return w


P = (1, 0, 3, 2)


def pv(v):
    return sum((v >> i & 1) << P[i] for i in range(4))


# First relation module: cycle space of the 4-cube, with coordinate labels.
CE = [(v, i) for i in range(4) for v in range(16) if not v >> i & 1]
CI = {p: i for i, p in enumerate(CE)}
CP = [0]*16
for v in range(1, 16):
    i = (v & -v).bit_length()-1
    CP[v] = CP[v ^ (1 << i)] ^ (1 << CI[v & ~(1 << i), i])
CN = [k for k, (v, i) in enumerate(CE) if not (CP[v] ^ CP[v ^ (1 << i)]) >> k & 1]
CC = [(1 << k) ^ CP[v] ^ CP[v ^ (1 << i)] for k in CN for v, i in [CE[k]]]
assert len(CN) == 17


def cube_coord(c):
    return sum((c >> k & 1) << j for j, k in enumerate(CN))


TR = [[CI[(v ^ g) & ~(1 << i), i] for v, i in CE] for g in range(16)]
PY = [CI[pv(v), P[i]] for v, i in CE]
ACT = [[cube_coord(permute(c, pr)) for c in CC] for pr in [TR[1], TR[2], TR[4], TR[8], PY]]
COC = [[cube_coord(CP[v] ^ permute(CP[w], TR[v]) ^ CP[v ^ w]) for w in range(16)] for v in range(16)]
YSH = [cube_coord(permute(CP[v], PY) ^ CP[pv(v)]) for v in range(16)]


def submodules(acts, maxdim, maxrank, maxfixed=None, avoid=()):
    """All invariant subspaces in the dual, via invariant 1-dim extensions.
    acts: primal matrices by columns; group is a 2-group. Exclusion conditions
    are hereditary, so pruning cannot delete a submodule of an admissible one.
    """
    N = len(acts[0]); m = len(acts)
    diff = [[sum((c >> i & 1) << j for j, c in enumerate(ac)) ^ (1 << i)
             for i in range(N)] for ac in acts]
    # Map L(v)=((g-1)v)_g. Solve once for its image and kernel.
    cols = [sum(diff[g][i] << (g*N) for g in range(m)) for i in range(N)]
    LB = {}; LK = []
    for i, c in enumerate(cols):
        v = 1 << i
        while c:
            p = c.bit_length()-1
            if p in LB:
                a, b = LB[p]; c ^= a; v ^= b
            else:
                LB[p] = c, v; break
        if not c:
            LK.append(v)
    piv = sorted(LB, reverse=True)

    @lru_cache(maxsize=200000)
    def reduce_image(c):
        v = 0
        for p in piv:
            if c >> p & 1:
                a, b = LB[p]; c ^= a; v ^= b
        return c, v

    def extensions(B):
        # Target in B^m; find intersection with image(L), carrying preimages.
        CB = {}; ks = []
        for g in range(m):
            for a in B:
                c, v = reduce_image(a << (g*N))
                while c:
                    p = c.bit_length()-1
                    if p in CB:
                        b, w = CB[p]; c ^= b; v ^= w
                    else:
                        CB[p] = c, v; break
                if not c:
                    ks.append(v)
        ext = basis(red(v, B) for v in LK+ks)
        vals = [0]
        for v in ext:
            vals += [a ^ v for a in vals]
        return vals[1:]

    def allowed(B):
        if avoid and rank(avoid+B) != len(avoid)+len(B):
            return False
        for g in range(4):
            r = rank(lin(diff[g], v) for v in B)
            if r > maxrank or (maxfixed is not None and len(B)-r > maxfixed):
                return False
        return True

    layer = {()}
    for d in range(1, maxdim+1):
        out = set()
        for B in layer:
            for v in extensions(B):
                C = insert(B, v)
                if allowed(C):
                    out.add(C)
        layer = out
        yield d, layer


def groupdata(D):
    e = len(D); h = 1 << e; mask = h-1
    def proj(c):
        return sum(((c & r).bit_count() & 1) << i for i, r in enumerate(D))
    piv = [(r & -r).bit_length()-1 for r in D]
    ac = []
    for pr in ACT:
        aa = [proj(pr[p]) for p in piv]
        ac.append([lin(aa, v) for v in range(h)])
    tr = [None]*16; tr[0] = list(range(h))
    for v in range(1,16):
        i = (v & -v).bit_length()-1
        tr[v] = [ac[i][k] for k in tr[v ^ (1 << i)]]
    ce = [[proj(c) for c in row] for row in COC]
    yx = [proj(c) for c in YSH]
    def mul(g,k):
        v = g >> e; w = k >> e
        return ((v ^ w) << e) | ((g & mask) ^ tr[v][k & mask] ^ ce[v][w])
    def inv(g):
        v = g >> e
        return (v << e) | tr[v][(g & mask) ^ ce[v][v]]
    def yact(g):
        v = g >> e
        return (pv(v) << e) | (ac[4][g & mask] ^ yx[v])
    return h,mul,inv,yact,ac


def orbit(seed, maps):
    seen = {seed}; todo = [seed]
    for x in todo:
        for m in maps:
            z = m(x)
            if z not in seen:
                seen.add(z); todo.append(z)
    return seen


def representatives(points, maps):
    todo = set(points); reps = []
    while todo:
        r = min(todo); reps.append(r)
        o = orbit(r, maps)
        assert o <= todo
        todo -= o
    return reps


def quotient_counts(D):
    e = len(D); h,mul,inv,yact,ac = groupdata(D)
    X = [h << i for i in range(4)]
    # K generated by x_0 x_j plus the elementary kernel.
    gens = [mul(X[0],x) for x in X[1:]] + [1 << i for i in range(e)]
    maps = [lambda t,g=g,gi=inv(g):mul(mul(gi,t),g) for g in gens]
    sizes = [len(orbit(x,maps)) for x in X]
    if len(set(sizes)) != 1 or sizes[0] not in (h//4,h//2):
        return None
    rs = [e-(sum(a[v]==v for v in range(h))).bit_length()+1 for a in ac[:4]]
    if len(set(rs)) != 1:
        return None
    c = h//sizes[0]; x0 = X[0]
    C = [g for g in range(16*h) if (g >> e).bit_count()%2==0 and mul(g,x0)==mul(x0,g)]
    assert len(C)==8*c
    pg = {mul(a,a) for a in C}
    pg |= {mul(mul(inv(a),inv(b)),mul(a,b)) for i,a in enumerate(C) for b in C[:i]}
    phi = orbit(0,[lambda a,b=b:mul(a,b) for b in pg])
    H = len(C)//len(phi)
    base = representatives([x0|a for a in range(h) if mul(x0|a,x0|a)==0],maps)
    # y a points; T/B conjugators fixing the projected point have J-fixed v.
    tg = [1 << i for i in range(e)]+[v*h for v in range(1,16) if pv(v)==v]
    ym = [lambda a,t=t,ti=inv(t):mul(mul(yact(ti),a),t) for t in tg]
    ys = representatives([a for a in range(h) if yact(a)==a],ym)
    return c,H,len(base),len(ys),rs[0],ys


class Cayley:
    """Undirected right Cayley graph for four involutory generators of T0."""
    def __init__(self,D):
        self.e = len(D)
        self.h,self.mul,self.inv,self.yact,_ = groupdata(D)
        self.n = 16*self.h
        self.X = [self.h << i for i in range(4)]
        self.edges = []
        self.ei = {}
        for g in range(self.n):
            for i,x in enumerate(self.X):
                t = self.mul(g,x)
                if g<t:
                    self.ei[g,i]=len(self.edges); self.edges.append((g,i))
        self.paths = [None]*self.n; self.paths[0]=0; todo=[0]; self.tree=set()
        for g in todo:
            for i,x in enumerate(self.X):
                t=self.mul(g,x)
                if self.paths[t] is None:
                    k=self.ed(g,i); self.tree.add(k)
                    self.paths[t]=self.paths[g]^(1<<k); todo.append(t)
        assert len(todo)==self.n
        self.non = [k for k in range(len(self.edges)) if k not in self.tree]
        self.cycles = [self.paths[g]^self.paths[self.mul(g,self.X[i])]^(1<<k)
                       for k in self.non for g,i in [self.edges[k]]]
        assert len(self.non)==self.n+1
        self.perms = [[self.ed(self.mul(x,g),i) for g,i in self.edges] for x in self.X]
        self.perms += [[self.ed(self.yact(g),P[i]) for g,i in self.edges]]

    def ed(self,g,i):
        return self.ei[min(g,self.mul(g,self.X[i])),i]

    def tr(self,g,c):
        out=0
        while c:
            b=c&-c; t,i=self.edges[b.bit_length()-1]
            out ^= 1<<self.ed(self.mul(g,t),i); c^=b
        return out

    def coord(self,c):
        return sum((c>>k&1)<<j for j,k in enumerate(self.non))

    def central(self):
        # Universal central elementary kernel: cycles modulo differences under
        # left translations. Tree edges kill no cycle coordinates.
        B = basis([1<<k for k in self.tree] + [c^permute(c,p) for p in self.perms[:4] for c in self.cycles])
        free = [k for k in range(len(self.edges)) if k not in {b.bit_length()-1 for b in B}]
        d=len(free)
        def co(v):
            v=red(v,B)
            return sum((v>>k&1)<<i for i,k in enumerate(free))
        def coc(g,t):
            return co(self.paths[g]^self.tr(g,self.paths[t])^self.paths[self.mul(g,t)])
        bcyc = dict(zip(self.non,self.cycles))
        ycols = [co(permute(bcyc[k],self.perms[4])) for k in free]
        ysh = [co(permute(self.paths[g],self.perms[4])^self.paths[self.yact(g)]) for g in range(self.n)]
        rows = []
        for x in self.X:
            C = [t for t in range(self.n) if (t>>self.e).bit_count()%2==0 and self.mul(t,x)==self.mul(x,t)]
            rows.append([coc(t,x)^coc(x,t) for t in C])
        eg = [1<<i for i in range(self.e)]
        fr = [coc(a,a) for a in eg]+[coc(a,b)^coc(b,a) for i,a in enumerate(eg) for b in eg[:i]]
        Y = [(1<<i)^ycols[i] for i in range(d)]
        def ydis(a):
            return Y+[ysh[t]^coc(self.yact(t),a)^coc(a,t) for t in range(self.n)
                      if self.mul(self.yact(t),a)==self.mul(a,t)]
        return rows,fr,ydis

    def second(self):
        acts = [[self.coord(permute(c,p)) for c in self.cycles] for p in self.perms]
        # Pull back cube cycle functionals. Their span annihilates Phi(R),
        # where R is the free kernel of projection onto U. Phi(A)=B forces
        # the dual submodule for B/2B to be disjoint from this span.
        cubemap=[CI[((g>>self.e)&~(1<<i),i)] for g,i in self.edges]
        images=[permute(c,cubemap) for c in self.cycles]
        ann=basis(sum((im>>k&1)<<j for j,im in enumerate(images)) for k in CN)
        assert len(ann)==17-self.e
        return [len(layer) for d,layer in submodules(acts,6,1,avoid=ann)]


def main():
    dims=[]; stats=Counter(); central_checks=Counter(); second_checks=[]
    maxima=Counter()
    for e, layer in submodules(ACT,7,2,5):
        dims.append(len(layer))
        for D0 in layer:
            if e<2:
                continue
            D=lowbasis(D0)
            R=quotient_counts(D)
            if R is None:
                continue
            c,H,b,y,r,ys=R
            stats[e,c]+=1
            if c==4:
                # Full second-layer occupancy: h <= H; base x orbit has one lift class.
                bound=(b-1+2*y)*H
                if bound>256:
                    central_checks['full']+=1
                    graph=Cayley(D); rows,fr,ydis=graph.central()
                    h=min(H,1<<min(rank(row) for row in rows),1<<rank(fr))
                    bound=(b-1+2*y)*h
                    if bound>256:
                        central_checks['full-fusion']+=1
                        # For maximal h=16 the quotient must be injective on each
                        # 4-dimensional row; its intersection with y displacements
                        # gives surviving translations/coinvariant directions.
                        assert h==16 and all(rank(row)==4 for row in rows)
                        minrank=min(rank(row)+rank(ydis(a))-rank(row+ydis(a)) for a in ys for row in rows)
                        assert minrank>=1
                        bound=max((b-1+2*y)*(h//2),(b-1)*h+2*y*(h>>minrank))
                assert bound<=256,(D,R,bound)
                maxima['full']=max(maxima['full'],bound)
            else:
                # Half second-layer occupancy, central B: two lifts of base x orbit.
                bound=2+(b-1+2*y)*2*H
                if bound>257:
                    central_checks['half-central']+=1
                    rows,fr,_=Cayley(D).central()
                    h=min(2*H,1<<(1+min(rank(row) for row in rows)),1<<rank(fr))
                    bound=2+(b-1+2*y)*h
                assert bound<=257,(D,R,bound)
                maxima['half-central']=max(maxima['half-central'],bound)
                # Noncentral abelian B: h<=64, each nonbase projected class <=32
                # by the inverted-power fusion argument. Base distinguished orbit=1.
                bound=1+(b-1)*64+2*y*32
                if bound>257:
                    graph=Cayley(D); counts=graph.second();second_checks.append(counts)
                    assert counts[-2:]==[0,0],(D,counts)
                    h=1<<max(i+1 for i,cnt in enumerate(counts) if cnt)
                    bound=1+(b-1+2*y)*h
                assert bound<=257,(D,R,bound)
                maxima['half-noncentral']=max(maxima['half-noncentral'],bound)
    print('first dual dimensions',dims)
    print('admissible modules by (dimension,occupancy denominator)',sorted(stats.items()))
    print('additional central checks',dict(central_checks))
    print('exceptional second-module counts',second_checks)
    print('maxima (full excludes base distinguished class)',dict(maxima))
    assert dims==[15,59,115,155,331,398,188]
    assert central_checks==Counter({'full':19,'full-fusion':2,'half-central':5})
    assert second_checks==[[60,560,960,256,0,0]]
    print('PASS: all quarter-occupancy branches of rank three with an exterior quotient lift')


if __name__=='__main__':
    main()

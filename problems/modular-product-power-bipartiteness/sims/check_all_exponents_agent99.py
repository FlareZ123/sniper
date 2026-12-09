#!/usr/bin/env python3
"""Exact diagnostics for A99's arbitrary-exponent and equality theorems.
Not an enumeration of all local rings; the lower bounds are analytic.
Python standard library only.
"""
from itertools import product


def mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        a <<= 1
        b >>= 1
    return z


def power(a, e):
    z = 1
    while e:
        if e & 1:
            z = mul(z, a)
        a = mul(a, a)
        e >>= 1
    return z


def basis(rows):
    b = {}
    for r in rows:
        while r:
            p = r.bit_length() - 1
            if p not in b:
                b[p] = r
                break
            r ^= b[p]
    return b


def reduce(v, b):
    for p in sorted(b, reverse=True):
        if v >> p & 1:
            v ^= b[p]
    return v


def rank(rows):
    return len(basis(rows))


def hankel_profile(moments):
    n = len(moments) - 1
    return [rank([sum(moments[i+j] << j for j in range(n-d+1))
                  for i in range(d+1)]) for d in range(n+1)]


def cubic_types():
    lines = (1, 2, 3)  # Y,X,X+Y as homogeneous forms at Y=1
    out = {}
    for x in lines:
        out[power(x, 3)] = 'triple'
        for y in lines:
            if x != y:
                out[mul(power(x, 2), y)] = 'double'
        out[mul(x, 7)] = 'quadratic'
    out[mul(mul(*lines[:2]), lines[2])] = 'split'
    out[11] = out[13] = 'cubic'
    assert len(out) == 15
    return out


def graded_diagnostics(max_e=128):
    types = cubic_types()
    count = accepted = ranks = 0
    for e in range(3, max_e+1):
        n = 2*e
        diag = [power(x, n) for x in (1, 2, 3)]
        edge = [power(mul(x,y), e) for x,y in ((1,2),(1,3),(2,3))]
        for p, typ in sorted(types.items()):
            b = basis(p << j for j in range(n-2))
            free = [j for j in range(n+1) if j not in b]
            assert len(free) == 3
            def coord(f):
                r = reduce(f, b)
                return sum(((r >> j)&1) << i for i,j in enumerate(free))
            ds, es = list(map(coord, diag)), list(map(coord, edge))
            valid = [q for q in range(1,8)
                     if all((q & x).bit_count()%2 == 0 for x in ds)
                     and all((q & x).bit_count()%2 == 1 for x in es)]
            expected = (typ == 'split' or (typ == 'quadratic' and e%3 != 0)
                        or (typ == 'cubic' and e%7 in (1,2,4)))
            assert len(valid) == int(expected), (e,p,typ,valid)
            count += 1
            accepted += len(valid)
            if valid and e <= 32:
                q = valid[0]
                m = [(q & coord(1 << j)).bit_count()%2 for j in range(n+1)]
                assert hankel_profile(m) == [1,2]+[3]*(n-3)+[2,1]
                ranks += 1
    for b,d in product(range(2),repeat=2):
        assert hankel_profile([0,b,1,d,0]) == [1,2,3,2,1]
    print('graded cubic tests',count,'accepted',accepted,'full Hankel profiles',ranks+4)


def stabilization_diagnostics(max_d=7):
    total = stable = 0
    for d in range(2,max_d+1):
        m = d+1
        allowed = {tuple(reduce(1<<j,basis(q<<i for i in range(d-1))) for j in range(m))
                   for q in range(1,8)}
        # Enumerate each two-dimensional orthogonal space by its two smallest nonzero vectors.
        for a in range(1,1<<m):
            for b in range(a+1,1<<m):
                if a^b <= b:
                    continue
                p = basis([a,b])
                pivots = sorted(p)
                rows = [p[j] for j in pivots]
                # Eliminate the low pivot from the high-pivot row.
                if rows[1] >> pivots[0] & 1:
                    rows[1] ^= rows[0]
                free = [j for j in range(m) if j not in p]
                w = []
                for j in free:
                    f = 1 << j
                    for r,i in zip(rows,pivots):
                        if r >> j & 1:
                            f |= 1 << i
                    assert (a&f).bit_count()%2 == (b&f).bit_count()%2 == 0
                    w.append(f)
                assert rank(w) == d-1
                growth = rank(w+[v<<1 for v in w])
                assert growth >= d
                if growth == d:
                    wb = basis(w)
                    assert tuple(reduce(1<<j,wb) for j in range(m)) in allowed
                    stable += 1
                total += 1
    print('binary subspaces',total,'minimal-growth cases',stable)


class Chain:
    """Z[T]/(T^r-2,T^ell), using uniformizer-bit normal form.
    r>=ell is the characteristic-two truncated polynomial case.
    """
    def __init__(self, ell, r):
        self.ell, self.r = ell, r
        self.mask = (1<<ell)-1
        self.s = 1<<(ell-1)
    def norm(self, c):
        for i in range(self.ell):
            carry, c[i] = divmod(c[i], 2)
            if i+self.r < self.ell:
                c[i+self.r] += carry
        return sum(x<<i for i,x in enumerate(c))
    def add(self, a, b):
        if self.r == 1:
            return (a+b)&self.mask
        if self.r >= self.ell:
            return a^b
        return self.norm([(a>>i&1)+(b>>i&1) for i in range(self.ell)])
    def mul(self, a, b):
        if self.r == 1:
            return a*b & self.mask
        if self.r >= self.ell:
            return mul(a,b)&self.mask
        c = [0]*self.ell
        for i in range(self.ell):
            if a>>i&1:
                for j in range(self.ell-i):
                    if b>>j&1:
                        c[i+j] += 1
        return self.norm(c)
    def pow(self, a, e):
        z = 1
        while e:
            if e&1:
                z = self.mul(z,a)
            a = self.mul(a,a)
            e >>= 1
        return z
    def val(self, a):
        return (a&-a).bit_length()-1 if a else self.ell


def v2(e):
    return (e&-e).bit_length()-1


def g(a):
    return (1,2)[a] if a < 2 else a+2


def allowed(a,r):
    return a==0 or (a==1 and r>=2) or (a==2 and r!=2) or (a>=3 and r==1)


def unit_diagnostics(max_a=7):
    cases = units = 0
    for a in range(max_a+1):
        l = g(a)+1
        for r in range(1,l+1):
            c = Chain(l,r)
            ps = {c.pow(u,1<<a) for u in range(1,1<<l,2)}
            assert ps <= {1,1+c.s}
            assert (1+c.s in ps) == allowed(a,r), (a,r,ps)
            assert {c.pow(u,2<<a) for u in range(1,1<<l,2)} == {1}
            cases += 1
            units += 1<<(l-1)
    print('short-chain cases',cases,'units per exponent check',units)


def gluing_diagnostics(max_e=64):
    count = 0
    for e in range(2,max_e+1):
        a = v2(e)
        gg = g(a)
        # Equicharacteristic long branch; short branch selected by ramification criterion.
        A = Chain(3*e+1,3*e+1)
        B = Chain(2*e+gg+1, 1 if a>=2 else 2*e+gg+1)
        # 1+uniformizer is encoded by 3 in both integer and polynomial cases.
        pi = 2
        verts = [(pi,pi),(4,pi),(0,B.mul(pi,3))]
        c = (0,B.add(B.pow(pi,2*e),B.s))
        alt = (A.s,B.pow(pi,2*e))
        def toggle(z):
            return (A.add(z[0],A.s),B.add(z[1],B.s))
        assert toggle(c) == alt
        for i,j in ((0,1),(0,2),(1,2)):
            p = (A.pow(A.mul(verts[i][0],verts[j][0]),e),
                 B.pow(B.mul(verts[i][1],verts[j][1]),e))
            assert p in (c,alt)
        assert len({min(z,toggle(z)) for z in verts})==3
        assert min(c,alt)!=(0,0)
        assert A.val(A.s)%(2*e)!=0
        assert B.val(c[1])==2*e
        short=Chain(gg+1,1 if a>=2 else gg+1)
        assert all(short.pow(u,2*e)==1 for u in range(1,1<<short.ell,2))
        assert 4*e>=B.ell
        if e<=5:
            # Full diagonal-power sets in each branch, no quotient enumeration needed.
            da={A.pow(u,2*e) for u in range(1<<A.ell)}
            db={B.pow(u,2*e) for u in range(1<<B.ell)}
            assert all(not(x in da and y in db) for x,y in (c,alt))
        count += 1
    print('glued upper witnesses',count)


def split_coset_diagnostics(max_l=4):
    cases = cosets = bad = 0
    for e in range(2,7):
        for l1,l2 in product(range(1,max_l+1),repeat=2):
            for r1,r2 in product((1,99),repeat=2):
                A,B=Chain(l1,r1),Chain(l2,r2)
                va=sorted({A.pow(x,e) for x in range(1<<l1)})
                vb=sorted({B.pow(x,e) for x in range(1<<l2)})
                roots=list(product(va,vb)); adj={}; loops=set()
                for i,(x,y) in enumerate(roots):
                    for j in range(i,len(roots)):
                        u,v=roots[j]
                        p=(A.mul(x,u),B.mul(y,v))
                        q=(A.add(p[0],A.s),B.add(p[1],B.s))
                        c=min(p,q)
                        if c==(0,0): continue
                        if i==j:
                            loops.add(c)
                        else:
                            adj.setdefault(c,[]).append((i,j))
                for c,edges in adj.items():
                    if c in loops: continue
                    cosets+=1
                    graph=[[] for _ in roots]
                    for i,j in edges:
                        graph[i].append(j); graph[j].append(i)
                    color={}; odd=False
                    for i in range(len(roots)):
                        if i in color: continue
                        color[i]=0; stack=[i]
                        while stack and not odd:
                            j=stack.pop()
                            for k in graph[j]:
                                if k in color:
                                    if color[k]==color[j]: odd=True; break
                                else:
                                    color[k]=1-color[j]; stack.append(k)
                        if odd: break
                    if odd:
                        bad+=1
                        toggles=(c[0] in (0,A.s),c[1] in (0,B.s))
                        assert any(toggles)
                        assert all((l-1)%e==0 and (l-1)%(2*e)!=0
                                   for l,t in zip((l1,l2),toggles) if t)
                        cost=4*e+l1+l2-2
                        if all(toggles): assert cost>=6*e
                        else: assert cost>=5*e+g(v2(e))
                cases+=1
    print('split ring cases',cases,'loop-free nonzero cosets',cosets,'bad',bad)


if __name__=='__main__':
    stabilization_diagnostics()
    graded_diagnostics()
    unit_diagnostics()
    gluing_diagnostics()
    split_coset_diagnostics()
    print('ALL EXACT DIAGNOSTICS PASS')

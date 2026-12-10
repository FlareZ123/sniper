"""Literal exact binary Hermitian full-matching diagnostic, no packages.
Proof does not require the finite census. A primitive polynomial is certified
by its x-orbit exhausting all nonzero residue vectors.
"""

class Field:
    def __init__(self, n):
        self.q, self.order = 1 << n, (1 << n) - 1
        for low in range(1, self.q, 2):
            x, ex = 1, []
            for i in range(self.order):
                ex.append(x)
                x <<= 1
                if x & self.q:
                    x ^= self.q | low
                if x == 1:
                    break
            if x == 1 and len(ex) == self.order:
                assert len(set(ex)) == self.order
                self.exp = ex
                self.log = [-1] * self.q
                for i, a in enumerate(ex):
                    self.log[a] = i
                break
        else:
            raise AssertionError('no primitive polynomial')
    def mul(self, a, b):
        return self.exp[(self.log[a] + self.log[b]) % self.order] if a and b else 0
    def pow(self, a, j):
        if a:
            return self.exp[(self.log[a] * j) % self.order]
        assert j > 0
        return 0
    def div(self, a, b):
        assert b
        return self.mul(a, self.pow(b, -1))


def perfect(left, right, nbr):
    M = {}
    def add(x, seen):
        for y in nbr(x):
            if y in seen:
                continue
            seen.add(y)
            if y not in M or add(M[y], seen):
                M[y] = x
                return True
        return False
    for x in left:
        assert add(x, set())
    assert set(M) == set(right)
    return {x:y for y,x in M.items()}


def run(n):
    q, L = 1 << n, (1 << n) + 1
    F = Field(2*n)
    U = F.exp[::q-1]
    K = F.exp[::q+1]
    assert len(U) == L and len(K) == q-1
    mul, div = F.mul, F.div
    def bar(a): return F.pow(a, q)
    def tr(a): return a ^ bar(a)
    def norm(a): return mul(a, bar(a))
    def root(a):
        assert a and F.log[a] % L == 0
        b = F.exp[F.log[a] // L]
        assert norm(b) == a
        return b
    def sqrt(a): return F.pow(a, q//2)
    def inner(A, B, s, g):
        a0, e0 = sqrt(A), sqrt(B)
        z = div(s, mul(a0, e0))
        assert norm(z) == 1
        i = F.log[z] // (q-1)
        assert z == U[i] and norm(1 ^ s) == g
        # First match the nonzero slice labels in the two-colour cycle graph.
        if i == 0:
            M0 = {x:(-x)%L for x in range(1,L)}
        else:
            M0 = {x:(i-x)%L for x in range(1,L) if x != i}
            x, visited = i, set()
            while True:
                y = (-i-x)%L
                assert x and y and x not in visited
                visited.add(x)
                M0[x] = y
                if y == i:
                    break
                x = (i-y)%L
        assert set(M0) == set(M0.values()) == set(range(1,L))
        aa = [mul(a0,x) for x in U]
        ee = [mul(e0,y) for y in U]
        def pair(x,y,b):
            a,e = aa[x],ee[y]
            C = 1 ^ mul(a,bar(e))
            R = mul(tr(a),tr(e))
            assert norm(C) ^ R == g
            if not x:
                assert b == 0
                return root(tr(e)) if y else 0
            if not y:
                return 0
            v = mul(C,sqrt(div(R,norm(C)))) if C else root(R)
            assert norm(v) == R
            return bar(div(v,b))
        M, rev = {},{}
        for x,y in M0.items():
            assert (x+y)%L in (i,(-i)%L)
            a,e = aa[x],ee[y]
            b0 = root(tr(a))
            for w in U:
                b = mul(b0,w)
                d = pair(x,y,b)
                assert (a,b) not in M and (e,d) not in rev
                M[a,b] = (e,d)
                rev[e,d] = (x,b)
        # Augment along M1 (colour z) versus M0, with actual circle vertices.
        x,b, path, seen = 0,0,[],set()
        while True:
            assert x not in seen
            seen.add(x)
            y = (i-x)%L
            d = pair(x,y,b)
            path.append(((aa[x],b),(ee[y],d)))
            if y == 0:
                break
            x,b = rev[ee[y],d]
        for ab,ed in path:
            M[ab] = ed
        assert len(M) == len(set(M.values())) == q*q+q+1
        return M
    rectangles = edges = 0
    for r in range(3,q,2):
        if (q-1)%r:
            continue
        m = (q-1)//r
        def kc(a): return (F.log[a]//L)%r
        for t in range(r):
            g = K[t]
            witnesses, products = {},set()
            u0 = root(g)
            for v in U:
                s = 1 ^ mul(u0,v)
                if s:
                    p = norm(s)
                    products.add(p)
                    witnesses[kc(p)] = (p,s)
            assert len(products) >= q//2
            assert len(witnesses) >= (r+1)//2
            left = [j for j in range(r) if j != (-t)%r]
            right = [j for j in range(r) if j != t]
            outer = perfect(left,right,lambda x: [y for y in right if (x+y)%r in witnesses])
            M = {}
            for x,y in outer.items():
                p,s = witnesses[(x+y)%r]
                for A in K[x::r]:
                    B = div(p,A)
                    assert kc(A) == x and kc(B) == y
                    block = inner(A,B,s,g)
                    assert len(M.keys() & block.keys()) == 0
                    M.update(block)
            assert len(M) == len(set(M.values())) == (q-1-m)*(q*q+q+1)
            for (a,b),(e,d) in M.items():
                assert a and e and kc(norm(a)) != (-t)%r and kc(norm(e)) != t
                assert norm(b) == tr(a) and norm(d) == tr(e)
                P = 1 ^ mul(a,bar(e)) ^ mul(b,bar(d))
                assert P and norm(P) == g
            rectangles += 1
            edges += len(M)
    print('q=',q,'rectangles=',rectangles,'literal edges=',edges,flush=True)
    return rectangles, edges

if __name__ == '__main__':
    rr = ee = 0
    for n in (2,3,4,5):
        r,e = run(n)
        rr += r
        ee += e
    print('PASS',rr,'rectangles',ee,'literal edges')

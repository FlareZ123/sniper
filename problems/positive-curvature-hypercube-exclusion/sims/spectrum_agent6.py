#!/usr/bin/env python3
"""Exact witnesses for arithmetic incidence spectra in elation semibiplanes.
No external dependencies. Randomness only searches finite-field placements;
every returned incidence and every lifted graph edge is checked exactly.
"""
from itertools import combinations
import hashlib
import random


def poly_mod(a, b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def poly_gcd(a, b):
    while b:
        a, b = b, poly_mod(a, b)
    return a


def poly_mul(a, b):
    c = 0
    while b:
        if b & 1:
            c ^= a
        a <<= 1
        b >>= 1
    return c


class Field:
    def __init__(self, m, rng):
        self.m, self.q = m, 1 << m
        while True:
            self.p = self.q | rng.randrange(self.q) | 1
            x = 2
            ok = True
            for i in range(1, m + 1):
                x = self.mul(x, x)
                if i <= m // 2 and poly_gcd(x ^ 2, self.p) != 1:
                    ok = False
                    break
            if ok and x == 2:
                break

    def mul(self, a, b):
        c = 0
        while b:
            if b & 1:
                c ^= a
            a <<= 1
            if a & self.q:
                a ^= self.p
            b >>= 1
        return c

    def pow(self, a, n):
        c = 1
        while n:
            if n & 1:
                c = self.mul(c, a)
            a = self.mul(a, a)
            n >>= 1
        return c

    def div(self, a, b):
        assert b
        return self.mul(a, self.pow(b, self.q - 2))

    def dot(self, a, b):
        v = 0
        for x, y in zip(a, b):
            v ^= self.mul(x, y)
        return v

    def cross(self, a, b):
        return tuple(self.mul(a[(i + 1) % 3], b[(i + 2) % 3]) ^
                     self.mul(a[(i + 2) % 3], b[(i + 1) % 3]) for i in range(3))

    def norm(self, a):
        v = next((x for x in a if x), 0)
        if not v:
            return None
        if v == 1:
            return a
        inv = self.pow(v, self.q - 2)
        return tuple(self.mul(x, inv) for x in a)

    def eval(self, p, a):
        v = 0
        for bit in bin(p)[2:]:
            v = self.mul(v, a) ^ int(bit)
        return v

    def root(self, p, d, rng):
        assert self.m % d == 0
        if d == 1:
            return next(a for a in range(2) if self.eval(p, a) == 0)
        for _ in range(100):
            a = self.pow(rng.randrange(1, self.q), (self.q - 1) // ((1 << d) - 1))
            v = 1
            for _ in range((1 << d) - 1):
                if self.eval(p, v) == 0:
                    return v
                v = self.mul(v, a)
        raise AssertionError('root search failed')


class Diagram:
    def __init__(self, F, rng):
        self.F, self.rng = F, rng
        self.points = {'I': (1, 0, 0)}
        self.lines = {'J': (0, 0, 1)}
        self.ps, self.ls = set(self.points.values()), set(self.lines.values())
        self.edges = {('I', 'J')}
        self.serial = 0

    def rnd(self):
        return self.rng.randrange(self.F.q)

    def prefix(self):
        self.serial += 1
        return str(self.serial) + ':'

    def patch(self, tag, pts, groups):
        F = self.F
        pts = {k: F.norm(v) for k, v in pts.items()}
        if None in pts.values() or len(set(pts.values())) != len(pts) or self.ps.intersection(pts.values()):
            return False
        def get(k):
            return pts[k] if k in pts else self.points[k]
        lines = {}
        for i, g in enumerate(groups):
            l = F.norm(F.cross(get(g[0]), get(g[1])))
            if l is None or any(F.dot(get(p), l) for p in g):
                return False
            lines[tag + 'l' + str(i)] = l
        if len(set(lines.values())) != len(lines) or self.ls.intersection(lines.values()):
            return False
        self.points.update(pts); self.ps.update(pts.values())
        self.lines.update(lines); self.ls.update(lines.values())
        for i, g in enumerate(groups):
            self.edges.update((p, tag + 'l' + str(i)) for p in g)
        return True

    def mk(self, names, h, u, v, vals):
        return {k: (u ^ self.F.mul(v, a), h, 1) for k, a in zip(names, vals)}

    def val(self, names):
        a, b, x = [self.points[k] for k in names]
        F = self.F
        a, b, x = [F.div(p[0], p[2]) for p in (a, b, x)]
        return F.div(a ^ x, a ^ b)

    def carrier(self, x):
        assert x not in (0, 1)
        t = self.prefix(); a = tuple(t + k for k in '01v')
        for _ in range(200):
            pts = self.mk(a, self.rnd(), self.rnd(), self.rnd(), (0, 1, x))
            if self.patch(t, pts, [('I',) + a]):
                assert self.val(a) == x
                return a
        raise AssertionError('carrier placement')

    def equal(self, a, b):
        F = self.F; x = self.val(a)
        assert x == self.val(b) and x not in (0, 1)
        t = self.prefix(); m = tuple(t + k for k in '01v'); ca, cb = t+'a', t+'b'
        for _ in range(200):
            pts = self.mk(m, self.rnd(), self.rnd(), self.rnd(), (0, 1, x))
            for names, c in ((a, ca), (b, cb)):
                pts[c] = F.cross(F.cross(self.points[names[0]], pts[m[0]]),
                                 F.cross(self.points[names[1]], pts[m[1]]))
            groups = [('I',) + m] + [(names[i], m[i], c) for names, c in ((a, ca), (b, cb)) for i in range(3)]
            if self.patch(t, pts, groups):
                return
        raise AssertionError('equality placement')

    def add(self, A, B, C):
        F = self.F; x, y, z = map(self.val, (A, B, C))
        assert x ^ y == z and all(v not in (0, 1) for v in (x, y, z))
        t = self.prefix(); a,b,c = [tuple(t+j+k for k in '01v') for j in 'abc']
        for _ in range(200):
            h,k,l = self.rnd(), self.rnd(), self.rnd()
            if len({h,k,l}) != 3:
                continue
            lam = F.div(l ^ h, k ^ h)
            u,v,s = self.rnd(), self.rnd(), self.rnd()
            w = F.mul(1 ^ lam, u) ^ F.mul(lam, v)
            pts = self.mk(a,h,u,F.div(s,1^lam),(0,1,x))
            pts.update(self.mk(b,k,v,F.div(s,lam),(0,1,y)))
            pts.update(self.mk(c,l,w,s,(0,1,z)))
            groups = [('I',)+g for g in (a,b,c)] + [(a[0],b[0],c[0]),(a[1],b[0],c[1]),(a[0],b[1],c[1]),(a[2],b[2],c[2])]
            if self.patch(t,pts,groups):
                for g,G in zip((a,b,c),(A,B,C)): self.equal(g,G)
                return
        raise AssertionError('addition placement')

    def mul(self, A, B, C):
        F = self.F; x,y,z = map(self.val,(A,B,C))
        assert F.mul(x,y)==z and all(v not in (0,1) for v in (x,y,z))
        t=self.prefix(); a=tuple(t+'a'+k for k in '01v'); c=tuple(t+'c'+k for k in '01yz'); X=t+'X'
        for _ in range(200):
            pts=self.mk(a,self.rnd(),self.rnd(),self.rnd(),(0,1,x))
            pts.update(self.mk(c,self.rnd(),self.rnd(),self.rnd(),(0,1,y,z)))
            pts[X]=F.cross(F.cross(pts[a[0]],pts[c[0]]), F.cross(pts[a[1]],pts[c[2]]))
            groups=[('I',)+a,('I',)+c,(a[0],c[0],X),(a[1],c[2],X),(a[2],c[3],X)]
            if self.patch(t,pts,groups):
                for g,G in ((a,A),(c[:3],B),((c[0],c[1],c[3]),C)): self.equal(g,G)
                return
        raise AssertionError('multiplication placement')

    def zero_sum(self, terms):
        partial=[0]
        for t in terms: partial.append(partial[-1]^self.val(t))
        assert partial[-1]==0
        while True:
            r=self.rnd()
            if all((r^s) not in (0,1) for s in partial): break
        a=self.carrier(r); old=a
        for t,s in zip(terms,partial[1:]):
            new=self.carrier(r^s); self.add(old,t,new); old=new
        self.equal(a,old)

    def validate(self):
        F=self.F
        assert len(self.points)==len(self.ps) and len(self.lines)==len(self.ls)
        assert all(F.dot(self.points[p],self.lines[l])==0 for p,l in self.edges)
        return hashlib.sha256('\n'.join(p+' '+l for p,l in sorted(self.edges)).encode()).hexdigest()

    def determinant_vectors(self):
        F=self.F
        for _ in range(100):
            a,b,c=[tuple(self.rnd() for _ in range(3)) for _ in range(3)]
            ad=(F.cross(b,c),F.cross(c,a),F.cross(a,b))
            if F.dot(a,ad[0])==0: continue
            V={}; dirs=set(); ok=True
            for k, p in self.points.items():
                s=F.dot(c,p)
                if not s: ok=False;break
                v=(F.div(F.dot(a,p),s),F.div(F.dot(b,p),s)); d=F.norm(v)
                if d is None or d in dirs: ok=False;break
                V[k]=v; dirs.add(d)
            if not ok: continue
            for k,l in self.lines.items():
                w=tuple(F.dot(l,r) for r in ad)
                if not w[2]: ok=False;break
                v=(F.div(w[1],w[2]),F.div(w[0],w[2])); d=F.norm(v)
                if d is None or d in dirs: ok=False;break
                V[k]=v;dirs.add(d)
            if not ok: continue
            assert all(F.mul(V[p][0],V[l][1])^F.mul(V[p][1],V[l][0])==1 for p,l in self.edges)
            return V
        raise AssertionError('projective chart search')

    def lift(self,V):
        F=self.F
        for _ in range(100):
            lam=self.rnd();r={i:a^F.mul(lam,b) for i,(a,b) in V.items()}
            if 0 in r.values() or any(r[i]==r[j] for i,j in self.edges): continue
            s={i:F.div(V[i][1],r[i]) for i in V}
            anchor=(0,0); P={i:(F.mul(r[i],r[i]), F.mul(r[i],V[i][1])&~1) for i in V}
            A={i:(s[i],0) for i in V}; T={}; W={}
            for i,j in self.edges:
                T[i,j]=(F.mul(r[i],r[j]),F.mul(r[j],V[i][1])&~1)
                d=r[i]^r[j]
                W[i,j]=(F.div(V[i][1]^V[j][1],d),F.div(r[i],d)&~1)
            pp=[anchor]+list(P.values())+list(T.values());bb=list(A.values())+list(W.values())
            if len(set(pp))!=len(pp) or len(set(bb))!=len(bb): continue
            def adjacent(p,b): return p[1]^b[1]^F.mul(p[0],b[0]) in (0,1)
            assert all(adjacent(anchor,A[i]) and adjacent(P[i],A[i]) for i in V)
            assert all(adjacent(T[i,j],A[i]) and adjacent(T[i,j],A[j]) and adjacent(T[i,j],W[i,j]) and adjacent(P[i],W[i,j]) and adjacent(P[j],W[i,j]) for i,j in self.edges)
            return len(pp)+len(bb),2*len(V)+5*len(self.edges)
        raise AssertionError('shear search')


def circuit(F,f,x):
    vals=[x,0,1]; ops=[]; curr=2
    for bit in bin(f)[3:]:
        vals.append(F.mul(vals[curr],x));ops.append(('*',curr,0,len(vals)-1));curr=len(vals)-1
        if bit=='1':
            vals.append(vals[curr]^1);ops.append(('+',curr,2,len(vals)-1));curr=len(vals)-1
    assert vals[curr]==0
    return vals,ops,curr


def witness(m, factors, root_degree, seed):
    rng=random.Random(seed); F=Field(m,rng); f=1
    for d,p in factors: f=poly_mul(f,p)
    p=next(p for d,p in factors if d==root_degree); x=F.root(p,root_degree,rng)
    vals,ops,curr=circuit(F,f,x)
    while True:
        a=[rng.randrange(F.q) for v in vals];b=[v^s for v,s in zip(vals,a)]
        if any(s in (0,1) for s in a+b):continue
        if any(F.mul(s,t) in (0,1) for op,i,j,k in ops if op=='*' for s in (a[i],b[i]) for t in (a[j],b[j])):continue
        break
    G=Diagram(F,rng); pairs=[(G.carrier(s),G.carrier(t)) for s,t in zip(a,b)]
    G.equal(*pairs[1]);u,v,w=pairs[2][1];G.equal(pairs[2][0],(v,u,w))
    for op,i,j,k in ops:
        if op=='+':terms=list(pairs[i]+pairs[j]+pairs[k])
        else:
            terms=[]
            for A in pairs[i]:
                for B in pairs[j]:
                    C=G.carrier(F.mul(G.val(A),G.val(B)));G.mul(A,B,C);terms.append(C)
            terms+=list(pairs[k])
        G.zero_sum(terms)
    G.equal(*pairs[curr]);digest=G.validate();n=len(G.points)+len(G.lines);e=len(G.edges)
    hn,he=G.lift(G.determinant_vectors())
    print(f'm={m} root-degree={root_degree} modulus={F.p:#x} f={f:#x} L={n}v/{e}e H={hn}v/{he}e sha256={digest}',flush=True)
    return digest,n,e,hn,he


if __name__=='__main__':
    d23=((2,0b111),(3,0b1011))
    r=witness(26,d23,2,2406);s=witness(27,d23,3,2407)
    assert r==s, 'both branches must use the identical incidence graph'
    d35=((3,0b1011),(5,0b100101))
    r=witness(27,d35,3,2503);s=witness(25,d35,5,2505)
    assert r==s, 'odd-degree branches must use the identical incidence graph'
    witness(23,((1,0b10),),1,2301)
    print('PASS: identical graphs for each of the two divisibility unions; five exact projective and elation witnesses.')

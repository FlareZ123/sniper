#!/usr/bin/env python3
"""Independent exact enumeration of primitive sections and equality counts.

No numerical approximations. Default enumerates all finite abelian groups of
orders <= 24 and all nonzero proper subgroups, with at most 100000 sections
per subgroup. Use --max-order and --max-sections for other finite ranges.
"""
import argparse
from itertools import product
from math import prod
from functools import lru_cache


def prime_factors(n):
    p = 2
    out = []
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out.append((p, e))
        p += 1
    if n > 1:
        out.append((n, 1))
    return out


def partitions(n, lo=1):
    if n == 0:
        yield ()
    for i in range(lo, n + 1):
        for p in partitions(n - i, i):
            yield (i,) + p


def group_types(n):
    parts = [[tuple(p**a for a in exps) for exps in partitions(e)]
             for p, e in prime_factors(n)]
    for factors in product(*parts):
        yield tuple(x for t in factors for x in t)


@lru_cache(None)
def gauss(r, d, p):
    if not 0 <= d <= r:
        return 0
    if d == 0:
        return 1
    return gauss(r-1, d-1, p) + p**d * gauss(r-1, d, p)


def p_rank_from_count(n, p):
    r = 0
    while n % p == 0:
        n //= p
        r += 1
    assert n == 1
    return r


class Group:
    def __init__(self, moduli):
        self.mods = moduli
        self.el = list(product(*(range(m) for m in moduli)))
        self.n = len(self.el)
        idx = {x:i for i,x in enumerate(self.el)}
        self.add = [[idx[tuple((a+b)%m for a,b,m in zip(x,y,moduli))]
                     for y in self.el] for x in self.el]
        self.neg = [idx[tuple((-a)%m for a,m in zip(x,moduli))] for x in self.el]
        self.sub = [[self.add[x][self.neg[y]] for y in range(self.n)] for x in range(self.n)]
        self.order = [1] * self.n
        self.cyclic = [frozenset([0])]
        for x in range(1,self.n):
            u = x
            s = {0,x}
            while u != 0:
                u = self.add[u][x]
                s.add(u)
            self.cyclic.append(frozenset(s))
            self.order[x] = len(s)
        self.subgroups = self.all_subgroups()

    def all_subgroups(self):
        seen = {frozenset([0])}
        todo = list(seen)
        for H in todo:
            for x in range(1,self.n):
                if x not in H:
                    L = frozenset(self.add[h][y] for h in H for y in self.cyclic[x])
                    if L not in seen:
                        seen.add(L)
                        todo.append(L)
        return sorted(seen, key=lambda x:(len(x),tuple(sorted(x))))

    def cosets(self,H,K=None):
        K = set(range(self.n)) if K is None else K
        todo = set(K)
        out = []
        while todo:
            x = min(todo)
            C = tuple(sorted(self.add[x][h] for h in H))
            assert set(C) <= todo
            todo.difference_update(C)
            out.append(C)
        return out

    def section_count_formula(self,H,K=None):
        K = set(range(self.n)) if K is None else K
        q,m = len(K)//len(H),len(H)
        dims = []
        for p,e in prime_factors(len(K)):
            r = p_rank_from_count(sum(self.order[x] in (1,p) for x in K),p)
            h = p_rank_from_count(sum(self.order[x] in (1,p) for x in H),p)
            dims.append((p,r,h))
        out = 0
        for ds in product(*(range(r-h+1) for p,r,h in dims)):
            den = prod(p**d for (p,r,h),d in zip(dims,ds))
            assert q % den == 0
            coeff = prod((-1)**d * p**(h*d+d*(d-1)//2)*gauss(r-h,d,p)
                         for (p,r,h),d in zip(dims,ds))
            out += coeff * m**(q//den)
        return out

    def period(self,T):
        U = set(T)
        x = T[0]
        return frozenset(self.sub[y][x] for y in T
                         if all(self.add[z][self.sub[y][x]] in U for z in T))

    def diffsize(self,T):
        return len({self.sub[x][y] for x in T for y in T})

    def primitive_equality_formula(self,H):
        q = self.n//len(H)
        if q == 1:
            return self.n
        result = 0
        for K in self.subgroups:
            if len(K) == 2*q and len(K&H) == 2:
                result += self.n//len(K)*self.section_count_formula(K&H,K)
        # Lift of a generator iff cyclic subgroup projects onto all Q.
        S = [x for x in range(self.n) if self.order[x]>2*q
             and len(self.cyclic[x])//len(self.cyclic[x]&H)==q]
        assert (self.n*len(S))%2 == 0
        return result + self.n*len(S)//2

    def sharpness_criterion(self,H):
        disjoint = [L for L in self.subgroups if L&H=={0}]
        m = max(map(len,disjoint))
        q = self.n//len(H)
        count = 0
        # All max L lead to residual pairs. If quotient cyclic, compute
        # primitive equality count directly in G/L via coset representatives.
        for L in disjoint:
            if len(L) != m:
                continue
            W = frozenset(self.add[h][l] for h in H for l in L)
            q0 = self.n//len(W)
            if not any(len(C)//len(C&W)==q0 for C in self.cyclic):
                continue
            if q0 == 1:
                count += len(H)
                continue
            # The equality formula can be applied on G/L without new group
            # structure: lift subgroups and use order of element modulo L.
            # Primitive equality sections in a double cover need not be
            # arithmetic progressions, even in a cyclic residual quotient.
            # Construct quotient addition table on cosets.
            cosets = self.cosets(L)
            cls = {x:i for i,C in enumerate(cosets) for x in C}
            reps = [C[0] for C in cosets]
            Q = object.__new__(Group)
            Q.n = len(cosets)
            Q.add = [[cls[self.add[x][y]] for y in reps] for x in reps]
            Q.neg = [cls[self.neg[x]] for x in reps]
            Q.sub = [[Q.add[x][Q.neg[y]] for y in range(Q.n)] for x in range(Q.n)]
            Q.cyclic = []
            for x in range(Q.n):
                s,u={0},x
                while u:
                    s.add(u)
                    u=Q.add[u][x]
                Q.cyclic.append(frozenset(s))
            Q.order = list(map(len,Q.cyclic))
            Q.subgroups=Q.all_subgroups()
            count += Q.primitive_equality_formula(frozenset(cls[w] for w in W))
        return 2*q-m,count


def check(args):
    totals = [0]*5
    equality_types = []
    for n in range(2,args.max_order+1):
        for mods in group_types(n):
            G = Group(mods)
            totals[0] += 1
            for H in G.subgroups:
                if len(H) in (1,n):
                    continue
                q,m=n//len(H),len(H)
                if m**q > args.max_sections:
                    continue
                totals[1] += 1
                C = G.cosets(H)
                pp = pe = mincount = 0
                minsize = n+1
                flipchecks = 0
                for T in product(*C):
                    p = G.period(T)
                    d = G.diffsize(T)
                    if d < minsize:
                        minsize,mincount=d,1
                    elif d==minsize:
                        mincount+=1
                    if len(p)==1:
                        pp+=1
                        pe+= d==2*q-1
                    elif q>=3:
                        # Each alternative in each fibre must break all periods.
                        for i,c in enumerate(C):
                            for v in c:
                                if v!=T[i]:
                                    assert len(G.period(T[:i]+(v,)+T[i+1:]))==1, (mods,H,T,i,v)
                                    flipchecks+=1
                    totals[2]+=1
                assert pp==G.section_count_formula(H),(mods,H,pp)
                assert pe==G.primitive_equality_formula(H),(mods,H,pe)
                bound,scount=G.sharpness_criterion(H)
                assert minsize>=bound and (scount==mincount if minsize==bound else scount==0), (mods,H,minsize,mincount,bound,scount)
                totals[3] += flipchecks
                if q>=3:
                    assert pp>=m**q-m**(q-1)
                    a2=sum(G.order[x] in (1,2) for x in H)
                    a3=sum(G.order[x] in (1,3) for x in H)
                    z2=sum(o in (1,2) for o in G.order)//a2
                    z3=sum(o in (1,3) for o in G.order)//a3
                    sharp=((q==3 and z3==3 and a3==m) or
                           (q==4 and ((z2==2 and a2==m) or
                                      (z2==4 and m in (a2,2*a2)))) or
                           (q==8 and m==2 and z2==8))
                    assert sharp==(pp==m**q-m**(q-1))
                    if pp==m**q-m**(q-1):
                        equality_types.append((mods, q, m))
                        totals[4] += 1
        print('order',n,'cumulative',totals,flush=True)
    print('PASS groups, pairs, sections, flips, sharp fraction pairs:',totals)
    print('Sharp fraction group/quotient/kernel sizes:',sorted(set(equality_types)))

if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-order',type=int,default=24)
    ap.add_argument('--max-sections',type=int,default=100000)
    check(ap.parse_args())

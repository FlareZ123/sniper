#!/usr/bin/env python3
"""Independent exact enumeration of action stabilizers in small abelian p-groups.
The quotient map P -> P/K models the action label. The stabilizer is counted
by explicitly enumerating generating endomorphism tuples. No use of the formula
under test is made in that enumeration. Pure integer arithmetic.
"""
from itertools import product
from math import prod, comb


def vp(x, p):
    assert x > 0
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v


def logp(x, p):
    v = vp(x, p)
    assert x == p**v
    return v


def rank_mod(rows, p, n):
    a = [list(x) for x in rows if any(x)]
    r = 0
    for j in range(n):
        i = next((i for i in range(r, len(a)) if a[i][j] % p), None)
        if i is None:
            continue
        a[r], a[i] = a[i], a[r]
        v = pow(a[r][j] % p, -1, p)
        a[r] = [x*v % p for x in a[r]]
        for i in range(r+1, len(a)):
            v = a[i][j] % p
            a[i] = [(x-v*y) % p for x,y in zip(a[i],a[r])]
        r += 1
    return r


class Group:
    def __init__(self, p, es):
        self.p = p
        self.es = tuple(es)
        self.mods = tuple(p**e for e in es)
        self.V = list(product(*(range(m) for m in self.mods)))
        self.n = len(self.V)
        self.d = len(es)
        self.idx = {v: i for i,v in enumerate(self.V)}
        self.zero = self.idx[(0,)*self.d]
        self.blocks = {e: [i for i,f in enumerate(es) if f==e] for e in sorted(set(es))}
        self.gen = [self.idx[tuple(int(i==j) for i in range(self.d))] for j in range(self.d)]
        self.add = [[self.idx[tuple((x+y)%m for x,y,m in zip(u,v,self.mods))] for v in self.V] for u in self.V]
        self.minus = [self.idx[tuple((-x)%m for x,m in zip(v,self.mods))] for v in self.V]
        self.tors = {e: frozenset(i for i,v in enumerate(self.V) if all((p**e*x)%m == 0 for x,m in zip(v,self.mods))) for e in self.blocks}
        self.cyclic = []
        for i in range(self.n):
            c = [self.zero]
            j = i
            while j != self.zero:
                c.append(j)
                j = self.add[j][i]
            self.cyclic.append(c)

    def extend(self, K, i):
        return frozenset(self.add[j][k] for j in K for k in self.cyclic[i])

    def subgroups(self):
        start = frozenset([self.zero])
        queue, seen = [start], {start}
        while queue:
            K = queue.pop()
            for i in range(self.n):
                if i not in K:
                    L = self.extend(K,i)
                    if L not in seen:
                        seen.add(L)
                        queue.append(L)
        return sorted(seen, key=lambda x:(len(x),tuple(sorted(x))))

    def automorphisms(self):
        # A tuple of order-compatible images gives a unique endomorphism.
        # Independent check: it is an automorphism iff literal generated
        # subgroup has all n elements. Store image-minus-original tuples.
        out = []
        for tup in product(*(self.tors[e] for e in self.es)):
            K = frozenset([self.zero])
            for i in tup:
                K = self.extend(K,i)
            if len(K)==self.n:
                out.append(tuple(self.add[x][self.minus[g]] for x,g in zip(tup,self.gen)))
        return out

    def formula(self, K):
        p = self.p
        rows = []
        for e, ids in self.blocks.items():
            d = len(ids)
            tors = K & self.tors[e]
            b = logp(len(self.tors[e])//len(tors), p)
            w = rank_mod([tuple(self.V[x][i]%p for i in ids) for x in tors],p,d)
            rows.append((e,d,b,w,d-w))
        a = sum(d*(b-k)+comb(k,2) for e,d,b,w,k in rows)
        k = sum(row[4] for row in rows)
        q = self.n//len(K)
        split = len(K)==prod(p**(e*w) for e,d,b,w,k in rows)
        predicted_stab = prod(len(K & self.tors[e])**d for e,d,b,w,k in rows)
        for e,d,b,w,k in rows:
            for j in range(1,w+1):
                assert predicted_stab % p**j == 0
                predicted_stab = predicted_stab//p**j*(p**j-1)
        assert a>=comb(k,2)
        if split:
            assert all(b==sum(min(e,f)*kf for f,df,bf,wf,kf in rows) for e,d,b,w,k0 in rows)
            if max(self.es)>1 and k:
                assert a>=comb(k,2)+1
        return a,k,q,split,predicted_stab,rows


def main():
    subgroups=0
    pairs=0
    split_count=0
    bound_checks=0
    for p,es in [(2,(1,1)),(2,(1,1,1)),(2,(1,1,1,1)),(2,(1,2)),(2,(2,2)),(2,(1,3)),(2,(2,3)),(2,(1,1,2)),(2,(1,2,2)),(2,(1,1,3)),(2,(1,1,1,2)),(3,(1,1)),(3,(1,2)),(3,(2,2)),(3,(1,1,1)),(3,(1,1,2))]:
        G=Group(p,es)
        A=G.automorphisms()
        c=vp(len(A),p)
        S=sum(min(e,f) for e in es for f in es)
        assert c==S-sum(comb(len(ids)+1,2) for ids in G.blocks.values())
        B=len(es)-2+int(max(es)>1)
        L=c-B
        assert L>=1 and L+1>=G.d
        for K in G.subgroups():
            subgroups+=1
            a,k,q,split,predicted_stab,rows=G.formula(K)
            # Count literally, using the defining equality alpha o sigma=alpha.
            stab=sum(all(x in K for x in tup) for tup in A)
            pairs+=len(A)
            assert stab==predicted_stab and len(A)%stab==0, (p,es,K,stab,predicted_stab,rows)
            assert vp(len(A)//stab,p)==a
            split_count+=split
            if len(K)==1:
                assert a==c
                continue
            for t in range(1,2*G.n+1):
                ceil=(t+q-1)//q
                floor=t//q
                gain=a+(G.d-k)*ceil-(floor if split else 0)
                assert gain>=B,(p,es,K,t,a,k,q,split,gain,B)
                bound_checks+=1
            # Boundary checks for r>=n. Remaining exceptional rank-two
            # nonsplit cases need the extra one-norm estimate in the proof.
            if max(es)>1:
                for r in range(G.n,G.n*2):
                    gain=a+(G.d-k)*((r+q-1)//q)-(r//q if split else 0)
                    if gain<=B:
                        assert G.d==2 and (k==2 or (k==1 and split and min(es)==1 and q==p and r%p==0)),(p,es,K,r,gain,a,k,q,split,rows)
                        if k==2:
                            assert a==1 and not split
                        bound_checks+=1
        print(f'p={p}, exponents={es}, |P|={G.n}, |Aut|={len(A)}, c={c}: PASS',flush=True)
    print(f'PASS: {subgroups} kernels; {pairs} literal automorphism/kernel tests; {split_count} split kernels; {bound_checks} plateau/boundary checks')


if __name__=='__main__':
    main()

#!/usr/bin/env python3
"""Independent exact regression tests for bounded branching and weighted path products.

No third-party packages.  Elements of GF(p^e) use base-p polynomial coordinates.
The general proofs are in finite-subdivision-agent136.md; tests are not a proof of
all digraphs or fields.
"""
from collections import Counter, defaultdict
from itertools import product, combinations
from random import Random


class Field:
    def __init__(self, p, modulus):
        self.p, self.mod = p, modulus
        self.e, self.q = len(modulus), p ** len(modulus)
        q = self.q
        ds = [[(i // p**j) % p for j in range(self.e)] for i in range(q)]
        self.add = [[sum((a+b) % p * p**j for j, (a,b) in enumerate(zip(x,y)))
                     for y in ds] for x in ds]
        self.neg = [next(y for y in range(q) if self.add[x][y] == 0) for x in range(q)]
        def times(x, y):
            c = [0]*(2*self.e-1)
            for i,a in enumerate(x):
                for j,b in enumerate(y):
                    c[i+j] = (c[i+j]+a*b) % p
            for i in range(len(c)-1, self.e-1, -1):
                a = c[i]
                for j,b in enumerate(modulus):
                    c[i-self.e+j] = (c[i-self.e+j]-a*b) % p
            return sum(c[j]*p**j for j in range(self.e))
        self.mul = [[times(x,y) for y in ds] for x in ds]
        self.inv = [None] + [next(y for y in range(1,q) if self.mul[x][y] == 1)
                             for x in range(1,q)]
        self.sub = [[self.add[x][self.neg[y]] for y in range(q)] for x in range(q)]
    def power(self, a, n):
        v = 1
        while n:
            if n & 1: v = self.mul[v][a]
            a = self.mul[a][a]
            n >>= 1
        return v
    def vadd(self, a, b): return tuple(self.add[x][y] for x,y in zip(a,b))
    def scale(self, s, a): return tuple(self.mul[s][x] for x in a)
    def sum(self, seq):
        out = 0
        for x in seq: out = self.add[out][x]
        return out
    def rank(self, rows):
        if not rows: return 0
        a = [list(row) for row in rows]
        r = 0
        for j in range(len(a[0])):
            i = next((i for i in range(r,len(a)) if a[i][j]), None)
            if i is None: continue
            a[i],a[r] = a[r],a[i]
            a[r] = list(self.scale(self.inv[a[r][j]], a[r]))
            for i in range(r+1,len(a)):
                c = self.neg[a[i][j]]
                a[i] = list(self.vadd(a[i],self.scale(c,a[r])))
            r += 1
            if r == len(a): break
        return r


def forward(f,n,edges,weights,sources,k):
    v = [sources.get(i,(0,)*k) for i in range(n)]
    for (a,b),w in zip(edges,weights):
        v[b] = f.vadd(v[b],f.scale(w,v[a]))
    return v


def backward(f,n,edges,weights,sinks):
    h = [tuple(int(i==s) for s in sinks) for i in range(n)]
    for (a,b),w in reversed(list(zip(edges,weights))):
        h[a] = f.vadd(h[a],f.scale(w,h[b]))
    return h


def duplicate_types(f,n,edges,w,sources,sinks,k):
    v = forward(f,n,edges,w,sources,k)
    h = backward(f,n,edges,w,sinks)
    incoming = [[] for _ in range(n)]
    for i,((a,b),c) in enumerate(zip(edges,w)):
        if c: incoming[b].append((i,f.scale(c,v[a])))
    seen = {}
    for b in range(n):
        for (i,A),(j,B) in product(incoming[b],repeat=2):
            if i==j or f.rank([A,B])!=2: continue
            tp = (A,B,h[b])
            if tp in seen and seen[tp][0] != b:
                yield (*seen[tp],b,i,j,A,B,h[b])
            else: seen[tp] = (b,i,j)


def perturb(f,n,edges,w,sources,sinks,k,duplicate):
    v,i,j,b,I,J,A,B,H = duplicate
    assert v < b and any(H)
    gain = forward(f,n,edges,w,{v:(1,)},1)
    lamA = f.mul[w[I]][gain[edges[I][0]][0]]
    lamB = f.mul[w[J]][gain[edges[J][0]][0]]
    new = list(w)
    if lamA != 1:
        new[i] = 0
        new[I] = f.mul[new[I]][f.add[1][f.inv[f.sub[1][lamA]]]]
        kind = 'A'
    elif lamB != 1:
        new[j] = 0
        new[J] = f.mul[new[J]][f.add[1][f.inv[f.sub[1][lamB]]]]
        kind = 'B'
    else:
        new[i] = f.mul[new[i]][f.add[1][1]]
        new[j] = new[I] = 0
        new[J] = f.mul[new[J]][f.add[1][1]]
        kind = 'both'
    assert all(not x or y for x,y in zip(new,w))
    assert sum(map(bool,new)) < sum(map(bool,w))
    before = forward(f,n,edges,w,sources,k)
    after = forward(f,n,edges,new,sources,k)
    assert [before[s] for s in sinks]==[after[s] for s in sinks], (f.q,duplicate,w,new)
    return kind


def test_perturbations(f):
    A,B = (1,0),(0,1)
    sources = {0:A,1:B}
    # Separate identical mixers.  Both downstream gains are zero.
    case0 = [(0,2,1),(0,3,1),(1,2,1),(1,3,1),(2,4,1),(3,4,1)]
    # Both gains are one.  w receives v-B and v-A; output w-v+A.
    case1 = [(0,2,1),(1,2,1),(2,3,1),(1,3,-1),(2,4,1),(0,4,-1),
             (3,5,1),(4,5,1),(2,6,-1),(5,6,1),(0,6,1)]
    # One gain is one, the other is zero.
    case2 = [(0,2,1),(1,2,1),(2,3,1),(1,3,-1),(3,4,1),(1,4,1)]
    kinds = Counter()
    for triples in (case0,case1,case2):
        triples = sorted(triples)
        edges = [(a,b) for a,b,_ in triples]
        w = [c % f.p for _,_,c in triples]
        n = max(b for _,b in edges)+1
        dups = [x for x in duplicate_types(f,n,edges,w,sources,[n-1],2) if any(x[-1])]
        assert dups
        for dup in dups:
            kinds[perturb(f,n,edges,w,sources,[n-1],2,dup)] += 1
    assert all(kinds[k] for k in ('A','B','both')), kinds
    # Exhaust all gain pairs and all independent input pairs when q is small;
    # otherwise check deterministic independent samples.  Verify the local
    # correction vector exactly, including characteristic two.
    rng = Random(f.q)
    vecs = list(product(range(f.q),repeat=2))
    pairs = [(A,B) for A in vecs for B in vecs if f.rank([A,B])==2] if f.q<=4 else []
    while not pairs or (f.q>4 and len(pairs)<100):
        A,B = rng.choice(vecs),rng.choice(vecs)
        if f.rank([A,B])==2: pairs.append((A,B))
    cases = 0
    for A,B in pairs:
        for l,m in product(range(f.q),repeat=2):
            if l!=1: delta=f.scale(f.neg[1],A); u=f.inv[f.sub[1][l]]; v=0
            elif m!=1: delta=f.scale(f.neg[1],B); u=0; v=f.inv[f.sub[1][m]]
            else: delta=f.vadd(A,f.scale(f.neg[1],B)); u=f.neg[1]; v=1
            Ap=f.vadd(A,f.scale(l,delta)); Bp=f.vadd(B,f.scale(m,delta))
            assert f.vadd(delta,f.vadd(f.scale(u,Ap),f.scale(v,Bp)))==(0,0)
            cases+=1
    return cases,kinds


def test_minimal(f):
    # The complete two-source / one-internal / two-sink DAG has 8 arcs.
    n=5; sources={0:(1,0),1:(0,1)}; sinks=[3,4]
    edges=[(a,b) for a in range(3) for b in range(2,5) if a<b]
    if f.q>4: edges=[(0,2),(0,3),(1,2),(2,3),(2,4)]
    best={}
    for w in product(range(f.q),repeat=len(edges)):
        cost=sum(map(bool,w))
        v=forward(f,n,edges,w,sources,2)
        target=tuple(v[s] for s in sinks)
        if target not in best or cost<best[target][0]: best[target]=(cost,w)
    C=(f.q**2-1)*(f.q**2-f.q)*(f.q**len(sinks)-1)
    for target,(cost,w) in best.items():
        v=forward(f,n,edges,w,sources,2); h=backward(f,n,edges,w,sinks)
        incoming=[[] for _ in range(n)]; outgoing=[0]*n
        for (a,b),c in zip(edges,w):
            if c:
                incoming[b].append(f.scale(c,v[a])); outgoing[a]+=1
                assert any(h[b])
        assert all(f.rank(xs)==len(xs) for xs in incoming)
        assert not list(duplicate_types(f,n,edges,w,sources,sinks,2))
        a=sum(outgoing[i]>0 for i in sources); b=sum(bool(incoming[i]) for i in sinks)
        active=[i for i in range(n) if i not in sources and i not in sinks and (incoming[i] or outgoing[i])]
        assert all(incoming[i] and outgoing[i] for i in active)
        N=len(active)
        mix=sum(max(0,len(xs)-1) for xs in incoming)
        fork=sum(max(0,d-1) for d in outgoing)
        c=sum(len(incoming[i])!=1 or outgoing[i]!=1 for i in active)
        assert mix<=C and cost==N+b+mix==N+a+fork and c<=mix+fork<=2*C+len(sinks)
    return f.q**len(edges),len(best)


def rho(q,a): return 0 if a==0 else 1+(a-1)%(q-1)


def poly_add(f,A,B):
    C=dict(A)
    for m,c in B.items():
        C[m]=f.add[C.get(m,0)][c]
        if not C[m]: del C[m]
    return C


def poly_mul(f,A,B):
    C={}
    for a,c in A.items():
        for b,d in B.items():
            m=tuple(rho(f.q,x+y) for x,y in zip(a,b))
            C[m]=f.add[C.get(m,0)][f.mul[c][d]]
    return {m:c for m,c in C.items() if c}


def poly_power(f,A,n,m):
    C={(0,)*m:1}
    while n:
        if n&1: C=poly_mul(f,C,A)
        n>>=1
        if n: A=poly_mul(f,A,A)
    return C


def paths(edges,s,t):
    if s==t: return [()]
    return [(i,)+p for i,(a,b) in enumerate(edges) if a==s and b<=t for p in paths(edges,b,t)]


def path_poly(f,edges,s,t):
    out={}
    for pa in paths(edges,s,t):
        m=tuple(int(i in pa) for i in range(len(edges)))
        out[m]=f.add[out.get(m,0)][1]
    return {m:c for m,c in out.items() if c}


def tuple_poly(f,edges,labels):
    out={}
    for pp in product(*(paths(edges,s,t) for s,t,w in labels)):
        m=tuple(rho(f.q,sum(w for (_,_,w),p in zip(labels,pp) if i in p)) for i in range(len(edges)))
        out[m]=f.add[out.get(m,0)][1]
    return {m:c for m,c in out.items() if c}


def roabp_poly(f,edges,labels):
    states={(tuple(s for s,t,w in labels),()):1}
    for a,b in edges:
        nxt={}
        for (pos,ex),c in states.items():
            available=[j for j,p in enumerate(pos) if p==a]
            for mask in range(1<<len(available)):
                move=[j for i,j in enumerate(available) if mask>>i&1]
                new=list(pos)
                for j in move: new[j]=b
                key=(tuple(new),ex+(rho(f.q,sum(labels[j][2] for j in move)),))
                nxt[key]=f.add[nxt.get(key,0)][c]
        states={key:c for key,c in nxt.items() if c}
    end=tuple(t for s,t,w in labels)
    return {ex:c for (pos,ex),c in states.items() if pos==end}


def test_frobenius(f):
    # Two sources, two sinks, one intermediate vertex, one direct arc.
    edges=[(0,2),(0,4),(1,2),(2,3),(2,4)]
    m=len(edges); rng=Random(136+f.q)
    T={(s,t):path_poly(f,edges,s,t) for s,t in product((0,1),(3,4))}
    one={(0,)*m:1}
    count=0
    for _ in range(4):
        L={(0,)*m:rng.randrange(1,f.q)}
        for P in T.values():
            c=rng.randrange(f.q)
            L=poly_add(f,L,{a:f.mul[b][c] for a,b in P.items() if f.mul[b][c]})
        ordinary=poly_power(f,L,f.q-1,m)
        twisted=one
        for j in range(f.e):
            d=f.p**j
            F={}
            for a,c in L.items():
                exp=tuple(rho(f.q,x*d) for x in a)
                F[exp]=f.add[F.get(exp,0)][f.power(c,d)]
            twisted=poly_mul(f,twisted,poly_power(f,F,f.p-1,m))
        assert ordinary==twisted
        # Independently enumerate labelled path tuples and the edge-ordered
        # branching program.  Include repeated labels and Frobenius powers.
        keys=list(T)
        labels=[(*rng.choice(keys),f.p**rng.randrange(f.e)) for _ in range(4)]
        assert tuple_poly(f,edges,labels)==roabp_poly(f,edges,labels)
        count+=1
    # Exact finite-field reduction on every scalar.
    for x in range(f.q):
        for a in range(2*f.q+3): assert f.power(x,a)==f.power(x,rho(f.q,a))
    return count


def max_gain(f,n,edges):
    out=0
    for weights in product(range(f.q),repeat=len(edges)):
        M=[[int(i==j) for j in range(n)] for i in range(n)]
        for (a,b),w in zip(edges,weights): M[a][b]=f.neg[w]
        out=max(out,n-f.rank(M))
    return out


def test_subdivide(f):
    n=3; pairs=[(i,j) for i in range(n) for j in range(n) if i!=j]
    # All simple digraphs on 3 vertices over GF(2); smaller edge sets in GF(3).
    count=0
    for r in range(1,len(pairs)+1 if f.q==2 else 4):
        for ed in combinations(pairs,r):
            g=max_gain(f,n,ed)
            for u,v in ed:
                subdiv=[e for e in ed if e!=(u,v)]+[(u,n),(n,v)]
                assert max_gain(f,n+1,subdiv)==g
                count+=1
    return count


def main():
    specs=[(2,[0]),(3,[0]),(4,None),(5,[0]),(8,None),(9,None),(16,None)]
    fields=[Field(2,[0]),Field(3,[0]),Field(2,[1,1]),Field(5,[0]),
            Field(2,[1,1,0]),Field(3,[1,0]),Field(2,[1,1,0,0])]
    total=Counter()
    for f in fields:
        c,kinds=test_perturbations(f)
        # Avoid an unnecessarily large enumeration for q=16; the exact
        # scalar and weighted-polynomial tests still cover that field.
        assignments,targets=test_minimal(f) if f.q<=9 else (0,0)
        fr=test_frobenius(f)
        sub=test_subdivide(f) if f.q<=3 else 0
        total.update(local=c,assignments=assignments,targets=targets,weighted=fr,subdivisions=sub)
        print(f'GF({f.q}): local corrections={c}, circuit branches={dict(kinds)}, assignments={assignments}, minimal targets={targets}, weighted checks={fr}, subdivisions={sub}',flush=True)
    print(dict(total))
    print('All checks passed')


if __name__=='__main__': main()

#!/usr/bin/env python3
"""Exact GF(2) tensor bridge-trace DP for maximum uniquely restricted matching.

Small-instance diagnostic, not a practical large-width implementation. All
spaces are canonical bases of row-major bit-packed matrices. The graph oracle
at the end independently counts induced perfect matchings up to two.
"""
from functools import lru_cache
from itertools import combinations
import argparse, random, time


def bits(x):
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x ^= b


def space(xs):
    piv = {}
    for x in xs:
        while x:
            p = x.bit_length() - 1
            if p in piv:
                x ^= piv[p]
            else:
                piv[p] = x
                break
    # Reduced, canonical echelon basis, increasing pivot order.
    for p in sorted(piv):
        for q in sorted(piv):
            if q > p and (piv[q] >> p) & 1:
                piv[q] ^= piv[p]
    return tuple(piv[p] for p in sorted(piv))


def member(x, S):
    for a in reversed(S):
        if (x >> (a.bit_length()-1)) & 1:
            x ^= a
    return x == 0


@lru_cache(maxsize=200000)
def outer(a, b, d):
    return sum(b << (i*d) for i in bits(a))


@lru_cache(maxsize=200000)
def transpose(A, d):
    return sum(1 << ((i % d)*d + i//d) for i in bits(A))


def vx(v, images):
    z = 0
    for i in bits(v):
        z ^= images[i]
    return z


@lru_cache(maxsize=300000)
def mul(A, B, d):
    mask = (1 << d)-1
    rows = tuple((B >> (i*d)) & mask for i in range(d))
    return sum(vx((A >> (i*d)) & mask, rows) << (i*d) for i in range(d))


def mv(A, v, d):
    mask = (1 << d)-1
    return sum((((A >> (i*d)) & mask & v).bit_count() & 1) << i for i in range(d))


def pairing(A, B):
    return (A & B).bit_count() & 1


@lru_cache(maxsize=200000)
def image(S, images, d):
    """Image under T -> L T L^T, images are columns of L."""
    m = len(images)
    ims = tuple(outer(a, b, d) for a in images for b in images)
    return space(vx(A, ims) for A in S)


@lru_cache(maxsize=200000)
def closure(W, J, d):
    """Smallest space containing W and closed under (A,B)->A J B."""
    while True:
        AJ = tuple(mul(A,J,d) for A in W)
        nxt = space((*W, *(mul(A,B,d) for A in AJ for B in W)))
        if nxt == W:
            return W
        W = nxt


@lru_cache(maxsize=200000)
def reconnect(O, W, J, d):
    tests = (J, *(mul(mul(J,A,d),J,d) for A in W))
    return any(pairing(A,B) for A in O for B in tests)


@lru_cache(maxsize=200000)
def expand(O, W, J, d):
    """Span L T R^T for L,R in span(I, W J), T in O."""
    if not O:
        return ()
    maps = tuple(mul(A,J,d) for A in W)
    left = space((*O, *(mul(L,A,d) for L in maps for A in O)))
    rt = tuple(transpose(L,d) for L in maps)
    return space((*left, *(mul(A,R,d) for R in rt for A in left)))


def tagged_component(W, tag, d):
    return space(mv(A, 1 << tag, d) for A in W)


def cross_space(A, B, d):
    return space(z for a in A for b in B for z in (outer(a,b,d),outer(b,a,d)))


def components(adj, verts):
    rest = set(verts)
    out = []
    while rest:
        v = rest.pop()
        C = {v}
        stack = [v]
        while stack:
            u = stack.pop()
            nbr = set(bits(adj[u])) & rest
            rest -= nbr
            C |= nbr
            stack.extend(nbr)
        out.append(C)
    return out


def literal_W(adj, labels, verts, d):
    return space(outer(labels[u],labels[v],d) for C in components(adj,verts) for u in C for v in C)


def literal_O(adj, labels, verts, u, v, d):
    comps = components(adj,verts)
    C = next(C for C in comps if u in C)
    D = next(C for C in comps if v in C)
    assert C != D
    return cross_space(space(labels[x] for x in C),space(labels[x] for x in D),d)


def coords(rows):
    """Coordinates in a basis made of actual input rows."""
    piv = {}
    bases = []
    def reduce(x):
        c = 0
        while x:
            p = x.bit_length()-1
            if p not in piv:
                break
            a,b = piv[p]
            x ^= a
            c ^= b
        return x,c
    for i,row in enumerate(rows):
        x,c = reduce(row)
        if x:
            k = len(bases)
            bases.append(i)
            piv[x.bit_length()-1] = (x,c ^ (1<<k))
    out = []
    for row in rows:
        x,c = reduce(row)
        assert not x
        out.append(c)
    return bases,out


class Node:
    def __init__(self, tree, adj, allmask):
        self.children = None
        if isinstance(tree,int):
            self.vs = (tree,)
        else:
            a = Node(tree[0],adj,allmask)
            b = Node(tree[1],adj,allmask)
            self.children = (a,b)
            self.vs = a.vs+b.vs
        outside = allmask ^ sum(1<<v for v in self.vs)
        bases,cs = coords([adj[v] & outside for v in self.vs])
        self.bases = tuple(self.vs[i] for i in bases)
        self.c = dict(zip(self.vs,cs))
        self.r = len(bases)
        self.width = max([self.r]+([x.width for x in self.children] if self.children else []))


def balanced(vs):
    if len(vs)==1:
        return vs[0]
    m=len(vs)//2
    return balanced(vs[:m]),balanced(vs[m:])


def pairings(A, B, admissible):
    """All partial injective pairings of child pending tags."""
    out=[]
    def rec(i,used):
        if i==A:
            yield tuple(out)
            return
        yield from rec(i+1,used)
        for j in range(B):
            if not (used>>j)&1 and admissible(i,j):
                out.append((i,j))
                yield from rec(i+1,used | (1<<j))
                out.pop()
    yield from rec(0,0)


def merge(node, adj, sa, sb, scorea, scoreb, out, counters):
    a,b=node.children
    pa,wa,ea=sa; pb,wb,eb=sb
    da,db=a.r+len(pa),b.r+len(pb)
    d=da+db
    ia=tuple(1<<i for i in range(da)); ib=tuple(1<<(da+i) for i in range(db))
    J=0
    for i,u in enumerate(a.bases):
        for j,v in enumerate(b.bases):
            if (adj[u]>>v)&1:
                J ^= 1<<(i*d+da+j)
                J ^= 1<<((da+j)*d+i)
    va=tuple(node.c[v] for v in a.bases); vb=tuple(node.c[v] for v in b.bases)
    ea=tuple((t,image(c,ia,d),image(z,ia,d),image(R,ia,d)) for t,c,z,R in ea)
    eb=tuple((t,image(c,ib,d),image(z,ib,d),image(R,ib,d)) for t,c,z,R in eb)
    wa=image(wa,ia,d); wb=image(wb,ib,d)
    def admissible(i,j):
        return pairing(J,outer(pa[i],pb[j]<<da,d))
    for pairs in pairings(len(pa),len(pb),admissible):
        ma=dict(pairs); mb={j:i for i,j in pairs}
        rem_a=[i for i in range(len(pa)) if i not in ma]
        rem_b=[j for j in range(len(pb)) if j not in mb]
        pp=tuple(vx(pa[i],va) for i in rem_a)+tuple(vx(pb[j],vb) for j in rem_b)
        if len(pp)>node.r or any(not v for v in pp):
            continue
        dp=node.r+len(pp)
        taga={i:k for k,i in enumerate(rem_a)}
        tagb={j:len(rem_a)+k for k,j in enumerate(rem_b)}
        proj=va+tuple(1<<(node.r+taga[i]) if i in taga else 0 for i in range(len(pa)))+vb+tuple(1<<(node.r+tagb[j]) if j in tagb else 0 for j in range(len(pb)))
        def join(A,B,J0=J):
            return closure(space((*A,*B)),J0,d)
        init=image(join(wa,wb),proj,dp)
        def rec(i,j,A,B,RA,RB,RP,prev,events):
            if i==len(ea) and j==len(eb):
                assert not A and not B and not prev
                state=(pp,init,tuple(events))
                out[state]=max(out.get(state,-1),scorea+scoreb+len(pairs))
                counters['finished']+=1
                return
            left=ea[i] if i<len(ea) else None
            right=eb[j] if j<len(eb) else None
            steps=[]
            if left is not None and left[0] not in ma:
                steps.append(0)
            if right is not None and right[0] not in mb:
                steps.append(1)
            if left is not None and right is not None and left[0] in ma and ma[left[0]]==right[0]:
                steps.append(2)
            for step in steps:
                newO=(); tag=-1
                if step==0:
                    t,C,Z,R=left
                    cut=join(C,B); after=join(Z,B)
                    if t>=0:
                        tag=taga[t]
                    elif R!=RA:
                        if reconnect(R,cut,J,d):
                            counters['reject_old']+=1
                            continue
                        newO=expand(R,cut,J,d)
                    ii,jj=i+1,j; AA,BB=Z,B; RAA,RBB=R,RB
                elif step==1:
                    t,C,Z,R=right
                    cut=join(A,C); after=join(A,Z)
                    if t>=0:
                        tag=tagb[t]
                    elif R!=RB:
                        if reconnect(R,cut,J,d):
                            counters['reject_old']+=1
                            continue
                        newO=expand(R,cut,J,d)
                    ii,jj=i,j+1; AA,BB=A,Z; RAA,RBB=RA,R
                else:
                    ta,CA,ZA,RAA=left; tb,CB,ZB,RBB=right
                    x=a.r+ta; y=da+b.r+tb
                    cut=join(CA,CB,J^(1<<(x*d+y))^(1<<(y*d+x)))
                    if any((T>>(x*d+y))&1 for T in cut):
                        counters['reject_new']+=1
                        continue
                    newO=cross_space(tagged_component(cut,x,d),tagged_component(cut,y,d),d)
                    after=join(ZA,ZB)
                    ii,jj=i+1,j+1; AA,BB=ZA,ZB
                pc=image(cut,proj,dp); pz=image(after,proj,dp)
                assert all(member(z,prev) for z in pc)
                assert all(member(z,pc) for z in pz)
                nr=space((*RP,*image(newO,proj,dp)))
                ev=(tag,pc,pz,nr)
                if tag>=0 or pc!=prev or pz!=pc or nr!=RP:
                    rec(ii,jj,AA,BB,RAA,RBB,nr,pz,events+[ev])
                else:
                    counters['hidden']+=1
                    rec(ii,jj,AA,BB,RAA,RBB,nr,pz,events)
        rec(0,0,wa,wb,(),(),(),init,[])


def solve(adj, tree=None):
    n=len(adj)
    if not n:
        return 0,0,0,{}
    root=Node(balanced(tuple(range(n))) if tree is None else tree,adj,(1<<n)-1)
    counters=dict(finished=0,reject_old=0,reject_new=0,hidden=0,peak=0,total=0)
    def dp(node):
        if node.children is None:
            D={((),(),()):0}
            if node.r:
                v=node.c[node.vs[0]]
                z=v|(1<<node.r)
                W=(outer(z,z,node.r+1),)
                D[((v,),W,((0,W,(),()),))]=0
        else:
            a,b=node.children
            A=dp(a); B=dp(b); D={}
            for sa,xa in A.items():
                for sb,xb in B.items():
                    merge(node,adj,sa,sb,xa,xb,D,counters)
        counters['peak']=max(counters['peak'],len(D)); counters['total']+=len(D)
        return D
    D=dp(root)
    assert set(D)=={((),(),())}
    return D[((),(),())],root.width,counters['peak'],counters


def oracle(adj):
    n=len(adj)
    @lru_cache(None)
    def pm(S):
        if not S:
            return 1
        v=(S&-S).bit_length()-1
        rest=S^(1<<v)
        ans=0
        for w in bits(adj[v]&rest):
            ans+=pm(rest^(1<<w))
            if ans>=2:
                return 2
        return ans
    return max(S.bit_count()//2 for S in range(1<<n) if S.bit_count()%2==0 and pm(S)==1)


def graph(n, edges):
    a=[0]*n
    for u,v in edges:
        assert u!=v
        a[u]|=1<<v; a[v]|=1<<u
    return tuple(a)


def algebra_tests(rng, trials):
    checked=bridges=0
    for _ in range(trials):
        n=rng.randrange(2,11); split=rng.randrange(1,n)
        da=rng.randrange(0,5); db=rng.randrange(0,5); d=da+db
        labels=[rng.randrange(1<<da) for _ in range(split)]+[rng.randrange(1<<db)<<da for _ in range(n-split)]
        edges=[(u,v) for u,v in combinations(range(n),2) if (u<split)==(v<split) and rng.random()<.3]
        J=0
        for i in range(da):
            for j in range(da,d):
                if rng.randrange(2):
                    J |= (1<<(i*d+j))|(1<<(j*d+i))
        cross=[(u,v) for u in range(split) for v in range(split,n) if pairing(J,outer(labels[u],labels[v],d))]
        old=graph(n,edges); new=graph(n,edges+cross)
        W=literal_W(old,labels,range(n),d); Z=literal_W(new,labels,range(n),d)
        assert closure(W,J,d)==Z
        # Check projection through arbitrary linear maps too.
        dp=rng.randrange(0,5); proj=tuple(rng.randrange(1<<dp) for _ in range(d))
        assert image(Z,proj,dp)==literal_W(new,[vx(v,proj) for v in labels],range(n),dp)
        checked+=1
        for u,v in edges:
            cut_edges=[e for e in edges if e!=(u,v)]
            oc=graph(n,cut_edges)
            if any(u in C and v in C for C in components(oc,range(n))):
                continue
            nc=graph(n,cut_edges+cross)
            O=literal_O(oc,labels,range(n),u,v,d)
            Zc=closure(literal_W(oc,labels,range(n),d),J,d)
            assert Zc==literal_W(nc,labels,range(n),d)
            actual=any(u in C and v in C for C in components(nc,range(n)))
            assert reconnect(O,Zc,J,d)==actual
            if not actual:
                assert expand(O,Zc,J,d)==literal_O(nc,labels,range(n),u,v,d)
            bridges+=1
    return checked,bridges


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--exhaustive-n',type=int,default=5)
    ap.add_argument('--random',type=int,default=100); ap.add_argument('--max-random-n',type=int,default=8)
    ap.add_argument('--algebra',type=int,default=2000); ap.add_argument('--seed',type=int,default=621205)
    args=ap.parse_args(); rng=random.Random(args.seed); start=time.monotonic()
    print('algebra',algebra_tests(rng,args.algebra),flush=True)
    totals=dict(finished=0,reject_old=0,reject_new=0,hidden=0,total=0)
    count=peak=width=0
    def check(adj,tree=None):
        nonlocal count,peak,width
        actual,w,p,C=solve(adj,tree); expected=oracle(adj)
        assert actual==expected,(adj,tree,actual,expected)
        count+=1; peak=max(peak,p); width=max(width,w)
        for k in totals: totals[k]+=C[k]
    for n in range(1,args.exhaustive_n+1):
        E=list(combinations(range(n),2))
        for m in range(1<<len(E)):
            check(graph(n,[E[i] for i in bits(m)]))
        print('exhaustive through',n,'graphs',count,'peak',peak,'seconds',round(time.monotonic()-start,2),flush=True)
    for i in range(args.random):
        n=rng.randrange(2,args.max_random_n+1); p=rng.random(); order=list(range(n)); rng.shuffle(order)
        adj=graph(n,[e for e in combinations(range(n),2) if rng.random()<p])
        check(adj,balanced(order))
        if (i+1)%25==0: print('random',i+1,'peak',peak,'seconds',round(time.monotonic()-start,2),flush=True)
    print('PASS',count,'graphs','width',width,'peak',peak,totals,'seconds',round(time.monotonic()-start,2),flush=True)

if __name__=='__main__':
    main()

"""Exact construction diagnostic for pure-label resource palettes in 3-expressions."""
from random import Random
from collections import defaultdict, Counter

class Expr:
    def __init__(self):
        self.lab=[]; self.parent=[]; self.op=[]; self.leaves=[]
    def add(self, labels, op, children=()):
        i=len(self.lab); self.lab.append(tuple(map(frozenset,labels)))
        self.parent.append(None); self.op.append(op)
        for c in children:
            assert self.parent[c] is None
            self.parent[c]=i
        return i
    def leaf(self, k):
        x=len(self.leaves); a=[set() for _ in range(3)]; a[k].add(x)
        i=self.add(a,('leaf',x)); self.leaves.append(i); return i
    def union(self,a,b):
        return self.add([x|y for x,y in zip(self.lab[a],self.lab[b])],('union',),(a,b))
    def rename(self,a,i,j):
        b=list(map(set,self.lab[a])); b[j]|=b[i]; b[i].clear()
        return self.add(b,('rename',i,j),(a,))
    def join(self,a,i,j):
        return self.add(self.lab[a],('join',i,j),(a,))
    def chain(self,i):
        while i is not None:
            yield i; i=self.parent[i]

def random_expr(rng,n):
    e=Expr(); roots=[e.leaf(rng.randrange(3)) for _ in range(n)]
    while len(roots)>1:
        a=roots.pop(rng.randrange(len(roots))); b=roots.pop(rng.randrange(len(roots)))
        a=e.union(a,b)
        for _ in range(rng.randrange(1,7)):
            i,j=rng.sample(range(3),2)
            a=e.join(a,i,j) if rng.random()<.66 else e.rename(a,i,j)
        roots.append(a)
    return e

def chain_expr(n):
    e=Expr(); root=e.leaf(0)
    for _ in range(n):
        root=e.union(root,e.leaf(2)); root=e.join(root,0,2)
        root=e.join(root,1,2); root=e.rename(root,2,1)
    root=e.rename(root,0,1)
    return e

def check(e,R,q):
    n=len(e.leaves); R=frozenset(R); rc=[tuple(A&R for A in b) for b in e.lab]
    big=[any(len(A)>=q for A in b) for b in rc]
    chains=[list(e.chain(i)) for i in e.leaves]
    depth=[len(list(e.chain(i)))-1 for i in range(len(e.lab))]
    def idx(i,x): return next(k for k,A in enumerate(e.lab[i]) if x in A)
    pure=[set() for _ in range(n)]; good=set(); F=set(); marks=set()
    for i,op in enumerate(e.op):
        if op[0]!='join': continue
        a,b=op[1:]
        for u,v in [(a,b),(b,a)]:
            if not rc[i][u] and e.lab[i][u] and rc[i][v]:
                A=rc[i][v]
                for t in e.lab[i][u]: pure[t].update(A)
                if len(A)>=q: F.add(A); good.update(e.lab[i][u])
                elif big[i]: marks.add(i)
    M=[A for A in F if not any(B<A for B in F)]; color={}; reserves=[]
    for A in M:
        Z=set(sorted(A)[:q]); assert not (Z&color.keys()); reserves.append(Z)
        color.update({x:c for c,x in enumerate(sorted(Z))})
    blocks={x:next(i for i in chains[x] if not big[i] and
                    (e.parent[i] is None or big[e.parent[i]])) for x in range(n)}
    batches=defaultdict(list); paths={}
    for x in sorted(R-color.keys()):
        i=blocks[x]; batches[i,idx(i,x)].append(x)
        paths[x]=frozenset(j for j in chains[x] if j in marks and len(rc[j][idx(j,x)])<q)
    for B in batches.values(): assert all(paths[x]==paths[B[0]] for x in B)
    earlier=[]
    for B in sorted(batches.values(),key=lambda B:min((depth[i] for i in paths[B[0]]),default=-1)):
        P=paths[B[0]]; uses=Counter()
        if not P:
            for k,x in enumerate(B): color[x]=k%q
            continue
        top=min(P,key=lambda i:depth[i]); anc=set(e.chain(top))
        for x in B:
            score=[]
            for c in range(q):
                U=set().union(*(paths[y] for y in earlier if color[y]==c))
                reach=max((depth[i] for i in P&U),default=-1)
                last=max((depth[i] for i in anc&U),default=-1) if reach<0 else -1
                score.append((reach,last,uses[c],c))
            c=min(score)[-1]; color[x]=c; uses[c]+=1; earlier.append(x)
        assert len({color[x] for x in B})==min(q,len(B))
    assert color.keys()==R
    residual=large=nonindependent=0; ratio=0
    for t,P in enumerate(pure):
        cs={color[x] for x in P}; r=len(cs)
        Q={i for i in chains[t] if i in marks and not rc[i][idx(i,t)]}
        late={x for x in paths if paths[x]&Q}
        assert late<=P
        assert len({color[x] for x in late})==min(q,len(late))
        if t in good: assert r==q
        else:
            assert sum(bool(A&P) for A in M)<=2
            if r<q:
                residual+=1; large+=len(P)>=q
                assert len(P)<=5*r,(P,cs,q)
                if r: ratio=max(ratio,len(P)/r)
                local=P & set().union(*e.lab[blocks[t]]) & paths.keys()
                assert P<=color.keys()
                assert (P-set().union(*reserves) if reserves else P)<=local|late
    # Count whether the resource graph is non-independent (genuine extension).
    for i,op in enumerate(e.op):
        if op[0]=='join' and rc[i][op[1]] and rc[i][op[2]]:
            nonindependent=1; break
    return residual,large,nonindependent,ratio

def main():
    rng=Random(4820261203); cases=targets=large=nonindependent=0; ratio=0
    for n in [8,16,24,40,64]:
        for _ in range(60):
            e=random_expr(rng,n)
            for density in [.2,.5,.8]:
                R={x for x in range(n) if rng.random()<density}
                for q in [2,3,4,6]:
                    a,b,c,d=check(e,R,q); cases+=1; targets+=a; large+=b
                    nonindependent+=c; ratio=max(ratio,d)
    for n in [5,10,20,50,100]:
        e=chain_expr(n)
        for q in [2,3,4,6,9]:
            a,b,c,d=check(e,set(range(1,n+1)),q);cases+=1;targets+=a;large+=b
            nonindependent+=c;ratio=max(ratio,d)
    print('PASS',dict(cases=cases,residual_targets=targets,large_residual=large,
                      nonindependent_resource_cases=nonindependent,max_ratio=ratio))

if __name__=='__main__': main()

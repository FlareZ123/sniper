"""Boolean formula compiler into selectable alternating phase components."""
from collections import defaultdict
from itertools import product
import random

def XOR(a,b):return ('xor',a,b)
def OR(a,b):return ('or',a,b)
def AND(a,b):return XOR(OR(a,b),XOR(a,b))

def balanced(op,items):
    assert items
    if len(items)==1:return items[0]
    h=len(items)//2
    return op(balanced(op,items[:h]),balanced(op,items[h:]))

def value(f,assignment):
    if isinstance(f,str):return assignment[f]
    op,a,b=f
    return (value(a,assignment)^value(b,assignment)) if op=='xor' else (value(a,assignment)|value(b,assignment))

class Compiler:
    def __init__(self):self.next=0;self.occ=defaultdict(list)
    def fresh(self):
        x=self.next;self.next+=1;return x
    def raw(self,f):
        if isinstance(f,str):
            a,b=self.fresh(),self.fresh();self.occ[f].append(a)
            return [a,b],[b,a]
        op,l,r=f
        R1,B1=self.raw(l);R2,B2=self.raw(r)
        if op=='xor':return R1+R2,B1+B2
        assert op=='or'
        return R1+R2,(B1[::-1]+B2[::-1])[::-1]
    def inflate(self,R,B,v):
        # retain v as label 3, create labels 1,2.
        a,b=self.fresh(),self.fresh()
        for L,q in ((R,[a,b,v]),(B,[b,a,v])):
            i=L.index(v)
            if i%2==0:q=q[::-1]
            L[i:i+1]=q
        return a,b
    def fuse(self,R,B,u,v):
        a,b=self.inflate(R,B,u);c,d=self.inflate(R,B,v)
        i,j=B.index(a),B.index(c);B[i],B[j]=B[j],B[i]
    def compile(self,f):
        R,B=self.raw(f)
        for var,vs in self.occ.items():
            for v in vs[1:]:self.fuse(R,B,vs[0],v)
        assert len(R)==len(B)==self.next and set(R)==set(B)==set(range(self.next))
        C=components(R,B)
        assert len(C)==len(self.occ)
        M={var:next(c for c in C if vs[0] in c) for var,vs in self.occ.items()}
        assert len({frozenset(c) for c in M.values()})==len(M)
        assert all(all(v in M[var] for v in vs) for var,vs in self.occ.items())
        return R,B,M

def components(R,B):
    adj=defaultdict(list)
    for L in (R,B):
        for u,v in zip(L[::2],L[1::2]):adj[u].append(v);adj[v].append(u)
    assert all(len(q)==2 for q in adj.values())
    out=[];seen=set()
    for u in R:
        if u in seen:continue
        q=[u];seen.add(u);C=set()
        while q:
            v=q.pop();C.add(v)
            for w in adj[v]:
                if w not in seen:seen.add(w);q.append(w)
        out.append(C)
    return out

def response(R,B,W):
    A,B_,C,D=-1,-2,-3,-4
    adj=defaultdict(list)
    for L,u,v in ((R,A,B_),(B,C,D)):
        q=[u]+[x for x in L if x in W]+[v]
        assert len(q)%2==0
        for x,y in zip(q[::2],q[1::2]):adj[x].append(y);adj[y].append(x)
    assert all(len(adj[x])==2 for x in W)
    v=A;prev=None
    while True:
        w=next(u for u in adj[v] if u!=prev or len(adj[v])==1)
        if w<0:return {-2:'I',-3:'X',-4:'Y'}[w]
        prev,v=v,w

def embed(R,B):
    L=len(R);m=L+2
    ren={v:j+1 for j,v in enumerate(R)}
    p=[m]+[ren[v] for v in B]+[m-1,0]
    assert sorted(p)==list(range(m+1))
    return m,p,ren

def cnf_formula(clauses):
    assert clauses and all(cl for cl in clauses)
    t='@selector'
    def lit(x):
        var=str(abs(x));return var if x>0 else XOR(var,t)
    return balanced(AND,[t]+[balanced(OR,[lit(x) for x in cl]) for cl in clauses])

def eval_literal(R,B,M,a):
    W=set().union(*(M[v] for v in M if a[v]))
    return response(R,B,W)

def check_formula(f):
    R,B,M=Compiler().compile(f)
    vs=sorted(M)
    for bits in product((False,True),repeat=len(vs)):
        a=dict(zip(vs,bits));q=eval_literal(R,B,M,a)
        assert q==('Y' if value(f,a) else 'I'),(f,a,q)
    return len(R),len(M)

def phase_components(m,p,j):
    A,B,C,D,X=range(m+1,m+6)
    R=[(A,0)]+[(i,i+1) for i in range(1,m-1,2)]+[(m-1,B)]
    Q=list(zip([C]+list(p),list(p)+[D]))[j::2]
    adj=defaultdict(list)
    for u,v in R+Q+[(m,X)]:adj[u].append(v);adj[v].append(u)
    seen=set();cyc=[];paths={}
    for a in range(m+6):
        if a in seen or not adj[a]:continue
        q=[a];seen.add(a);vs=[]
        while q:
            u=q.pop();vs.append(u)
            for v in adj[u]:
                if v not in seen:seen.add(v);q.append(v)
        term=[v for v in vs if v>m]
        if term:
            assert len(term)==2
            paths[frozenset(v-m-1 for v in term)]=set(v for v in vs if v<=m)
        else:cyc.append(set(vs))
    return paths,cyc

def all_components(g,c,a,b):
    # Independent literal path/cycle enumeration, including closed components.
    seen=set()
    for e in range(len(g.edges)):
        if e in seen or c[e] not in (a,b):continue
        seen.add(e);q=[e];comp=[]
        while q:
            f=q.pop();comp.append(f)
            for v in g.edges[f]:
                for h in g.incid[v]:
                    if h not in seen and c[h] in (a,b):seen.add(h);q.append(h)
        yield comp

def literal(m,p,W):
    from pentagon_kempe_agent102 import Exterior
    g=Exterior(m,p);c=g.initial(0)
    Q=list(all_components(g,c,0,1))
    parallel={}
    for es in g.layers:
        for a,b in es:parallel[a]=b;parallel[b]=a
    z=list(c)
    for q in Q:
        if g.x in q:
            r=[parallel[e] if c[e]==1 else e for e in q]
            for e in r:z[e]=2-z[e]
        else:
            labels={j for j,e in enumerate(g.spokes) if e in q}
            if labels and not labels<=W:
                assert not labels&W
                for e in q:z[e]=1-z[e]
    assert g.valid(z)
    for q in g.paths(z,0,3):
        leafs={u-g.internal for e in q for u in g.edges[e] if u>=g.internal}
        if not (leafs&set(range(4)) and leafs&set(range(4,8))):continue
        f=g.switch(z,0,3,q)
        assert g.valid(f)
        cs=g.classes(f)
        g.check_classes(cs)
        return cs
    return None

if __name__=='__main__':
    for k in range(1,9):
        f=balanced(AND,['x'+str(j) for j in range(k)])
        N,k2=check_formula(f);assert k2==k
        if k&(k-1)==0:assert N==6*k*k-4*k
        print('AND',k,N,k2,flush=True)
    rng=random.Random(102)
    for t in range(200):
        fs=[str(rng.randrange(5)) for _ in range(8)]
        while len(fs)>1:
            rng.shuffle(fs);a,b=fs.pop(),fs.pop();fs.append(rng.choice((OR,XOR,AND))(a,b))
        check_formula(fs[0])
    print('200 arbitrary formula truth tables PASS')
    examples=[[(1,2,3),(-1,-2,-3)],[(1,),(-1,)],[(1,2),(-1,2),(1,-2),(-1,-2)],[(1,-2,3),(-1,2,-3),(1,2,-3)]]
    for clauses in examples:
        f=cnf_formula(clauses);R,B,M=Compiler().compile(f)
        vs=sorted(M);yes=False
        for bits in product((False,True),repeat=len(vs)):
            a=dict(zip(vs,bits));q=eval_literal(R,B,M,a)
            expected=a['@selector'] and all(any(a[str(abs(x))]==(x>0) for x in cl) for cl in clauses)
            assert (q=='Y')==expected and q!='X'
            yes|=expected
        print('CNF',clauses,'labels',len(R),'vars',len(M),'satisfiable',yes,flush=True)
    rng=random.Random(102)
    for i in range(50):
        vs=[str(rng.randrange(4)) for _ in range(5)]
        while len(vs)>1:
            a,b=vs.pop(),vs.pop();vs.insert(0,rng.choice((OR,XOR,AND))(a,b))
        f=vs[0];R,B,M=Compiler().compile(f);m,p,ren=embed(R,B)
        P,C=phase_components(m,p,0)
        assert frozenset((2,4)) in P and frozenset((0,1)) in P
        P1,C1=phase_components(m,p,1)
        assert frozenset((1,4)) in P1 and frozenset((0,3)) in P1
        assert {frozenset(c) for c in C}=={frozenset(ren[u] for u in c) for c in M.values()}
        for bits in product((False,True),repeat=len(M)):
            a=dict(zip(sorted(M),bits));W={ren[u] for v in M if a[v] for u in M[v]}
            assert bool(literal(m,p,W))==value(f,a)
    print('50 formula gadgets: phase endpoint pairings, exact exterior switches and literal odd-gap witnesses PASS')

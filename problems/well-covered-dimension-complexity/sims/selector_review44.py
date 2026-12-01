from itertools import combinations, product
from math import gcd

class Graph:
    def __init__(self): self.a=[]
    def vertex(self):
        n=len(self.a); self.a.append(0); return n
    def edge(self,u,v):
        assert u!=v
        self.a[u]|=1<<v; self.a[v]|=1<<u
    def clique(self,vs):
        for u,v in combinations(vs,2): self.edge(u,v)
    def cycle8(self):
        v=[self.vertex() for _ in range(8)]
        for i in range(8):self.edge(v[i],v[(i+1)%8])
        return v
    def universal(self):
        u=self.vertex()
        for v in range(u):self.edge(u,v)
        return u

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

# Independent dominating-set search. Branch on a currently undominated
# vertex, selecting the first chosen member of its closed neighbourhood.
# Earlier candidates are excluded in subsequent branches, so no duplicates.
def mis(g):
    n=len(g.a); allmask=(1<<n)-1
    cl=[a|(1<<i) for i,a in enumerate(g.a)]
    def search(av,dom,S):
        if dom==allmask:
            yield S;return
        opts=min((cl[u]&av for u in bits(allmask^dom)),key=int.bit_count)
        while opts:
            bit=opts&-opts; opts^=bit; v=bit.bit_length()-1
            yield from search(av&~cl[v],dom|cl[v],S|bit)
            av^=bit
    yield from search(allmask,0,0)

class Rank:
    def __init__(self,n,p):self.n=n;self.p=p;self.rows={}
    def add(self,r):
        p=self.p
        r=list(r)
        if p:r=[x%p for x in r]
        for i in range(self.n):
            if not r[i]:continue
            if i not in self.rows:
                if p:r=[x*pow(r[i],-1,p)%p for x in r]
                else:
                    d=gcd(*r);r=[x//d for x in r]
                    if r[i]<0:r=[-x for x in r]
                self.rows[i]=r;return
            v=self.rows[i];x=r[i]
            if p:r=[(a-x*b)%p for a,b in zip(r,v)]
            else:
                y=v[i];d=gcd(x,y);r=[(y//d)*a-(x//d)*b for a,b in zip(r,v)]
                d=gcd(*r)
                if d:r=[a//d for a in r]

def check(g,gens_by_p,fields=(0,2,3,5,7)):
    n=len(g.a); rows={p:Rank(n,p) for p in fields};first=None;cnt=0
    for s in mis(g):
        cnt+=1
        if first is None:
            first=s
            targets={p:[sum(v[i] for i in bits(s)) for v in gens_by_p[p]] for p in fields}
        else:
            r=[((s>>i)&1)-((first>>i)&1) for i in range(n)]
            for p in fields:
                if len(rows[p].rows)<n-len(gens_by_p[p]):rows[p].add(r)
            for p in fields:
                for v,t in zip(gens_by_p[p],targets[p]):
                    diff=sum(v[i] for i in bits(s))-t
                    assert diff==0 if p==0 else diff%p==0
    assert first is not None
    for p in fields:assert len(rows[p].rows)==n-len(gens_by_p[p]),(p,len(rows[p].rows),n,len(gens_by_p[p]))
    return cnt

def selector(g):
    h=Graph();h.a=g.a[:]
    for _ in range(2):h.edge(h.vertex(),h.vertex())
    t=len(h.a);sizes=[s.bit_count() for s in mis(h)];delta=gcd(*(s-sizes[0] for s in sizes));
    aa=[h.vertex() for _ in range(t)];h.clique(aa);b=h.vertex()
    for i,a in enumerate(aa):
        for j in range(t):
            if i!=j:h.edge(a,j)
        h.edge(i,b)
    gen=[1]*t+[sizes[0]-1]*t+[1]
    fields=(0,2,3,5,7)
    return h,{p:([gen] if (delta==0 if p==0 else delta%p==0) else []) for p in fields}

def satisfiable(formula):
    n=max([abs(lit) for c in formula for lit in c]+[0]);
    return any(all(any(bool((x>>(abs(l)-1))&1)==(l>0) for l in c) for c in formula) for x in range(1<<n))

def gate_graph(formulas,universal=False):
    g=Graph();blocks=[];clause_groups=[];gates=[];ts=[];aux=[];parts=[[],[],[],[]]
    # Formula variables are normalized to 1..n; each test has at least one clause.
    for f in formulas:
        assert f
        n=max([abs(l) for c in f for l in c]+[0]);v=[]
        for _ in range(n):
            cyc=g.cycle8();v.append(cyc[:2]);parts[0]+=cyc[::2];parts[1]+=cyc[1::2]
        blocks.append(v)
        cyc=g.cycle8();aux.append(cyc[0]);parts[0]+=cyc[::2];parts[1]+=cyc[1::2]
        gates.append(g.vertex());parts[0].append(gates[-1]);ts.append(g.vertex());parts[3].append(ts[-1]);g.edge(gates[-1],ts[-1]);g.edge(ts[-1],aux[-1])
        cs=[g.vertex() for c in f];clause_groups.append(cs);parts[2]+=cs
        for c,ls in zip(cs,f):
            for l in set(ls):g.edge(c,v[abs(l)-1][int(l>0)])
    c0=g.vertex();parts[2].append(c0);g.clique(parts[2]);g.clique(ts)
    for i,cs in enumerate(clause_groups):
        g.edge(c0,gates[i]);g.edge(c0,ts[i])
        for c in cs:
            g.edge(c,gates[i]);
            for j,t in enumerate(ts):
                if i!=j:g.edge(c,t)
    if universal:parts[2].append(g.universal())
    assert sorted(sum(parts,[]))==list(range(len(g.a)))
    for j,p in enumerate(parts):
        for u,v in combinations(p,2):assert bool(g.a[u]>>v&1)==(j>=2)
    generators=[]
    for i,f in enumerate(formulas):
        if satisfiable(f):continue
        w=[0]*len(g.a);w[gates[i]]=w[c0]=1
        for c in clause_groups[i]:w[c]=1
        if universal:w[-1]=1
        generators.append(w)
    return g,{p:generators for p in (0,2,3,5,7)}

if __name__=='__main__':
    ncases=total=0
    for n in range(5):
        es=list(combinations(range(n),2))
        for m in range(1<<len(es)):
            g=Graph()
            for i in range(n):g.vertex()
            for i,(u,v) in enumerate(es):
                if m>>i&1:g.edge(u,v)
            h,gens=selector(g);total+=check(h,gens);ncases+=1
    print('selector',ncases,'graphs',total,'MIS, Q/F2/F3/F5/F7',flush=True)
    forms=[((),),((1,),),((1,),(-1,)),((1,-1),),((1,2),(-1,),(-2,))]
    tests=[(f,) for f in forms]+list(product(forms[:3],repeat=2))+[(((),),((),),((1,),)),(((),),((),),((),))]
    for i,fs in enumerate(tests):
        g,gens=gate_graph(fs,universal=i%2==0)
        nmis=check(g,gens);print('gate',i,'n',len(g.a),'d',len(gens[0]),'MIS',nmis,flush=True)
    print('PASS',len(tests),'gate graphs')

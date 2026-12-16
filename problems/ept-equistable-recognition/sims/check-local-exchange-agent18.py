"""Polynomial represented-EPT triangle recognition, with exact finite regression."""
import itertools,random,networkx as nx,time

class Model:
    def __init__(self,T,paths):
        self.T=T.copy();self.pairs=list(paths)
        self.edges=[tuple(e) for e in T.edges()]
        idx={frozenset(e):i for i,e in enumerate(self.edges)}
        pth=[nx.shortest_path(T,u,v) for u,v in paths]
        pm=[sum(1<<idx[frozenset(e)] for e in zip(p,p[1:])) for p in pth]
        K=[sum(1<<i for i,p in enumerate(pm) if p>>j&1) for j in range(len(self.edges))]
        keep=[i for i,k in enumerate(K) if k and not any(k&l==k and (k!=l or i>j) for j,l in enumerate(K) if i!=j)]
        mask=sum(1<<i for i in keep)
        parent={v:v for v in T}
        def root(v):
            while parent[v]!=v:v=parent[v]
            return v
        for i,(u,v) in enumerate(self.edges):
            if i not in keep:parent[root(u)]=root(v)
        self.edges=[(root(self.edges[i][0]),root(self.edges[i][1])) for i in keep]
        self.T=nx.Graph();self.T.add_nodes_from(set(root(v) for v in T));self.T.add_edges_from(self.edges)
        self.pm=[sum(1<<j for j,i in enumerate(keep) if p>>i&1) for p in pm if p&mask]
        self.n=len(self.pm);self.m=len(keep);self.all=(1<<self.m)-1
        self.K=[tuple(i for i,p in enumerate(self.pm) if p>>j&1) for j in range(self.m)]
        self.D=[sum(1<<j for j,k in enumerate(self.K) if all(p&self.pm[i] for i in k)) for p in self.pm]
        self.spokes={v:[] for v in self.T};self.inc={v:{} for v in self.T};self.local={v:[] for v in self.T}
        for j,(u,v) in enumerate(self.edges):self.spokes[u].append(j);self.spokes[v].append(j);self.inc[u][j]=v;self.inc[v][j]=u
        self.bridge={}
        for v in self.T:
            for i,p in enumerate(self.pm):
                s=tuple(j for j in self.spokes[v] if p>>j&1)
                if s:self.local[v].append((i,s[0],s[1] if len(s)==2 else self.m+i))
            for f in self.spokes[v]:
                ss=[tuple(j for j in self.spokes[v] if j!=f and self.pm[i]>>j&1) for i in self.K[f]]
                if ss and all(len(s)==1 for s in ss):
                    ns=set(s[0] for s in ss)
                    if len(ns)==2:self.bridge[v,f]=tuple(sorted(ns))
        for i,p in enumerate(self.pm):
            d=p
            for (v,f),(a,b) in self.bridge.items():
                if p>>a&1 and p>>b&1:d|=1<<f
            assert d==self.D[i],(T,paths,p,d,self.D[i])
        self.root=next(iter(self.T));self.par={self.root:None};self.children={v:[] for v in self.T};self.order=[self.root]
        for v in self.order:
            for f in self.spokes[v]:
                u=self.inc[v][f]
                if u not in self.par:self.par[u]=f;self.children[v].append((f,u));self.order.append(u)
        self.calls=0

    def oracle(self,required=None,allowed=None,force=(),forbid=()):
        """Packing with given domination requirements. Polynomial matching DP."""
        self.calls+=1
        if required is None:required=self.all
        if allowed is None:allowed=set(range(self.n))
        else:allowed=set(allowed)
        allowed.difference_update(forbid);force=set(force)
        if not force<=allowed:return False
        used=0
        for i in force:
            if used&self.pm[i]:return False
            used|=self.pm[i]
        DP={}
        for v in reversed(self.order):
            e=self.par[v];base=[]
            for i,a,b in self.local[v]:
                if i not in allowed:continue
                if any(f in (a,b) and not DP[u].get(i,False) for f,u in self.children[v]):continue
                base.append((i,a,b))
            mandatory=[]
            for f,u in self.children[v]:
                U,C=DP[u]['U'],DP[u]['C']
                if not U:mandatory.append(('v',f))
                elif required>>f&1 and not C:
                    if (v,f) in self.bridge:
                        a,b=self.bridge[v,f];mandatory.append(('t',frozenset((f,a,b))))
                    else:mandatory.append(('v',f))
            def hit(a,b,req):
                t,s=req
                return (a==s or b==s) if t=='v' else ({a,b}<=s if t=='t' else {a,b}==s)
            def local_test(state):
                cand=base; req=list(mandatory);forced=[]
                if state in ('U','C'):
                    cand=[(i,a,b) for i,a,b in cand if e not in (a,b)]
                    if state=='C':
                        if (v,e) not in self.bridge:return False
                        req.append(('e',set(self.bridge[v,e])))
                fids={i for i,a,b in self.local[v] if i in force}
                if isinstance(state,int):fids.add(state)
                for i in fids:
                    opt=[z for z in cand if z[0]==i]
                    if not opt:return False
                    forced.append(opt[0])
                ends=set()
                for i,a,b in forced:
                    if a in ends or b in ends:return False
                    ends.update((a,b));req=[z for z in req if not hit(a,b,z)]
                if not req:return True
                G=nx.Graph()
                for i,a,b in cand:
                    if a in ends or b in ends:continue
                    w=sum(hit(a,b,z) for z in req)
                    if w:G.add_edge(a,b,weight=w)
                M=nx.max_weight_matching(G)
                return sum(G[a][b]['weight'] for a,b in M)==len(req)
            if e is None:return local_test(None)
            DP[v]={state:local_test(state) for state in ('U','C',*self.K[e])}
        raise AssertionError

    def algorithm(self,oracle=None):
        if oracle is None:oracle=self.oracle
        if not oracle():return False
        for q,Q in enumerate(self.pm):
            qedges=[i for i in range(self.m) if Q>>i&1]
            qverts=set(v for i in qedges for v in self.edges[i])
            for x in qverts:
                incident=[f for f in self.spokes[x] if Q>>f&1]
                stack=[x];seen={x};region=0
                for v in stack:
                    for f in self.spokes[v]:
                        if Q>>f&1:continue
                        region|=1<<f;u=self.inc[v][f]
                        if u not in seen:seen.add(u);stack.append(u)
                for states in itertools.product(*[(-1,*self.K[f]) for f in incident]):
                    force=set(s for s in states if s>=0)
                    forbid=set(i for f,s in zip(incident,states) if s==-1 for i in self.K[f])
                    if not oracle(force=force,forbid=forbid):continue
                    C=0;body=0
                    for p in force:C|=self.D[p];body|=self.pm[p]
                    C&=region;body&=region
                    if not C:continue
                    V={x}|{v for i in range(self.m) if body>>i&1 for v in self.edges[i]}
                    W=body
                    for f in range(self.m):
                        if not ((C&~body)>>f&1):continue
                        a,b=self.edges[f];assert (a in V) != (b in V)
                        z=b if a in V else a
                        pair=self.bridge.get((z,f))
                        forbid_extra=set()
                        if pair is not None:
                            g,h=pair;forbid_extra={i for i,p in enumerate(self.pm) if p>>g&1 and p>>h&1}
                        if oracle(force=force,forbid=forbid|forbid_extra):W|=1<<f
                    W&=~self.D[q]
                    if not W:continue
                    allowed={i for i,p in enumerate(self.pm) if p&~C==0}
                    if not oracle(required=W,allowed=allowed):return False
        return True

    def maximal(self):
        P=self.pm;n=len(P); D=[sum(1<<j for j,y in enumerate(P) if not x&y) for x in P]
        def bk(R,C,X):
            if not (C|X):yield R;return
            u=max((i for i in range(n) if (C|X)>>i&1),key=lambda i:(D[i]&C).bit_count())
            cand=C&~D[u]
            while cand:
                b=cand&-cand;i=b.bit_length()-1
                yield from bk(R|b,C&D[i],X&D[i]);C^=b;X|=b;cand^=b
        yield from bk(0,(1<<n)-1,0)

    def brute(self):
        for S in self.maximal():
            for i,p in enumerate(self.pm):
                if S>>i&1:continue
                for j,q in enumerate(self.pm[:i]):
                    if S>>j&1 or not p&q:continue
                    if not any(S>>k&1 and p&r and q&r for k,r in enumerate(self.pm)):return False
        return True

    def brute_oracle(self,required=None,allowed=None,force=(),forbid=()):
        if required is None:required=self.all
        if allowed is None:allowed=set(range(self.n))
        allowed=set(allowed)-set(forbid);force=set(force)
        if not force<=allowed:return False
        used=0;cov=0
        for i in force:
            if used&self.pm[i]:return False
            used|=self.pm[i];cov|=self.D[i]
        todo=sorted(allowed-force)
        def rec(k,used,cov):
            if cov&required==required:return True
            if k==len(todo):return False
            i=todo[k]
            return (not used&self.pm[i] and rec(k+1,used|self.pm[i],cov|self.D[i])) or rec(k+1,used,cov)
        return rec(0,used,cov)

def test(ncases=200,nmax=9):
    rng=random.Random(18);num=0;yes=0;oracles=0;start=time.time()
    for n in range(2,nmax+1):
        for t in range(ncases):
            T=nx.random_labeled_tree(n,seed=rng.randrange(2**32));pairs=list(itertools.combinations(T,2));pairs=rng.sample(pairs,rng.randrange(min(18,len(pairs))+1))
            M=Model(T,pairs);a=M.algorithm();b=M.brute();num+=1;yes+=b;oracles+=M.calls
            assert a==b,(list(T.edges()),pairs,a,b,M.algorithm(M.brute_oracle))
            if t<15:
                for z in range(10):
                    req=rng.randrange(1<<M.m);allowed={i for i in range(M.n) if rng.random()<.7};force={i for i in allowed if rng.random()<.15}
                    assert M.oracle(req,allowed,force)==M.brute_oracle(req,allowed,force),(list(T.edges()),pairs,req,allowed,force)
        print('pass',n,num,'yes',yes,'oracles',oracles,'sec',time.time()-start,flush=True)
    print('PASS',num,yes,oracles)
if __name__=='__main__':test()

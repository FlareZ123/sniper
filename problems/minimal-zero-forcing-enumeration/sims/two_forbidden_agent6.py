"""Replay diagnostics for two-forbidden-vertex constrained minimum zero forcing."""
import itertools,random,networkx as nx,time,collections
def normalize_split(phi):
    out=[]; occ=collections.defaultdict(list)
    for cl in phi:
        c=tuple(dict.fromkeys(cl))
        if not c: return [(1,),(-1,)]
        if any(-l in c for l in c): continue
        out.append(list(c))
    if not out:return [(1,)]
    for j,c in enumerate(out):
        for i,l in enumerate(c):occ[abs(l)].append((j,i,l>0))
    nextv=0; extra=[]
    for v in sorted(occ):
        inds=[]
        for j,i,sgn in occ[v]:
            nextv+=1;inds.append(nextv);out[j][i]=nextv if sgn else -nextv
        if len(inds)>1:extra += [(-a,b) for a,b in zip(inds,inds[1:]+inds[:1])]
    return [tuple(c) for c in out]+extra

def make_matrix(phi):
    v=max(abs(l) for c in phi for l in c)
    assert set(abs(l) for c in phi for l in c)==set(range(1,v+1))
    m=len(phi); blocks={}; rows=[]
    def port(k):
        a=(k,len(blocks.setdefault(k,[])));blocks[k].append(a);return a
    def add(*ps):
        assert len(ps)>=2 and len(set(ps))==len(ps);rows.append(tuple(ps))
    tree={}
    pool=list(range(m));nextid=m
    while len(pool)>1:
        a,b=pool[:2];pool=pool[2:]
        tree[nextid]=(a,b);pool.append(nextid);nextid+=1
    root=pool[0]
    E="E"; N="N"; A=lambda j:("X",j); L=lambda l:("L",l)
    e1,e2=port(E),port(E);neg=port(N)
    add(e1,e2)
    add(e1,neg,port(A(root)))
    add(port(A(root)),e1,e2)
    for par,(c,d) in tree.items():
        for ch in [c,d]:add(port(A(ch)),port(A(par)),port(A(par)))
        add(port(A(par)),port(A(c)),port(A(d)))
    for i in range(1,v+1):
        ps=[port(L(i)),port(L(-i))]
        ps += [port(A(j)) for j,c in enumerate(phi) if i in map(abs,c)]
        add(*ps)
    for j,c in enumerate(phi):
        for l in c:add(port(A(j)),port(L(l)),port(L(l)))
    for k,a in blocks.items():
        if k in [E,N]:continue
        if k[0]=="L" and len(a)==1:continue
        while len(a)<3:port(k)
        for x,y in zip(a,a[1:]+a[:1]):add(x,y)
    col={x:i for i,x in enumerate(x for a in blocks.values() for x in a)}
    arows=[{col[x] for x in r} for r in rows]
    bsets={k:{col[x] for x in vs} for k,vs in blocks.items()}
    parents={ch:par for par,chs in tree.items() for ch in chs}
    U=[bsets[L(i)]|bsets[L(-i)] for i in range(1,v+1)]+[bsets[E]|bsets[N]]
    Y=[]
    for j,c in enumerate(phi):
        ys=bsets[E].copy()
        p=j
        while True:
            ys|=bsets[A(p)]
            if p==root:break
            p=parents[p]
        for l in c:ys|=bsets[L(l)]
        Y.append(ys)
    return arows,bsets,U,Y,root,v

def lazy(rows,n,seed):
    s=set(seed);steps=[]
    while True:
        moved=False
        for i,r in enumerate(rows):
            w=r-s
            if len(w)==1:
                x=next(iter(w));s.add(x);steps.append((i,x));moved=True
        if not moved:return s,steps

def transpose(rows,n):
    t=[set() for _ in range(n)]
    for j,r in enumerate(rows):
        for i in r:t[i].add(j)
    return t

def mkgraph(rows,n):
    R=len(rows);g=nx.Graph()
    g.add_nodes_from(range(n+2*R))
    for j,r in enumerate(rows):
        for i in r:
            g.add_edge(i,n+2*j);g.add_edge(i,n+2*j+1)
    return g

def graph_seed(C,T,n,R):
    return sum(1<<i for i in C)|sum(1<<(n+2*j) for j in range(R))|sum(1<<(n+2*j+1) for j in T)

def nbmask(g):
    g=nx.convert_node_labels_to_integers(g,ordering="sorted")
    return [sum(1<<j for j in g[i]) for i in range(len(g))]

def zclosure(a,s):
    while True:
        t=s
        for i,m in enumerate(a):
            if s>>i&1:
                w=m&~s
                if w and w&(w-1)==0:t|=w
        if t==s:return s
        s=t

def verify_matrix(phi,check_clutter=True):
    rows,b,U,Y,root,v=make_matrix(phi);n=sum(map(len,b.values()));R=len(rows)
    assert all(len(r)<=5 for r in rows)
    t=transpose(rows,n);assert max(map(len,t))<=3
    targets=U+Y
    for s in targets:assert s and all(len(r&s)!=1 for r in rows)
    assert all(not x<=y for i,x in enumerate(targets) for j,y in enumerate(targets) if i!=j)
    B=set(range(n))-b["E"]
    known={min(b[("L",i)]) for i in range(1,v+1)}|{min(b["E"])}
    cl,steps=lazy(rows,n,known);assert len(cl)==n and len(steps)==n-v-1
    used={j for j,i in steps};T=set(range(R))-used
    assert len(lazy(t,R,T)[0])==R
    assert len(lazy(rows,n,B)[0])==n
    g=mkgraph(rows,n);a=nbmask(g);full=(1<<len(g))-1
    assert nx.is_biconnected(g) and max(dict(g.degree()).values())<=6 and min(dict(g.degree()).values())==2
    assert zclosure(a,graph_seed(known,T,n,R))==full
    assert zclosure(a,graph_seed(B,set(range(R)),n,R))==full
    sat=False;checks=0
    for vals in itertools.product([-1,1],repeat=v):
        true={i*vals[i-1] for i in range(1,v+1)}
        expected=all(any(l in true for l in c) for c in phi);sat|=expected
        s={min(b[("L",l)]) for l in true}|{min(b["N"])}
        assert (len(lazy(rows,n,s)[0])==n)==expected
        assert (zclosure(a,graph_seed(s,T,n,R))==full)==expected
        s.add(min(b[("X",root)]));assert len(lazy(rows,n,s)[0])==n
        assert zclosure(a,graph_seed(s,T,n,R))==full
        checks+=1
    num=0
    if check_clutter:
        bs=list(b.values());assert len(bs)<=20
        ix={c:i for i,s in enumerate(bs) for c in s}
        row_masks=[[(i,sum(1 for c in r if ix[c]==i)) for i in set(ix[c] for c in r)] for r in rows]
        goal=[sum(1<<i for i,s in enumerate(bs) if s<=x) for x in targets]
        for m in range(1,1<<len(bs)):
            if any(m&k==k for k in goal):continue
            assert any(sum(w for i,w in rr if m>>i&1)==1 for rr in row_masks)
            num+=1
    return sat,checks,num,n,R

def subdiv_matrix(rows,n,blocks,depth=1):
    R=len(rows);h=nx.Graph()
    h.add_nodes_from(range(n+R))
    h.add_edges_from((i,n+j) for j,r in enumerate(rows) for i in r)
    bridges={frozenset(e) for e in nx.bridges(h)}
    rs=[r.copy() for r in rows];bs={k:a.copy() for k,a in blocks.items()}
    keys={c:k for k,a in blocks.items() for c in a};new=n
    for j,r in enumerate(rows):
        for c in r:
            if c in blocks["E"] or frozenset((c,n+j)) in bridges:continue
            pp=list(range(new,new+depth));new+=depth
            rs[j].remove(c);rs[j].add(pp[-1])
            rs.extend({x,y} for x,y in zip([c]+pp,pp))
            bs[keys[c]].update(pp)
    assert bs["E"]==blocks["E"]
    return rs,bs,new,h,bridges

def check_expansion(phi,depth):
    rows,b,U,Y,root,v=make_matrix(phi);n=sum(map(len,b.values()))
    rs,bs,nn,h,bridges=subdiv_matrix(rows,n,b,depth)
    rr=len(rs);g=mkgraph(rs,nn)
    assert nx.is_biconnected(g)
    assert min(dict(g.degree()).values())==2 and max(dict(g.degree()).values())<=6
    assert max(nx.core_number(g).values())==2
    tr=transpose(rs,nn)
    s={min(bs[("L",i)]) for i in range(1,v+1)}|{min(bs["E"])}
    cl,steps=lazy(rs,nn,s);assert len(cl)==nn
    T=set(range(rr))-{j for j,i in steps};assert len(T)==rr-nn+v+1
    assert len(lazy(tr,rr,T)[0])==rr
    a=nbmask(g);full=(1<<len(g))-1
    assert zclosure(a,graph_seed(s,T,nn,rr))==full
    B=set(range(nn))-bs["E"];assert zclosure(a,graph_seed(B,set(range(rr)),nn,rr))==full
    checks=0
    for vals in itertools.product([-1,1],repeat=v):
        true={i*vals[i-1] for i in range(1,v+1)};sat=all(any(l in true for l in c) for c in phi)
        s={min(bs[("L",l)]) for l in true}|{min(bs["N"])}
        assert (zclosure(a,graph_seed(s,T,nn,rr))==full)==sat
        s.add(min(bs[("X",root)]));assert zclosure(a,graph_seed(s,T,nn,rr))==full
        checks+=1
    return checks,len(g)

if __name__=="__main__":
    rng=random.Random(6320);tests=[]
    for _ in range(100):
        v=rng.randint(1,3);m=rng.randint(1,3);phi=[]
        for j in range(m):
            cl=rng.sample(range(1,v+1),rng.randint(1,v));phi.append(tuple(l*rng.choice([-1,1]) for l in cl))
        used=sorted({abs(l) for c in phi for l in c});mp={x:i+1 for i,x in enumerate(used)}
        phi=[tuple(mp[abs(l)]*(1 if l>0 else -1) for l in c) for c in phi]
        tests.append(phi)
    start=time.time();sats=checks=nodes=0;counts=[]
    for f in tests:
        sat,chk,num,n,R=verify_matrix(f);sats+=sat;checks+=chk;nodes+=num
    for f in tests[:20]:counts.append(check_expansion(f,2))
    print("formulas",len(tests),"sat",sats,"assignment",checks,"noncandidate block masks",nodes,"expansion",len(counts),sum(c for c,n in counts),sum(n for c,n in counts),"time",time.time()-start)
    assert (sats,checks,nodes)==(79,378,43852)
    assert (len(counts),sum(c for c,n in counts),sum(n for c,n in counts))==(20,74,11397)

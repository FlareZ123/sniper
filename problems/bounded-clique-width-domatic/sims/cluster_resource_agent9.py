"""Weighted cluster-resource palettes for clique-width three (Agent 9).
Dependencies: independent_resource_agent9.py, clique_resource_agent9.py.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
try:
    from independent_resource_agent9 import Expr, palette_paths
    from clique_resource_agent9 import pure_palette
except ImportError:
    from test import Expr, palette_paths
    from clique_weighted import pure_palette


def local_clique_colors(E,root,weights,p):
    """The weighted clique-resource construction, returning the coloring."""
    def dfs(n):
        if not E.nodes[n].children:return list(E.nodes[n].labels)
        return [v for k in E.nodes[n].children for v in dfs(k)]
    order=[(v,i) for v in dfs(root) for i in range(weights.get(v,0))]
    if len(order)<2*p:return {x:j%p for j,x in enumerate(order)}
    ends=set(order[:p]+order[-p:]);pos=defaultdict(list)
    for x in order:
        if x not in ends:pos[x[0]].append(x)
    raw,_,_=pure_palette(E,root,{v:len(L) for v,L in pos.items()},p)
    col={pos[v][i]:c for (v,i),c in raw.items()}
    for j,x in enumerate(order[:p]):col[x]=j
    for j,x in enumerate(order[-p:]):col[x]=j
    return col


def cluster_palette(E,root,weights,q):
    N=E.nodes;R={v for v,w in weights.items() if w>0};V=set(N[root].labels)
    if not R:return {},Counter()
    if q==1:return {(v,i):0 for v in R for i in range(weights[v])},Counter()
    nei=defaultdict(set)
    for u,v in N[root].edges:nei[u].add(v);nei[v].add(u)
    comp={}
    for v in R:
        if v in comp:continue
        C=(nei[v]&R)|{v}
        assert all((nei[u]&R)|{u}==C for u in C), (v,C)
        for u in C:comp[u]=min(C)
    copies={v:[(v,i) for i in range(weights[v])] for v in R}
    def size(A):return sum(weights[v] for v in A)
    def hom(A):return bool(A) and len({comp[v] for v in A})==1
    def het(A):return bool(A) and not hom(A)
    def batchcopies(A):return [x for v in sorted(A) for x in copies[v]]
    L=[{i:frozenset(v for v,l in n.labels.items() if l==i and v in R) for i in range(3)} for n in N]
    region=[any(het(A) and size(A)>=q for A in D.values()) for D in L]
    assert all(not region[i] or n.parent is None or region[n.parent] for i,n in enumerate(N))
    H={A for D in L for A in D.values() if hom(A)}
    atoms=[A for A in H if not any(A<B for B in H)]
    atom={v:A for A in atoms for v in A}
    assert len(atom)==len(R) and sum(map(len,atoms))==len(R)
    for D in L:
        for A in D.values():
            if het(A):assert all(atom[v]<=A for v in A)
    depth={};anc={};sub={}
    def traverse(k,chain):
        depth[k]=len(chain);anc[k]=set(chain+[k]);sub[k]={k}
        for j in N[k].children:
            traverse(j,chain+[k]);sub[k]|=sub[j]
    traverse(root,[])
    supports=defaultdict(set)
    for k,D in enumerate(L):
        if region[k]:
            for A in D.values():
                if hom(A):supports[atom[next(iter(A))]].add(k)
    types={}
    for A in sorted(atoms,key=lambda A:min((depth[k] for k in supports[A]),default=10**9)):
        used={types[B] for B in types if supports[A]&supports[B]}
        assert len(used)<2
        types[A]=min({0,1}-used)
    used_big={};marks=set();markkind=defaultdict(set)
    for k,n in enumerate(N):
        if not region[k]:continue
        D=L[k]
        if n.join:
            a,b=n.join;A,B=D[a],D[b]
            if A and B:
                assert hom(A) and hom(B) and comp[next(iter(A))]==comp[next(iter(B))]
                marks.add(k);markkind[k].add('rr')
            else:
                if B:a,b=b,a;A,B=B,A
                if A and any(l==b for l in n.labels.values()):
                    if size(A)<q:marks.add(k);markkind[k].add('pure')
                    elif het(A) and all(size(atom[v])<q for v in A):used_big[A]=k
        if len(n.children)==1 and n.join is None:
            j=n.children[0];old=L[j]
            for A in D.values():
                parts=[B for B in old.values() if B and B<=A]
                if hom(A) and len(parts)==2:
                    assert region[j]
                    marks.add(j);markkind[j].add('merge')
    minimal=[A for A in used_big if not any(B<A for B in used_big)]
    assert all(not A&B for A,B in combinations(minimal,2))
    reserved={};groups=[]
    for A in minimal:
        group=[]
        for B in sorted({atom[v] for v in A},key=min):
            group+=batchcopies(B)
            if len(group)>=q:break
        assert q<=len(group)<2*q
        groups.append((A,group))
        for j,x in enumerate(group):assert x not in reserved;reserved[x]=j%q
    blocks={}
    for v,k in E.leaves.items():
        while N[k].parent is not None and not region[N[k].parent]:k=N[k].parent
        assert not region[k]
        blocks[v]=k
    paths={};batch=defaultdict(list)
    for v in R:
        b=blocks[v];label=N[b].labels[v];ty=types[atom[v]]
        P={k for k in marks&anc[E.leaves[v]] if size(L[k][N[k].labels[v]])<q}
        for x in copies[v]:
            if x not in reserved:paths[x]=P;batch[b,label,ty].append(x)
    col=dict(reserved)
    for ty in (0,1):
        col.update(palette_paths(paths,[B for (b,l,t),B in batch.items() if t==ty],depth,anc,q))
    locals_cache={}
    for (b,l,ty),B in batch.items():
        assert all(paths[x]==paths[B[0]] for x in B)
        if not hom(L[b][l]):continue
        pal=sorted({col[x] for x in B});p=len(pal)
        if b not in locals_cache:
            G=Expr();mp={}
            for k in sorted(sub[b]):
                n=N[k];mp[k]=G.node(tuple(mp[j] for j in n.children),dict(n.labels),n.edges,n.join)
                if not n.children:G.leaves[next(iter(n.labels))]=mp[k]
            locals_cache[b]=(G,mp[b])
        G,k=locals_cache[b];pos=defaultdict(list)
        for x in B:pos[x[0]].append(x)
        raw=local_clique_colors(G,k,{v:len(X) for v,X in pos.items()},p)
        cnt=Counter(raw.values())
        for c in set(range(p))-set(cnt):
            y=next(y for y,d in raw.items() if cnt[d]>1)
            cnt[raw[y]]-=1;raw[y]=c;cnt[c]+=1
        for (v,j),c in raw.items():col[pos[v][j]]=pal[c]
        assert {col[x] for x in B}==set(pal)
    assert len(col)==sum(weights[v] for v in R)
    for k,D in enumerate(L):
        if not region[k]:continue
        for A in D.values():
            if hom(A):assert len({col[x] for x in batchcopies(A)})==min(q,size(A)), ('hom',k,A)
        if N[k].join:
            a,b=N[k].join
            if D[a] and any(l==b for l in N[k].labels.values()) and size(D[a])>=q:
                assert len({col[x] for x in batchcopies(D[a])})==q,('big',k,D[a])
            if D[b] and any(l==a for l in N[k].labels.values()) and size(D[b])>=q:
                assert len({col[x] for x in batchcopies(D[b])})==q,('big',k,D[b])
    stats=Counter(cases=1,marks=len(marks),reserves=len(groups),atoms=len(atoms),region=sum(region))
    for t in V:
        A=nei[t]&R;X=batchcopies(A);r=len({col[x] for x in X});m=len(X)
        if m>40*(q-1):stats['large']+=1;assert r==q
        if r==q:continue
        stats['missing']+=1
        assert m<=40*r,(t,m,r,q)
        if r:stats['worst_num']=max(stats['worst_num'],round(100*m/r))
        assert sum(bool(A&C) for C,_ in groups)<=3,('reserves',t,A)
        assert len([x for x in X if x in reserved])<=6*r
        local={x for x in X if x not in reserved and blocks[x[0]]==blocks[t]}
        assert len(local)<=27*r,('local',t,len(local),r)
        pure=set();opposite=set();same=set()
        for k in anc[E.leaves[t]]:
            if not region[k] or not N[k].join:continue
            a,b=N[k].join;l=N[k].labels[t]
            if l not in (a,b):continue
            A1=L[k][l];A2=L[k][b if l==a else a]
            if not A2:continue
            assert size(A2)<q
            ys=set(batchcopies(A2))-reserved.keys()
            if not A1:pure|=ys
            elif hom(A1):
                if atom[next(iter(A1))]==atom[next(iter(A2))]:same|=ys
                else:opposite|=ys
            else:raise AssertionError(('hetero target join',t,k))
        assert len(pure)<=2*r,('pure',t,len(pure),r)
        assert len(opposite)<=r,('opposite',t,len(opposite),r)
        assert len(same)<=4*r,('same',t,len(same),r)
        assert set(X)<=set(reserved)|local|pure|opposite|same
    return col,stats


def greedy_cluster(E,root,rng):
    vs=list(E.nodes[root].labels);rng.shuffle(vs);nei=defaultdict(set)
    for u,v in E.nodes[root].edges:nei[u].add(v);nei[v].add(u)
    Cs=[]
    for v in vs:
        hit=[C for C in Cs if C&nei[v]]
        if not hit:Cs.append({v})
        elif len(hit)==1 and hit[0]<=nei[v]:hit[0].add(v)
    return set().union(*Cs)


def structured(rng,n):
    E=Expr();R=set();root=None
    for _ in range(n):
        a=None
        for j in range(rng.randint(1,7)):
            v=E.leaf(0 if a is None else 1);R.add(next(iter(E.nodes[v].labels)))
            if a is None:a=v
            else:
                a=E.union(a,v);a=E.join(a,0,1);a=E.relabel(a,1,0)
        if root is not None:root=E.union(root,a)
        else:root=a
        for _ in range(rng.randint(0,3)):root=E.union(root,E.leaf(1))
        if rng.randrange(2):root=E.join(root,0,1)
        if rng.randrange(2):root=E.join(root,1,2)
        if rng.randrange(2):root=E.relabel(root,1,0)
        root=E.relabel(root,0,2);root=E.relabel(root,1,2)
    return E,root,R


def tests():
    rng=random.Random(9202612033);stats=Counter();worst=0
    for n in (10,20,40,80):
        for _ in range(24):
            E=Expr();root=E.gen(n,rng);R=greedy_cluster(E,root,rng)
            for weights in ({v:1 for v in R},{v:rng.randint(0,15) for v in R}):
                for q in (2,3,5,8,13):
                    _,s=cluster_palette(E,root,weights,q);worst=max(worst,s.pop('worst_num',0));stats.update(s)
        print('random',n,stats,'worst',worst,flush=True)
    for n in (3,6,12,24):
        for _ in range(20):
            E,root,R=structured(rng,n)
            for weights in ({v:1 for v in R},{v:rng.randint(0,15) for v in R}):
                for q in (2,3,5,8,13):
                    _,s=cluster_palette(E,root,weights,q);worst=max(worst,s.pop('worst_num',0));stats.update(s)
        print('structured',n,stats,'worst',worst,flush=True)
    print('PASS',dict(stats),'worst_ratio_x100',worst)

if __name__=='__main__':tests()

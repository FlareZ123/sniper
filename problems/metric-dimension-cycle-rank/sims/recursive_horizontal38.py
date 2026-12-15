#!/usr/bin/env python3
"""Agent38: recursive twin-class matching for horizontal-parent-rich fixed BFS rounding.
All graph distances, tree components, matching orientations, invariants, and
actual literal endpoint choices are checked with the standard library only.
"""
import collections, itertools, random, argparse

def bfs(adj,s):
    n=len(adj); d=[-1]*n; d[s]=0; q=[s]
    for u in q:
        for v in adj[u]:
            if d[v]<0:d[v]=d[u]+1;q.append(v)
    return d

def components(adj,V):
    seen=set();cs=[]
    for x in sorted(V):
        if x in seen:continue
        c=[x];seen.add(x)
        for u in c:
            for v in adj[u]:
                if v not in seen:seen.add(v);c.append(v)
        cs.append(sorted(c))
    return cs

def setup(n,E,r,b,par=None,rng=None):
    E={tuple(sorted(e)) for e in E}
    assert all(u!=v for u,v in E)
    adj=[set() for _ in range(n)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    D=[bfs(adj,i) for i in range(n)];h=D[r]
    if min(h)<0 or any(sum(h[w]==h[v]-1 for w in adj[v])<2 and not any(h[w]==h[v] for w in adj[v]) for v in range(n) if h[v]>=2):return None
    if par is None:par=[-1 if v==r else (rng.choice(sorted(w for w in adj[v] if h[w]==h[v]-1)) if rng else min(w for w in adj[v] if h[w]==h[v]-1)) for v in range(n)]
    assert all(v==r or par[v] in adj[v] and h[par[v]]==h[v]-1 for v in range(n))
    H=[set() for _ in range(n)]
    for u,v in E:
        if par[u]!=v and par[v]!=u:H[u].add(v);H[v].add(u)
    C=components(H,set(range(n))-{r});cid={v:j for j,c in enumerate(C) for v in c}
    free={j for j,c in enumerate(C) if b not in c and sum(len(H[v]) for v in c)==2*(len(c)-1)}
    return dict(n=n,E=E,r=r,b=b,par=par,h=h,D=D,adj=adj,H=H,C=C,cid=cid,free=free)

def verify(A,M):
    sig={};h=A['h'];D=A['D'];r=A['r']
    for v in range(A['n']):
        s=tuple(D[v][u]-h[v] for u in sorted(M))
        if s in sig:return sig[s],v
        sig[s]=v
    return None

def generate(rng,maxdepth=7,maxwidth=8,p=.3):
    layers=[[0],list(range(1,1+rng.randrange(2,maxwidth+1)))];n=len(layers[1])+1
    depth=rng.randrange(2,maxdepth+1)
    for j in range(2,depth+1):
        w=rng.randrange(2,maxwidth+1);layers.append(list(range(n,n+w)));n+=w
    E=set((0,v) for v in layers[1]);
    for j in range(1,len(layers)):
        for u,v in itertools.combinations(layers[j],2):
            if rng.random()<p:E.add((u,v))
        if j<2:continue
        for v in layers[j]:
            if rng.random()<.55:
                u=rng.choice(layers[j-1]);E.add((u,v))
                w=rng.choice([w for w in layers[j] if w!=v]);E.add(tuple(sorted((v,w))))
            else:
                for u in rng.sample(layers[j-1],rng.randrange(2,len(layers[j-1])+1)) if rng.random()<.3 else rng.sample(layers[j-1],2):E.add((u,v))
    return (n,E,0,rng.randrange(1,n)) if bicon(n,E) else None

def matching(nodes, types, anchored=()):
    """Connected multigraph blocks; choose all assignments except one root of each tree defect."""
    adj={a:[] for a in nodes};ends=[]
    for t, members in enumerate(types):
        cc=sorted(members);assert 1<=len(cc)<=2
        a,d=cc[0],cc[-1];ends.append((a,d));adj[a].append((d,t))
        if a!=d:adj[d].append((a,t))
    seen=set();blocks=[]
    for a in sorted(nodes):
        if a in seen:continue
        cc=[a];seen.add(a);ee=set()
        for u in cc:
            for v,t in adj[u]:
                ee.add(t)
                if v not in seen:seen.add(v);cc.append(v)
        anc=set(cc)&set(anchored)
        if not anc and len(ee)==len(cc)-1:
            blocks.append((cc,ee,None));continue
        ass={}
        if anc:
            q=[min(anc)];vis=set(q)
        else:
            # a spanning tree plus one surplus edge gives a unique cycle
            par={a:(None,None)};q=[a];tree=set()
            for u in q:
                for v,t in adj[u]:
                    if v not in par:par[v]=(u,t);tree.add(t);q.append(v)
            t=min(ee-tree);u,v=ends[t]
            if u==v:ass[u]=t;q=[u]
            else:
                path=[];idx={};x=u
                while x is not None:idx[x]=len(path);path.append(x);x=par[x][0]
                y=v;p=[]
                while y not in idx:p.append(y);y=par[y][0]
                q=path[:idx[y]+1]+p[::-1];ass[q[0]]=t
                for x,y in zip(q,q[1:]):ass[y]=par[x][1] if par[x][0]==y else par[y][1]
            vis=set(q)
        for u in q:
            for v,t in adj[u]:
                if v not in vis:
                    vis.add(v);q.append(v)
                    if v not in anc:ass[v]=t
        assert set(ass)==set(cc)-anc and len(set(ass.values()))==len(ass)
        blocks.append((cc,ee,ass))
    return adj,blocks


def recursive(A,rng=None,check=True):
    h,adj,H,C,cid,free,r,b=[A[t] for t in ('h','adj','H','C','cid','free','r','b')]
    L={k:[v for v in range(A['n']) if h[v]==k] for k in range(max(h)+1)}
    up={v:{w for w in adj[v] if h[w]==h[v]+1} for v in range(A['n'])}
    down={v:{w for w in adj[v] if h[w]==h[v]-1} for v in range(A['n'])}
    hor={v:{w for w in adj[v] if h[w]==h[v]} for v in range(A['n'])}
    groups={i:dict(V=set(c),leaf=i,children=None) for i,c in enumerate(C)}
    active={g for g in groups if any(h[v]==1 for v in groups[g]['V'])}; nextid=len(groups);holes={};stats=collections.Counter();chosen_by_layer=collections.defaultdict(list)
    for c in set(groups)-active:
        if c in free:
            v=min(C[c],key=lambda v:(h[v],v));assert hor[v] and len(down[v])==1
            holes[c]=v;stats['detached']+=1
    def choose(opts):return min(opts) if rng is None else rng.choice(sorted(opts))
    def fix(g,v):
        G=groups[g];assert v in G['V']
        if G['children'] is None:
            c=G['leaf'];assert c in free and c not in holes;holes[c]=v;chosen_by_layer[h[v]].append(v);return
        children,adj0,types0=G['children'];root=next(a for a in children if v in groups[a]['V'])
        seen={root};q=[root];fix(root,v)
        for a in q:
            for d,t in adj0[a]:
                if d in children and d not in seen:
                    seen.add(d);q.append(d);fix(d,choose(types0[t][d]))
        assert seen==set(children)
    for k in range(1,max(h)+1):
        if not active:break
        owner={v:g for g in active for v in groups[g]['V']}
        if check and k>=2:
            for g in active:
                V=groups[g]['V'];assert b not in V and r not in V
                for v in V:
                    if h[v]<k:
                        assert not hor[v] and up[v] and up[v]<=V
                    if 1<=h[v]<=k-2:assert len(up[v])==1
                    if 2<=h[v]<k or h[v]==k and len(down[v])>=2:assert down[v]<=V
                    if h[v]==k and len(down[v])>=2:
                        P=down[v]; assert P and all(up[u]==up[next(iter(P))] for u in P)
                        # exact lower type in V at preceding layer
                        assert P=={u for u in V if h[u]==k-1 and v in up[u]}
        bytype={}
        for v in L[k]:
            if v not in owner:continue
            g=owner[v]
            if k==1:
                typ=('N',tuple(sorted(adj[v])))
            else:
                if not (hor[v] or up[v]):continue
                P=down[v];assert P
                if hor[v] or len(up[next(iter(P))])>=2:typ=('safe',v)
                else:typ=('U',tuple(sorted(up[v])))
            bytype.setdefault(typ,{}).setdefault(g,[]).append(v)
        types=list(bytype.values());anchored=(set(groups)-free) if k==1 else set()
        assert all(any(g in t for t in types) for g in active)
        adj0,blocks=matching(active,types,anchored)
        new=set()
        for cc,ee,ass in blocks:
            if ass is not None:
                for g,t in ass.items():fix(g,choose(types[t][g]))
            else:
                stats['defect_'+str(k)]+=1
                V=set().union(*(groups[g]['V'] for g in cc));groups[nextid]=dict(V=V,leaf=None,children=(set(cc),adj0,types));new.add(nextid);nextid+=1
        active=new
    assert not active and set(holes)==free
    M=set(range(A['n']))-set(holes.values());assert r in M and b in M
    if check:
        for k,vs in chosen_by_layer.items():
            if k==1:assert len({tuple(sorted(adj[v])) for v in vs})==len(vs)
            else:
                assert all(up[v] or hor[v] for v in vs)
                unsafe=[v for v in vs if not hor[v] and len(up[next(iter(down[v]))])==1]
                assert len({tuple(sorted(up[v])) for v in unsafe})==len(unsafe)
    return M,holes,stats


def bundle(rng,depth=5,width=8,mode=0):
    """Private first-layer twin bundles, then structured shared upper-neighbor types."""
    L=[[0],[],list(range(1,1+width))];n=width+1;E=set()
    for v in L[2]:
        C=list(range(n,n+rng.choice([2,2,2,3,4])));n+=len(C);L[1]+=C
        E.update((0,u) for u in C);E.update((u,v) for u in C)
    for k in range(3,depth+1):
        prev=L[-1];parts=[];p=prev[:];rng.shuffle(p)
        # partition into groups of 2-4, each shares a fresh upper vertex or two
        while len(p)>=2:
            sz=rng.choice([2,2,2,3,4]);sz=min(sz,len(p));sz=sz+1 if len(p)-sz==1 else sz
            parts.append(p[:sz]);p=p[sz:]
        if p:
            if parts:parts[-1]+=p
            else:break
        if not parts:break
        curr=[]
        for C in parts:
            m=1 if mode==0 else rng.choice([1,1,1,2]);S=list(range(n,n+m));n+=m;curr+=S
            E.update((u,v) for u in C for v in S)
        if mode and rng.random()<.25 and len(curr)>=2:E.add(tuple(rng.sample(curr,2)))
        L.append(curr)
        if len(curr)<2:break
    # connect top parts with horizontal edges to ensure G-r connected, or add shared merge
    top=L[-1]
    if len(top)>1:
        for u,v in zip(top,top[1:]):E.add((u,v))
    if mode:
        for k in range(2,len(L)):
            if rng.random()<.8:
                a,b=rng.sample(L[k-1],2) if len(L[k-1])>=2 else (L[k-1][0],L[k-1][0])
                u,v=n,n+1;n+=2;E.update({(a,u),(b,v),(u,v)})
                if rng.random()<.5:E.add((u,rng.choice(L[k])))
    return n,E,0,rng.randrange(1,n)


def bicon(n,E):
    adj=[set() for _ in range(n)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    for z in range(n):
        a=next(v for v in range(n) if v!=z);seen={a};q=[a]
        for v in q:
            for w in adj[v]-{z}:
                if w not in seen:seen.add(w);q.append(w)
        if len(seen)!=n-1:return False
    return True


def literal_check(A,M,holes):
    # Construct one selected endpoint per cotree edge. An anchored tree can
    # formally omit the gate; a cyclic component uses a spanning unicycle.
    H,C,free,r,b=A['H'],A['C'],A['free'],A['r'],A['b']
    selected=[]
    for i,comp in enumerate(C):
        edges={tuple(sorted((v,w))) for v in comp for w in H[v]}
        if i in free or len(edges)==len(comp)-1:
            root=holes[i] if i in free else b
            assert root in comp
            seen={root};q=[root]
            for v in q:
                for w in sorted(H[v]):
                    if w not in seen:seen.add(w);q.append(w);selected.append(w)
            assert seen==set(comp)
        else:
            # orient a spanning tree away from an endpoint of a nontree edge,
            # use that extra edge to cover the root, and choose arbitrary heads
            root=comp[0];seen={root};q=[root];tree=set()
            for v in q:
                for w in sorted(H[v]):
                    if w not in seen:seen.add(w);q.append(w);tree.add(tuple(sorted((v,w))))
            e=min(edges-tree);root=e[0];seen={root};q=[root];oriented=set()
            for v in q:
                for w in sorted(H[v]):
                    f=tuple(sorted((v,w)))
                    if f in tree and w not in seen:
                        seen.add(w);q.append(w);selected.append(w);oriented.add(f)
            assert seen==set(comp) and oriented==tree
            selected.append(root);selected.extend(f[0] for f in edges-tree-{e})
    assert len(selected)==len(A['E'])-A['n']+1
    assert set(selected)|{r,b}==M


def binary_merges(depth):
    n=2**(depth-1)+1;layer=list(range(1,n));E={(0,v) for v in layer};par=[-1]+[0]*len(layer)
    while len(layer)>1:
        nex=[]
        for a,b in zip(layer[::2],layer[1::2]):
            v=n;n+=1;nex.append(v);E.update([(a,v),(b,v)]);par.append(a)
        layer=nex
    return n,E,0,1,par


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=3000);ap.add_argument('--seed',type=int,default=3843375);args=ap.parse_args()
    rng=random.Random(args.seed);stats=collections.Counter();deep=0
    for i in range(args.trials):
        g=(generate(rng,p=rng.choice([0,.05,.15,.4])) if i<args.trials//2 else bundle(rng,depth=rng.randrange(3,9),width=rng.randrange(2,20),mode=i%2))
        if not g or not bicon(*g[:2]):continue
        A=setup(*g,rng=rng);assert A
        M,holes,S=recursive(A,rng=rng)
        assert verify(A,M) is None,(g,A['par'],M,holes,S,verify(A,M))
        literal_check(A,M,holes);stats['certified']+=1;stats.update(S);stats['single_parent_vertices']+=sum(A['h'][v]>=2 and sum(A['h'][w]==A['h'][v]-1 for w in A['adj'][v])==1 for v in range(A['n']))
    for depth in range(2,10):
        g=binary_merges(depth);assert bicon(*g[:2]);A=setup(*g);M,holes,S=recursive(A)
        assert verify(A,M) is None;literal_check(A,M,holes)
        assert all(S['defect_'+str(k)]==2**(depth-k-1)-1 for k in range(1,depth-1)),(depth,S)
        deep=max(deep,depth-2);print('binary merge depth',depth,'vertices',A['n'],'defects',dict(S),'PASS')
    print('random',dict(sorted(stats.items())),'max structured defect depth',deep,'PASS')

if __name__=='__main__':main()

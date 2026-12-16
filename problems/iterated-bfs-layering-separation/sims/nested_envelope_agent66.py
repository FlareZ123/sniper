"""Finite diagnostics for the nested equitable-envelope certificate theorem.
No finite computation is an assumption of the analytic proof. Python 3.10+.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
from random import Random
from math import ceil, log2

@dataclass
class Cert:
    core: set
    region: set
    cells: list

class Graph:
    def __init__(self, bip):
        self.bip = bip
        self.adj = []
        self.lab = []
        self.col = []
        self.codes = {}
        self.cert = {}
        self.h = 0

    def vertex(self, lab, col=0):
        v = len(self.adj)
        self.adj.append(set())
        self.lab.append(lab)
        self.col.append(col)
        return v

    def edge(self, u, v):
        assert u != v and v not in self.adj[u]
        self.adj[u].add(v)
        self.adj[v].add(u)
        if self.bip:
            assert self.col[u] != self.col[v]
        assert abs(self.lab[u]-self.lab[v]) <= 1

    def root_cert(self):
        V = set(range(len(self.adj)))
        cells = [V] if not self.bip else [{v for v in V if self.col[v] == c} for c in (0,1)]
        self.cert[()] = Cert(V, V, cells)


def bits(x,h):
    return format(x, '0%db' % h) if h else ''


def common_prefix(strings):
    a, b = min(strings), max(strings)
    i = 0
    while i < len(a) and a[i] == b[i]:
        i += 1
    return a[:i]


def base(s,bip):
    H = Graph(bip)
    n = 2*s + (not bip)
    for i in range(n):
        H.vertex(min(i,n-i), i % 2)
    for i in range(n):
        H.edge(i,(i+1)%n)
    H.h = (n-1).bit_length() if not bip else 1+(s-1).bit_length()
    count = [0,0]
    for v in range(n):
        if not bip:
            H.codes[v] = bits(v,H.h)
        else:
            c = H.col[v]
            H.codes[v] = str(c)+bits(count[c],H.h-1)
            count[c] += 1
    H.root_cert()
    return H


def terminal_labels(s,d):
    assert 0 <= d <= s
    a = [0]
    if d % 2:
        a += [1,1,0]
        a += [1,0]*((d-1)//2)
    else:
        a += [1,0]*((d+2)//2)
    a += list(range(1,s+1)) + list(range(s-1,d-1,-1))
    assert len(a) == 2*s+3 and a[-1] == d
    return a


def amplify(H,s,side=0):
    G = Graph(H.bip)
    h, L = H.h, 2*s+2
    categories = defaultdict(list)
    # Each category has a fixed local binary suffix length, and in the
    # bipartite case a fixed color. Allocate its dyadic block later.
    def put(v, cat, suffix):
        color = G.col[v] if G.bip else 0
        categories[(color,cat,len(suffix))].append((v,suffix))
    roots=[]
    pending=[]
    for i in (0,1):
        M={v:G.vertex(H.lab[v], H.col[v]) for v in range(len(H.adj))}
        for v,w in M.items():
            suffix=H.codes[v][1:] if H.bip else H.codes[v]
            put(w,(i,'old'),suffix)
            for u in H.adj[v]:
                if u<v: G.edge(w,M[u])
        ports = {H.codes[v]:M[v] for v in M if not H.bip or H.col[v]==side}
        prefixes={p[:d] for p in ports for d in range(h+1)}
        T=dict(ports)
        new_nodes=[] # (vertex, prefix, depth, category, interior edge?)
        for p in sorted(prefixes,key=lambda p:(len(p),p)):
            if len(p)<h:
                T[p]=G.vertex(0,side)
                put(T[p],(i,'node',len(p)),p)
                new_nodes.append((T[p],p,('node',len(p)),False))
        roots.append(T[''])
        for p in sorted(prefixes,key=lambda p:(len(p),p)):
            if not p: continue
            d=len(p)
            labs=terminal_labels(s,G.lab[T[p]]) if d==h else [0,1,0]
            last=T[p[:-1]]
            for j,label in enumerate(labs[1:-1],1):
                v=G.vertex(label,side^(j%2))
                G.edge(last,v); last=v
                put(v,(i,'edge',d,j),p)
                new_nodes.append((v,p,('edge',d,j),True))
            G.edge(last,T[p])
        for path,cert in H.cert.items():
            cells=[{M[v] for v in C} for C in cert.cells]
            region={M[v] for v in cert.region}
            core={M[v] for v in cert.core}
            # Index the partition's selected-port prefix subtrees.
            byprefix={}
            for j,C in enumerate(cert.cells):
                if not H.bip or H.col[next(iter(C))]==side:
                    p=common_prefix([H.codes[v] for v in C])
                    byprefix[p]=(j,C <= cert.region)
            groups=defaultdict(set)
            for v,q,kind,is_edge in new_nodes:
                for d in range(len(q)+1):
                    p=q[:d]
                    if p in byprefix and (not is_edge or d<len(q)):
                        j,inregion=byprefix[p]
                        groups[(j,kind)].add(v)
                        if inregion: region.add(v)
                        break
            cells.extend(groups.values())
            pending.append(((i,)+path,core,region,cells))
    v=G.vertex(1,side^1)
    G.edge(roots[0],v);G.edge(v,roots[1]);put(v,('bridge',),'')
    V=set(range(len(G.adj)))
    for path,core,region,cells in pending:
        covered=set().union(*cells)
        cells.extend({v} for v in V-covered)
        G.cert[path]=Cert(core,region,cells)
    # Reserve one bit for the color class, if needed. Largest blocks first.
    C=(2*(L+2)).bit_length()
    G.h=h+C+int(H.bip)
    for color in ([0,1] if H.bip else [0]):
        off=0
        width=G.h-int(H.bip)
        for (c,cat,d),items in sorted(categories.items(),key=lambda z:-z[0][2]):
            if c!=color: continue
            size=1<<d
            assert off%size==0 and off+size<=1<<width
            prefix=(str(color) if H.bip else '')+bits(off>>d,width-d)
            for v,suffix in items: G.codes[v]=prefix+suffix
            off+=size
    G.root_cert()
    return G


def partition_index(cells):
    out={}
    for i,C in enumerate(cells):
        assert C
        for v in C:
            assert v not in out
            out[v]=i
    return out


def support_check(G,cells,alive):
    cells=[C & alive for C in cells if C & alive]
    idx=partition_index(cells)
    assert set(idx)==alive
    for i,C in enumerate(cells):
        expected=None
        for v in C:
            q={idx[u] for u in G.adj[v] & alive if idx[u]!=i}
            if expected is None: expected=q
            else: assert q==expected
    return idx


def check(G,s,m,g,cap):
    V=set(range(len(G.adj)))
    assert set(G.codes)==V and len(set(G.codes.values()))==len(V)
    assert all(len(p)==G.h for p in G.codes.values())
    assert len(bfs(G,V,0))==len(V)
    for v in V:
        assert len(G.adj[v]) <= (cap[G.col[v]] if G.bip else cap)
    # The leaf code list makes prefix queries exact without quadratic scans.
    ordered=sorted((p,v) for v,p in G.codes.items())
    from bisect import bisect_left
    for path,c in G.cert.items():
        idx=support_check(G,c.cells,V)
        assert c.core <= c.region <= V
        assert all(len(C)==1 or C <= c.region for C in c.cells)
        expected={frozenset(c.core)} if not G.bip else {frozenset(v for v in c.core if G.col[v]==i) for i in (0,1)}
        assert expected <= {frozenset(C) for C in c.cells}
        for cell in c.cells:
            if G.bip: assert len({G.col[v] for v in cell})==1
            p=common_prefix([G.codes[v] for v in cell])
            a=bisect_left(ordered,(p,-1));b=bisect_left(ordered,(p+'2',-1))
            assert {v for _,v in ordered[a:b]}==cell
        if path:
            parent=G.cert[path[:-1]]
            assert c.region<=parent.region and c.core<=parent.core
            pi=partition_index(parent.cells)
            assert all(len({pi[v] for v in C})==1 for C in c.cells)
        if path+(0,) in G.cert:
            assert not (G.cert[path+(0,)].region & G.cert[path+(1,)].region)
    for j in range(s+1):
        W={v for v in V if j<=G.lab[v]<j+m}
        assert forest(G,W)
        assert all(sum(G.lab[u]==G.lab[v] for u in G.adj[v])<=1 for v in W)
    deg=[len(a) for a in G.adj]
    Q=deque(v for v in V if deg[v]<=2)
    removed=set()
    while Q:
        v=Q.popleft()
        if v in removed: continue
        removed.add(v)
        for u in G.adj[v]-removed:
            deg[u]-=1
            if deg[u]==2: Q.append(u)
    assert removed==V
    # Exact girth exclusion through g-1: BFS from every root, cutoff.
    for root in V:
        D={root:0}; P={root:-1}; Q=deque([root])
        while Q:
            v=Q.popleft()
            if 2*D[v]>=g: continue
            for u in G.adj[v]:
                if u not in D:
                    D[u]=D[v]+1;P[u]=v;Q.append(u)
                elif P[v]!=u and P[u]!=v:
                    assert D[u]+D[v]+1>=g


def bfs(G,V,root):
    D={root:0}; Q=deque([root])
    while Q:
        v=Q.popleft()
        for u in G.adj[v] & V:
            if u not in D: D[u]=D[v]+1;Q.append(u)
    return D


def forest(G,V):
    seen=set()
    for root in V:
        if root in seen: continue
        Q=[(root,-1)];seen.add(root)
        while Q:
            v,p=Q.pop()
            for u in G.adj[v]&V:
                if u==p: continue
                if u in seen:return False
                seen.add(u);Q.append((u,v))
    return True


def recursive_trials(G, rng, trials):
    count=0
    for _ in range(trials):
        alive=set(range(len(G.adj))); path=()
        while path+(0,) in G.cert:
            x=rng.choice(sorted(alive))
            p=next(path+(i,) for i in (0,1) if x not in G.cert[path+(i,)].region)
            c=G.cert[p]; assert c.core<=alive
            if rng.randrange(2):
                alive.remove(x)
            else:
                D=bfs(G,alive,x)
                assert len(D)==len(alive)
                assert all(len({D[v] for v in C & alive})<=1 for C in c.cells)
                a,b=min(D[v] for v in c.core),max(D[v] for v in c.core)
                assert a>=1 and b-a<=int(G.bip)
                ell=rng.choice([2,3,7] if G.bip else [1,2,7])
                alive={v for v in alive if a<=D[v]<a+ell}
            alive=set(bfs(G,alive,next(iter(c.core))))
            assert c.core<=alive
            for q,d in G.cert.items():
                if q[:len(p)]==p:
                    assert d.core<=alive
                    support_check(G,d.cells,alive)
            path=p; count+=1
    return count


def main():
    rng=Random(6610); checks=trials=0
    for bip in (False,True):
        for s in (2,3):
            H=base(s,bip);cap=[2,2] if bip else 2
            check(H,s,s,2*s,cap);checks+=1
            for j in range(1,4 if s==2 else 3):
                side=(j-1)%2
                H=amplify(H,s,side)
                if bip:cap[side]+=1
                else:cap+=1
                check(H,s,s,2*s,cap);checks+=1
                c=recursive_trials(H,rng,12);trials+=c
                print('case',bip,s,j,'order',len(H.adj),'code depth',H.h,'certificates',len(H.cert),'moves',c)
    print('PASS',checks,'graph certificate checks;',trials,'mixed recursive root/deletion transitions')

if __name__=='__main__':main()

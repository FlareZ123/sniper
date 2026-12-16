#!/usr/bin/env python3
"""Finite decorated-skeleton relative monoid test and rotation constructor.

Uses a folded positive inverse graph and a spanning tree extending the
embedded shorter subgroup graph. The abstract criterion also permits any
certified H*J basis with positive complementary letters.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
from itertools import product
import random
from group_rotation35 import ud, prefix_free, rotations, positive_basis


@dataclass
class Graph:
    root: int
    vertices: set
    edges: list
    adj: dict


def fold(words):
    edges=[]; n=1
    for w in words:
        u=0
        for i,a in enumerate(w):
            v=0 if i==len(w)-1 else n
            if v: n+=1
            edges.append((u,a,v)); u=v
    par=list(range(n)); size=[1]*n; out=[{} for _ in range(n)]; todo=deque()
    def find(x):
        while x!=par[x]:
            par[x]=par[par[x]]; x=par[x]
        return x
    def add(u,k,v):
        if k in out[u]: todo.append((out[u][k],v))
        else: out[u][k]=v
    for u,a,v in edges:
        add(u,(1,a),v); add(v,(-1,a),u)
    while todo:
        x,y=map(find,todo.popleft())
        if x==y: continue
        if size[x]<size[y]: x,y=y,x
        par[y]=x; size[x]+=size[y]
        for k,v in out[y].items(): add(x,k,v)
        out[y].clear()
    es=sorted({(find(u),a,find(v)) for u,a,v in edges})
    vs={find(i) for i in range(n)}; adj={v:{} for v in vs}
    for u,a,v in es:
        assert (1,a) not in adj[u] and (-1,a) not in adj[v]
        adj[u][(1,a)]=v; adj[v][(-1,a)]=u
    return Graph(find(0),vs,es,adj)


def rank(words):
    G=fold(words)
    return len(G.edges)-len(G.vertices)+1


def embed(H,G):
    """The based label-preserving graph map, or None if not an embedding."""
    image={H.root:G.root}; todo=[H.root]
    while todo:
        u=todo.pop()
        for k,v in H.adj[u].items():
            y=G.adj[image[u]].get(k)
            if y is None: return None
            if v in image:
                if image[v]!=y: return None
            else:
                image[v]=y; todo.append(v)
    if len(set(image.values()))!=len(H.vertices): return None
    return {(image[u],a,image[v]) for u,a,v in H.edges}


def basis(G,he):
    """Spanning tree containing a spanning tree of the embedded H graph."""
    par={v:v for v in G.vertices}
    def find(v):
        while v!=par[v]:
            par[v]=par[par[v]]; v=par[v]
        return v
    tree=set()
    for e in sorted(he)+[e for e in G.edges if e not in he]:
        u,a,v=e; x,y=find(u),find(v)
        if x!=y: par[y]=x; tree.add(e)
    assert len(tree)==len(G.vertices)-1
    return {e:('H' if e in he else 'J',i)
            for i,e in enumerate(e for e in G.edges if e not in tree)}


def read_word(w,G,B):
    u=G.root; result=[]
    for a in w:
        v=G.adj[u][(1,a)]; e=(u,a,v)
        if e in B: result.append(B[e])
        u=v
    assert u==G.root
    return result


def is_prefix(x,y):
    return len(x)<=len(y) and y[:len(x)]==x


def ud_tuples(C):
    C=tuple(C)
    if len(set(C))!=len(C) or any(not w for w in C): return False
    todo=[v[len(u):] for u in C for v in C if u!=v and is_prefix(u,v)]
    seen=set()
    while todo:
        r=todo.pop()
        if not r: return False
        if r in seen: continue
        seen.add(r)
        for w in C:
            if is_prefix(w,r): todo.append(r[len(w):])
            if is_prefix(r,w): todo.append(w[len(r):])
    return True


def decorated_patterns(basis_words, h_nontrivial):
    """Parse positive basis words into (J letter, H gap after it) tokens.
    Endpoints are absorbed by the arbitrary H factors at code boundaries.
    None denotes an H value not among the finitely many internal gaps.
    """
    patterns=[]; D={()}
    for w in basis_words:
        js=[]; hs=[[]]
        for typ,i in w:
            if typ=='H': hs[-1].append(i)
            else: js.append(i); hs.append([])
        if not js: return None,None
        inner=tuple(tuple(h) for h in hs[1:-1]); D.update(inner)
        patterns.append((tuple(js),inner))
    alphabet=sorted(D)+([None] if h_nontrivial else [])
    expanded=[]
    for js,inner in patterns:
        prefix=tuple(zip(js[:-1],inner))
        expanded.extend(prefix+((js[-1],g),) for g in alphabet)
    return patterns,expanded


def relative_test(Hwords,L):
    """Return exact relative-code decision when the graph embedding exists.
    None means this graph-basis certificate is unavailable (not a rejection
    of the abstract relative-code property).
    """
    Hwords=tuple(Hwords); L=tuple(L)
    H=fold(Hwords); G=fold(Hwords+L); he=embed(H,G)
    if he is None: return None,{'reason':'H graph not embedded'}
    B=basis(G,he)
    hr=sum(t=='H' for t,_ in B.values())
    assert hr==len(H.edges)-len(H.vertices)+1
    words=[read_word(w,G,B) for w in L]
    P,E=decorated_patterns(words,hr>0)
    if P is None: return False,{'reason':'empty complementary skeleton'}
    skeleton=ud_tuples(js for js,inner in P)
    ok=ud_tuples(E)
    return ok,{'skeleton_ud':skeleton,'patterns':P,'expanded':len(E),
               'h_rank':hr,'rank':len(B)}


def normalize_relative(C,allow_base2=True):
    C=tuple(C)
    assert ud(C)
    by=defaultdict(list)
    for w in C: by[len(w)].append(w)
    layers=[by[k] for k in sorted(by)]; short=[]; modes=[]
    for L in layers:
        if not short or prefix_free(short+L):
            short+=L; modes.append('already-free'); continue
        if allow_base2 and prefix_free([w[::-1] for w in short]) and ud(short+L):
            R,_=rotations(short,L); short+=R; modes.append('bifix'); continue
        fixed=[w for w in L if not any(w.startswith(s) for s in short)]
        mobile=[w for w in L if w not in fixed]
        success=False
        for F,M in [(fixed,mobile),([],L)]:
            ok,info=relative_test(short+F,M)
            if ok:
                R,_=rotations(short,M)
                short+=F+R
                assert prefix_free(short)
                modes.append('decorated' if not info['skeleton_ud'] else 'skeleton')
                success=True; break
        if not success:
            return None,modes
    assert prefix_free(short) and rank(short)==rank(C)
    assert sorted(map(sorted,short))==sorted(map(sorted,C))
    return short,modes


def coupled_family(t,nested=True,binary=False):
    letters=list(map(chr,range(33,34+4*t)))
    x=letters[0]; layers=[[x]]
    for i in range(t):
        u,z,v,w=letters[1+4*i:5+4*i]
        h=layers[-1][0] if nested else x*(i+1)
        layers.append([h+u+v,h+u+w,h+z+v,z+w+h,u+h+v])
    if binary:
        B=dict(zip(letters,positive_basis(len(letters))))
        layers=[[''.join(B[a] for a in w) for w in L] for L in layers]
    return layers


def diagnostic(seed=3504204,trials=3000):
    from group_rotation35 import rank as old_rank
    random.seed(seed)
    universe=[''.join(w) for k in range(2,10) for w in product('ab',repeat=k)
              if 'a' in w and 'b' in w]
    ud_count=passed=relative_layers=decorated_layers=0
    rank_loss=0; nonprefix=0
    for _ in range(trials):
        C=random.sample(universe,random.randrange(2,10))
        assert rank(C)==old_rank(C)
        if not ud(C): continue
        ud_count+=1
        P,modes=normalize_relative(C)
        if P is not None:
            passed+=1; relative_layers+=modes.count('skeleton')+modes.count('decorated')
            decorated_layers+=modes.count('decorated')
            nonprefix+=not prefix_free(C)
            if any(m in ('skeleton','decorated') for m in modes):
                rank_loss+=rank(C)<len(C)
    print('random',trials,ud_count,passed,relative_layers,decorated_layers,nonprefix,rank_loss)
    # Explicit strict extensions: group rank loss at every new layer;
    # deleting H creates duplicate skeletons but decorations distinguish them.
    for t in range(1,9):
        for nested in (False,True):
            Ls=coupled_family(t,nested,False); C=[]; S=[]
            for i,L in enumerate(Ls):
                if i:
                    assert rank(L)==5 and rank(C+L)==rank(C)+4
                    ok,info=relative_test(S,L)
                    assert ok
                    # In the larger ambient H*F(u,z,v,w) the duplicated uv
                    # skeleton really is rescued by its internal H decoration.
                    h=('H',0); u=('J',0); z=('J',1); v=('J',2); w=('J',3)
                    pp,ee=decorated_patterns([[h,u,v],[h,u,w],[h,z,v],[z,w,h],[u,h,v]],True)
                    assert not ud_tuples(js for js,inner in pp) and ud_tuples(ee)
                    R,_=rotations(S,L); S+=R
                else: S+=L
                C+=L
                assert ud(C) and prefix_free(S) and rank(C)==rank(S)
            assert rank(C)==1+4*t and len(C)==1+5*t
            print('macro',t,nested,len(C),rank(C),max(map(len,C)))
    # Binary block embeddings preserve the abstract H-relative certificate.
    # The sufficient graph basis may or may not find it independently.
    for t in range(1,6):
        Ls=coupled_family(t,True,True); C=[]; S=[]; hits=0
        for i,L in enumerate(Ls):
            if i:
                assert rank(L)==5 and rank(C+L)==rank(C)+4
                ok,info=relative_test(S,L)
                if ok: hits+=1
                R,_=rotations(S,L); S+=R
            else: S+=L
            C+=L
            assert ud(C) and prefix_free(S) and rank(C)==rank(S)
        assert prefix_free(S+['a'*(max(map(len,C))+1)])
        print('binary',t,len(C),rank(C),max(map(len,C)),'graph hits',hits)
    print('PASS')


if __name__=='__main__':
    diagnostic()

#!/usr/bin/env python3
"""Independent exact regression for the thin BFS layer classification.

Enumerates every normalized layer graph with widths <=2 through a chosen
number of layers. Crossing edges are enumerated literally (including
matchings); internal pair edges are then forced by degree parity. Chordality
is decided by greedy simplicial elimination, NOT the grammar. The predicted
block word is compared against an independent Tarjan biconnected-block scan.
No external libraries. Finite corroboration, not the all-length proof.
"""
from itertools import product
import argparse


def neighbors(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b


def add(g, a, b):
    assert a != b
    g[a] |= 1 << b
    g[b] |= 1 << a


def graph(sizes, cuts):
    # cuts are row-major bit masks from each width to the next.
    layers, n = [], 0
    for s in sizes:
        layers.append(tuple(range(n,n+s)))
        n += s
    g = [0]*n
    for u,v,m in zip(layers,layers[1:],cuts):
        for i,j in product(range(len(u)),range(len(v))):
            if m >> (i*len(v)+j) & 1:
                add(g,u[i],v[j])
    for layer in layers:
        if len(layer) == 1:
            assert g[layer[0]].bit_count()%2 == 0
        else:
            a,b = layer
            assert (g[a].bit_count()-g[b].bit_count())%2 == 0
            if g[a].bit_count()%2: add(g,a,b)
    assert all(x.bit_count()%2==0 for x in g)
    return g,layers


def cut_masks(a,b):
    return tuple(m for m in range(1,1<<(a*b))
                 if m.bit_count()%2==0 and
                 all(any(m>>(i*b+j)&1 for i in range(a)) for j in range(b)))

CUTS = {(a,b):cut_masks(a,b) for a,b in product((1,2),repeat=2)}
assert CUTS == {(1,1):(),(1,2):(3,), (2,1):(3,), (2,2):(3,6,9,12,15)}


def models(L):
    if L == 1:
        yield (1,),()
        return
    for sizes,cuts in models(L-1):
        for b in (1,2):
            for m in CUTS[sizes[-1],b]:
                yield sizes+(b,),cuts+(m,)


def chordal(g):
    # Every chordal nonempty graph has a simplicial vertex; induced subgraphs
    # of a chordal graph are chordal. Removing any simplicial vertex preserves
    # the equivalence. If no such vertex remains the graph is nonchordal.
    live=(1<<len(g))-1
    while live:
        for i in neighbors(live):
            nb=g[i]&live
            if all((nb ^ (1<<j)) & ~g[j] == 0 for j in neighbors(nb)):
                live ^= 1<<i
                break
        else:
            return False
    return True


def distances(g,s):
    ds=[-1]*len(g);ds[s]=0; todo=[s]
    for v in todo:
        for w in neighbors(g[v]):
            if ds[w]==-1:
                ds[w]=ds[v]+1;todo.append(w)
    assert min(ds)>=0
    return ds


def diameter(g):
    return max(max(distances(g,s)) for s in range(len(g)))


def decode(sizes,cuts):
    state='single';word=[]
    for a,b,m in zip(sizes,sizes[1:],cuts):
        if a==1: c='up'
        elif b==1:c='down'
        elif m in (3,12):c='star'
        elif m==15:c='full'
        else:return None
        if (state,c)==('single','up'):state='odd'
        elif (state,c)==('odd','star'):word.append('T')
        elif (state,c)==('odd','full'):state='even'
        elif (state,c)==('even','star'):word.append('B');state='odd'
        elif (state,c)==('even','down'):word.append('D');state='single'
        else:return None
    if state=='odd':word.append('T')
    elif state=='even':word.append('B')
    return ''.join(word)


def bicomponents(g):
    # Independent Tarjan edge stack (vertex-biconnected components).
    n=len(g);tin=[-1]*n;low=[0]*n;clock=0;stack=[];blocks=[]
    def dfs(v,p):
        nonlocal clock
        tin[v]=low[v]=clock;clock+=1
        for w in neighbors(g[v]):
            if w==p:continue
            if tin[w]<0:
                stack.append((v,w));dfs(w,v);low[v]=min(low[v],low[w])
                if low[w]>=tin[v]:
                    block=set()
                    while True:
                        e=stack.pop();block.update(e)
                        if e==(v,w):break
                    blocks.append(frozenset(block))
            elif tin[w]<tin[v]:
                stack.append((v,w));low[v]=min(low[v],tin[w])
    dfs(0,-1)
    assert clock==n and not stack
    return blocks


def piece_type(g,vs):
    m=sum(1<<i for i in vs)
    deg={v:(g[v]&m).bit_count() for v in vs}
    if len(vs)==3 and set(deg.values())=={2}:return 'T',vs
    tips=frozenset(v for v in vs if deg[v]==2)
    core=vs-tips;cm=sum(1<<v for v in core)
    if len(vs)==5 and len(tips)==3 and len(core)==2:
        assert all(g[v]&m==cm for v in tips)
        assert all(deg[v]==4 for v in core)
        return 'B',tips
    if len(vs)==6 and len(tips)==2 and len(core)==4:
        assert all(deg[v]==4 and (g[v]&cm).bit_count()==3 for v in core)
        t=list(tips);assert (g[t[0]]&m).bit_count()==2 and (g[t[1]]&m).bit_count()==2
        assert (g[t[0]]&g[t[1]]&m)==0 and (g[t[0]]|g[t[1]])&m==cm
        return 'D',tips
    raise AssertionError(('unexpected block',vs,deg))


def tarjan_word(g):
    if len(g)==1:return ''
    blocks=bicomponents(g)
    adj=[[] for _ in blocks]; info=[piece_type(g,b) for b in blocks]
    for i,b in enumerate(blocks):
        for j in range(i):
            meet=b&blocks[j]
            if meet:
                assert len(meet)==1
                v=next(iter(meet))
                assert v in info[i][1] and v in info[j][1]
                adj[i].append(j);adj[j].append(i)
    roots=[i for i,b in enumerate(blocks) if 0 in b]
    assert len(roots)==1
    i=roots[0];assert 0 in info[i][1] and len(adj[i])<=1
    assert all(len(a)<=2 for a in adj)
    out=[];seen=set()
    while True:
        assert i not in seen;seen.add(i);out.append(info[i][0])
        nxt=[j for j in adj[i] if j not in seen]
        if not nxt:break
        assert len(nxt)==1;i=nxt[0]
    assert len(seen)==len(blocks)
    return ''.join(out)


def roman(g):
    # Exact center-set formula: choose all label-2 vertices S, then label
    # precisely the undominated vertices 1. This covers all RDFs.
    n=len(g);best=n;N=[x|(1<<i) for i,x in enumerate(g)]
    def rec(i,k,cov):
        nonlocal best
        if 2*k>=best:return
        if i==n:
            best=min(best,2*k+n-cov.bit_count());return
        rec(i+1,k,cov)
        rec(i+1,k+1,cov|N[i])
    rec(0,0,0);return best


def n_from_word(w): return 1+sum({'T':2,'B':4,'D':5}[c] for c in w)
def d_from_word(w): return sum({'T':1,'B':2,'D':3}[c] for c in w)


def expected_min_types(L):
    t,e=divmod(L,3)
    if e==0:return (t+1)**2//4+(t+1)//2
    if e==1:return 1
    return t//2+1


def test_layers(max_layers):
    checked=accepted=min_cases=0
    for L in range(1,max_layers+1):
        mn=5*L//3
        types=set();local=ok=mins=0
        for widths,cuts in models(L):
            g,layers=graph(widths,cuts)
            pred=decode(widths,cuts)
            actual=chordal(g)
            assert (pred is not None)==actual,(widths,cuts,pred,actual)
            local+=1
            if not actual:continue
            ok+=1
            assert distances(g,0)==[i for i,layer in enumerate(layers) for _ in layer]
            assert diameter(g)==L-1
            assert tarjan_word(g)==pred,(widths,cuts,pred,tarjan_word(g))
            assert len(g)==n_from_word(pred) and L-1==d_from_word(pred)
            assert len(g)>=mn
            if len(g)==mn:
                mins+=1;types.add(min(pred,pred[::-1]))
                # Nontrivial connected case only; a singleton has gamma_R=1.
                assert roman(g)==(2*L+2)//3,(widths,cuts,pred)
        assert len(types)==expected_min_types(L),(L,types)
        print(f'L={L} models={local} chordal={ok} min_models={mins} min_types={len(types)}')
        checked+=local;accepted+=ok;min_cases+=mins
    print(f'PASS: {checked} literal layer models, {accepted} chordal, {min_cases} minimum-order Roman optima')


def chain(w):
    # Explicit block graph construction independent of layer grammar.
    g=[0];a=0
    for p in w:
        n=len(g);k={'T':2,'B':4,'D':5}[p];g.extend([0]*k)
        if p=='T':
            x,y=n,n+1
            add(g,a,x);add(g,a,y);add(g,x,y);a=y
        elif p=='B':
            u,v,x,y=range(n,n+4)
            add(g,u,v)
            for z in (a,x,y):add(g,z,u);add(g,z,v)
            a=y
        else:
            u,v,x,y,b=range(n,n+5)
            for i,j in product((u,v,x,y),repeat=2):
                if i<j:add(g,i,j)
            for z in (u,v):add(g,a,z)
            for z in (x,y):add(g,b,z)
            a=b
    return g,a


def test_words(max_word):
    total=0
    for length in range(max_word+1):
        for chars in product('TBD',repeat=length):
            w=''.join(chars);g,z=chain(w)
            assert all(x.bit_count()%2==0 for x in g) and chordal(g)
            ds=distances(g,0)
            assert max(ds)==ds[z]==diameter(g)==d_from_word(w)
            assert all(ds.count(i)<=2 for i in range(ds[z]+1))
            assert len(g)==n_from_word(w) and tarjan_word(g)==w
            total+=1
    print(f'PASS: {total} direct arbitrary-block-word witnesses')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--layers',type=int,default=9);p.add_argument('--word',type=int,default=6)
    a=p.parse_args();test_layers(a.layers);test_words(a.word)

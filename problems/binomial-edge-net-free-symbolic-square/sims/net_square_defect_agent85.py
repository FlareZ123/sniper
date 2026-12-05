#!/usr/bin/env python3
"""Independent exact ranks vs the all-multidegree triangle-block defect formula.

Requires NetworkX, Python 3; no floating point. Each test computes actual
ordinary-generator-product span and first-derivative quotient constraints.
"""
from collections import defaultdict
from itertools import combinations_with_replacement, product
from random import Random
import networkx as nx


def states(d, k):
    if k < 0 or k > sum(d):
        return []
    def go(i, rem, a):
        if i == len(d):
            if rem == 0:
                yield tuple(a)
            return
        rest = sum(d[i+1:])
        for v in range(max(0, rem-rest), min(d[i],rem)+1):
            yield from go(i+1, rem-v, a+[v])
    return list(go(0,k,[]))


def rank(rows, p):
    piv = {}
    if p == 2:
        for row in rows:
            x = sum((v % 2) << i for i,v in row.items())
            while x:
                i=x.bit_length()-1
                if i not in piv:
                    piv[i]=x
                    break
                x ^= piv[i]
        return len(piv)
    for row in rows:
        a={i:v%p for i,v in row.items() if v%p}
        while a:
            i=max(a); t=a[i]
            if i not in piv:
                inv=pow(t,-1,p)
                piv[i]={j:w*inv%p for j,w in a.items()}
                break
            for j,w in piv[i].items():
                b=(a.get(j,0)-t*w)%p
                if b: a[j]=b
                else: a.pop(j,None)
    return len(piv)


def defect_rank(g,d,k,p):
    assert nx.is_connected(g)
    assert sorted(g)==list(range(len(d))) and min(d)>0
    st=states(d,k); N=len(st); idx={a:i for i,a in enumerate(st)}
    o=[]
    for e,b in combinations_with_replacement(g.edges(),2):
        ds=list(d)
        for u in e+b: ds[u]-=1
        if min(ds)<0: continue
        for a in states(ds,k-2):
            row=defaultdict(int)
            for i,j in product(range(2),repeat=2):
                v=list(a); v[e[i]]+=1; v[b[j]]+=1
                row[idx[tuple(v)]]+=(-1)**(i+j)
            o.append(row)
    # First-derivative quotient basis determined by component token counts.
    s=[{i:1 for i in range(N)}]
    for v in g:
        h=g.copy()
        if d[v]==1: h.remove_node(v)
        comps=[sorted(c) for c in nx.connected_components(h)]
        for y in (0,1):
            rows=defaultdict(dict)
            for i,a in enumerate(st):
                coeff=a[v] if y else d[v]-a[v]
                if not coeff: continue
                counts=tuple(sum(a[u] for u in c)-(y if v in c else 0) for c in comps)
                rows[counts][i]=coeff
            s.extend(rows.values())
    return N-rank(s,p)-rank(o,p)


def defect_formula(g,d,k):
    cuts=set(nx.articulation_points(g)); ans=0
    for b in nx.biconnected_components(g):
        if len(b)!=3 or not b<=cuts or any(d[u]!=1 for u in b): continue
        caps=[]
        for u in sorted(b):
            h=g.copy(); h.remove_node(u)
            main=nx.node_connected_component(h,next(iter(b-{u})))
            caps.append(sum(d[v] for v in h if v not in main))
        ans+=len(states([c-1 for c in caps],k-3))
    return ans


def triangle_state_test():
    """Independent scalar face/edge incidence rank, and multibox duplicate check."""
    count=0
    for c in product(range(5),repeat=3):
        for k in range(1,sum(c)+3):
            T=[a for a in product(*(range(v+1) for v in c)) if sum(a) in (k-2,k-1)]
            V={(i,a[i]) for a in T for i in range(3)}
            E=sorted({(i,a[i],j,a[j]) for a in T for i,j in ((0,1),(1,2),(0,2))})
            I={e:i for i,e in enumerate(E)}
            rows=[{I[0,a[0],1,a[1]]:1,I[1,a[1],2,a[2]]:1,I[0,a[0],2,a[2]]:-1} for a in T]
            h=nx.Graph(); h.add_nodes_from(V); h.add_edges_from(((i,x),(j,y)) for i,x,j,y in E)
            assert nx.is_connected(h)
            expected=0 if min(c)==0 else len(states([v-1 for v in c],k-3))
            for p in (2,3,5):
                rr=rank(rows,p)
                assert rr==len(T),(c,k,p,'H2')
                assert len(E)-len(V)+1-rr==expected,(c,k,p,'H1')
                count+=1
    # Duplicate state totals on every side, with different multiplicities.
    rng=Random(8505); dupcount=0
    for _ in range(100):
        c=tuple(rng.randrange(4) for _ in range(3)); k=rng.randrange(1,sum(c)+3)
        boxes=[[(a,j) for a in range(ci+1) for j in range(rng.randrange(1,4))] for ci in c]
        T=[a for a in product(*boxes) if sum(v[0] for v in a) in (k-2,k-1)]
        V={(i,a[i]) for a in T for i in range(3)}
        E=sorted({(i,a[i],j,a[j]) for a in T for i,j in ((0,1),(1,2),(0,2))})
        I={e:i for i,e in enumerate(E)}
        rows=[{I[0,a[0],1,a[1]]:1,I[1,a[1],2,a[2]]:1,I[0,a[0],2,a[2]]:-1} for a in T]
        expected=0 if min(c)==0 else len(states([v-1 for v in c],k-3))
        h=nx.Graph();h.add_nodes_from(V);h.add_edges_from(((i,x),(j,y)) for i,x,j,y in E)
        assert nx.is_connected(h)
        for p in (2,3,5):
            assert len(E)-len(V)+1-rank(rows,p)==expected,(c,k,p,'duplicate')
            dupcount+=1
    print('triangle state incidence: PASS',count,'scalar and',dupcount,'duplicate-total field sectors',flush=True)


def make_block_chain(t, share):
    g=nx.Graph(); last=None
    for i in range(t):
        start=len(g)
        if last is None or not share:
            a,b,c=start,start+1,start+2
        else:
            a,b,c=last,start,start+1
        g.add_edges_from(((a,b),(b,c),(c,a)))
        if last is not None and not share: g.add_edge(last,a)
        # every center has an external attachment (may share a cut).
        for u in (a,b,c): g.add_edge(u,len(g))
        last=c
    return g


def main():
    triangle_state_test()
    count=nonzero=0
    for g in nx.graph_atlas_g():
        if len(g)==0 or not nx.is_connected(g): continue
        g=nx.convert_node_labels_to_integers(g);d=[1]*len(g)
        for k in range(len(g)//2+1):
            expected=defect_formula(g,d,k)
            for p in (2,3):
                result=defect_rank(g,d,k,p)
                assert result==expected,(list(g.edges()),d,k,p,result,expected)
                count+=1;nonzero+=result>0
    print('atlas literal ranks: PASS',count,'field sectors,',nonzero,'positive',flush=True)
    rng=Random(8513); count=nonzero=0
    graphs=[make_block_chain(1,True),make_block_chain(2,True),make_block_chain(2,False)]
    # Extra leaves or random intra-region edges create varying exterior sizes.
    for _ in range(40):
        g=make_block_chain(1,True)
        for _ in range(rng.randrange(3)):
            v=rng.randrange(len(g));g.add_edge(v,len(g))
        graphs.append(g)
    for g in graphs:
        cap=[[1]*len(g)]
        if len(g)<=9:
            for _ in range(4):
                d=[1]*len(g)
                for v in rng.sample(list(g),rng.randrange(1,4)): d[v]+=rng.randrange(1,3)
                cap.append(d)
        for d in cap:
            for k in range(2,min(sum(d)//2+1,6)):
                expected=defect_formula(g,d,k)
                for p in (2,3,5):
                    result=defect_rank(g,d,k,p)
                    assert result==expected,(list(g.edges()),d,k,p,result,expected)
                    count+=1;nonzero+=result>0
    print('triangle-chain arbitrary capacities: PASS',count,'field sectors,',nonzero,'positive',flush=True)

if __name__=='__main__': main()

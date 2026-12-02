"""Finite diagnostics for the odd-PSD single-spare chronological lemma.

All graph edges lie between overlapping ordinary forcing intervals, or
are consecutive lane edges. The supplied ordinary chronological process
is checked directly; PSD rounds are computed from the component rule.
This is a diagnostic, not an exhaustive graph census or proof premise.
"""
import argparse
import random
from collections import Counter


def components(adj, white):
    todo = set(white)
    while todo:
        v = todo.pop()
        stack, cc = [v], {v}
        while stack:
            v = stack.pop()
            for w in adj[v] & todo:
                todo.remove(w)
                cc.add(w)
                stack.append(w)
        yield frozenset(cc)


def instance(rng, m, size):
    # Endpoint seeds on m long lanes, plus either an extra singleton lane
    # or an internal seed on one long lane. In both cases k=2m+1.
    lengths = [rng.randint(3, size) for _ in range(m)]
    extra = rng.randrange(2)
    if extra:
        lengths.append(1)
    lanes, label, index = [], {}, {}
    for i, length in enumerate(lengths):
        L = list(range(len(label), len(label)+length))
        lanes.append(L)
        for j, v in enumerate(L):
            label[v], index[v] = i, j
    adj = {v: set() for v in label}
    def edge(v,w):
        adj[v].add(w); adj[w].add(v)
    pos = [0]*len(lanes)
    birth, end, ordinary = {}, {}, []
    for L in lanes:
        birth[L[0]]=0
        for v,w in zip(L,L[1:]): edge(v,w)
    active = {L[0] for L in lanes}
    allowed = set()
    while True:
        for v in active:
            for w in active:
                if label[v]<label[w]: allowed.add((v,w))
        choices = [i for i,L in enumerate(lanes) if pos[i]+1<len(L)]
        if not choices: break
        i=rng.choice(choices); L=lanes[i]; v,w=L[pos[i]:pos[i]+2]
        pos[i]+=1; e=len(ordinary)+1
        end[v]=birth[w]=e; ordinary.append((v,w)); active.remove(v); active.add(w)
    for v in active: end[v]=len(ordinary)+1
    density=rng.uniform(.025,.40)
    for v,w in sorted(allowed):
        if extra and (label[v]==m or label[w]==m): continue
        if rng.random()<density: edge(v,w)
    seeds={v for L in lanes[:m] for v in (L[0],L[-1])}
    if extra:
        v=lanes[-1][0]
        edge(v,rng.choice([w for w in label if w not in seeds and w!=v]))
        seeds.add(v)
    else:
        seeds.add(rng.choice([v for v in label if v not in seeds]))
    blue={L[0] for L in lanes}
    for v,w in ordinary:
        assert v in blue and adj[v]-blue=={w}
        blue.add(w)
    assert blue==set(label)
    return lanes,label,index,birth,end,adj,seeds


def check_instance(data, m, counts):
    lanes,label,index,birth,end,adj,seeds=data
    white=set(label)-seeds
    roots=[(C,frozenset(seeds)) for C in components(adj,white)]
    nodes=[]
    def visit(C,P):
        idx=len(nodes); nodes.append(None)
        bd=set().union(*(adj[v]-C for v in C))
        # All neighbors outside a white component must be available.
        assert bd<=P and len(P)==2*m+1
        own={v for v in P if any(label[w]==label[v] for w in adj[v]&C)}
        width=len({label[v] for v in C})
        fragments=[]
        for i,L in enumerate(lanes):
            block=[]
            for v in L:
                if v in C: block.append(v)
                elif block: fragments.append(block); block=[]
            if block: fragments.append(block)
        assert width<=m and len(fragments)+width<=len(own)
        if width==m:
            counts['full_width_nodes']+=1
            assert len(fragments) in (m,m+1)
        chosen={}
        for v in sorted(P):
            N=adj[v]&C
            if len(N)==1:
                w=next(iter(N))
                # Prefer cross sources when multiple forces reach one target.
                if w not in chosen or label[v]!=label[w]: chosen[w]=v
        assert len(set(chosen.values()))==len(chosen)
        cross=[(v,w) for w,v in chosen.items() if label[v]!=label[w]]
        if width==m:
            assert len(cross)<=1
            if cross: assert len(fragments)==m and P-own=={cross[0][0]}
        if not chosen:
            nodes[idx]=(C,P,width,cross,[])
            return idx,False
        Q=(P-set(chosen.values()))|set(chosen)
        children=[]; ok=True
        for D in components(adj,C-set(chosen)):
            ci,success=visit(D,frozenset(Q)); children.append(ci); ok &= success
        nodes[idx]=(C,P,width,cross,children)
        return idx,ok
    success=True
    for C,P in roots:
        _,ok=visit(C,P); success &= ok
    counts['successful_graphs']+=int(success)
    for i,(C,P,width,cross,children) in enumerate(nodes):
        if width==m:
            assert sum(nodes[j][2]==m for j in children)<=1
    # Every full-width chain starts at a root or a node whose parent has
    # smaller width (the latter cannot arise because widths decrease).
    full_child={j for C,P,w,c,children in nodes if w==m for j in children if nodes[j][2]==m}
    for i,(C,P,width,cross,children) in enumerate(nodes):
        if width!=m or i in full_child: continue
        counts['full_width_chains']+=1
        chain=[]; cur=i
        while True:
            C,P,w,c,children=nodes[cur]
            if c: chain.append((C,c[0]))
            full=[j for j in children if nodes[j][2]==m]
            if not full: break
            cur=full[0]
        counts['cross_events']+=len(chain)
        counts['max_cross_events']=max(counts['max_cross_events'],len(chain))
        last_direction=None; same_block=set(); reversals=set(); prev_lane=None
        for (C,(v,w)),(D,(s,z)) in zip(chain,chain[1:]):
            B=label[w]
            retained=[x for x in D if label[x]==B]
            assert retained and label[s]==B and label[z]!=B
            if all(index[x]>index[w] for x in retained):
                direction=1
                assert index[s]<index[w] and end[s]<=birth[w]<end[v]
            elif all(index[x]<index[w] for x in retained):
                direction=-1
                assert index[s]>index[w] and birth[s]>=end[w]>birth[v]
            else:
                raise AssertionError('spare available while both fragments survive')
            counts['completed_cross_events']+=1
            if last_direction!=direction:
                same_block.clear()
                if last_direction is not None:
                    key=(last_direction,prev_lane,B)
                    assert key not in reversals
                    reversals.add(key)
                    counts['direction_reversals']+=1
            assert B not in same_block
            same_block.add(B)
            last_direction=direction; prev_lane=B
        assert len(chain)<=m*(2*m*(m-1)+1)+1


def main():
    p=argparse.ArgumentParser(); p.add_argument('--trials',type=int,default=3000); p.add_argument('--seed',type=int,default=180913); a=p.parse_args()
    rng=random.Random(a.seed); counts=Counter()
    for m in (2,3,4,5):
        for _ in range(a.trials):
            check_instance(instance(rng,m,12),m,counts)
            counts['graphs']+=1
    print('PASS',dict(counts))

if __name__=='__main__': main()

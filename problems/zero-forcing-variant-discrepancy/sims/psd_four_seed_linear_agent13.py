"""Finite diagnostics for the four-PSD-seed linear capacity theorem.
Generate ordinary interval-lane graphs, run actual PSD component schedules,
and check fragment charges, stable blocks, restricted two-lane potentials,
and three-lane spare transfer inequalities. Not a proof premise.
"""
import argparse
import random
from collections import Counter


def components(adj, vertices):
    todo = set(vertices)
    while todo:
        v = todo.pop(); stack = [v]; C = {v}
        while stack:
            for w in adj[stack.pop()] & todo:
                todo.remove(w); C.add(w); stack.append(w)
        yield frozenset(C)


def instance(rng, p):
    lengths = [rng.randint(1, 13) for _ in range(p)]
    if sum(lengths) < 4: lengths[0] += 4
    lanes, label, index = [], {}, {}
    for i, size in enumerate(lengths):
        L = list(range(len(label), len(label)+size)); lanes.append(L)
        for j, v in enumerate(L): label[v], index[v] = i, j
    adj = {v:set() for v in label}
    def edge(v,w): adj[v].add(w); adj[w].add(v)
    active = {L[0] for L in lanes}; pos = [0]*p
    birth = {v:0 for v in active}; end = {}; ordinary = []; allowed = set()
    for L in lanes:
        for v,w in zip(L,L[1:]): edge(v,w)
    while True:
        for v in active:
            for w in active:
                if label[v] < label[w]: allowed.add((v,w))
        choices = [i for i,L in enumerate(lanes) if pos[i]+1 < len(L)]
        if not choices: break
        i = rng.choice(choices); v,w = lanes[i][pos[i]:pos[i]+2]
        pos[i] += 1; e = len(ordinary)+1
        end[v] = birth[w] = e; ordinary.append((v,w)); active.remove(v); active.add(w)
    for v in active: end[v] = len(ordinary)+1
    density = rng.uniform(.015,.65)
    for v,w in sorted(allowed):
        if rng.random() < density: edge(v,w)
    blue = {L[0] for L in lanes}
    for v,w in ordinary:
        assert v in blue and adj[v]-blue == {w}
        blue.add(w)
    assert blue == set(label)
    if p <= 4 and rng.random()<.6:
        seeds = {rng.choice(L) for L in lanes}
        seeds.update(rng.sample(sorted(set(label)-seeds),4-len(seeds)))
    else:
        seeds = set(rng.sample(sorted(label),4))
    return lanes,label,index,birth,end,adj,seeds


def check_instance(data, counts):
    lanes,label,index,birth,end,adj,seeds = data
    k = len(seeds); p = len(lanes)
    tokens = {v: [] for v in label}
    for i,L in enumerate(lanes):
        tokens[L[0]].append((i,0)); tokens[L[-1]].append((i,1))
    def marks(C): return frozenset(z for v in C for z in tokens[v])
    def fragments(C):
        out=[]
        for L in lanes:
            run=[]
            for v in L:
                if v in C: run.append(v)
                elif run: out.append(run); run=[]
            if run: out.append(run)
        return out
    def internal(C): return sum(not tokens[f[0]] and not tokens[f[-1]] for f in fragments(C))
    def interior(v,C):
        L=lanes[label[v]]; i=index[v]
        return 0<i<len(L)-1 and L[i-1] in C and L[i+1] in C
    nodes=[]
    def visit(C,P,depth):
        q=len(nodes); nodes.append(None)
        bd=set().union(*(adj[v]-C for v in C))
        assert bd<=P and len(P)==k
        chosen={}
        for u in sorted(P):
            N=adj[u]&C
            if len(N)==1:
                v=next(iter(N))
                if v not in chosen or label[u]!=label[v]: chosen[v]=u
        chosen=sorted((v,u) for v,u in chosen.items())
        assert len({u for v,u in chosen})==len(chosen)
        D=set(C); I=0; ep=0
        for v,u in chosen:
            event=interior(v,D); I+=event; ep+=len(tokens[v])
            h=internal(D); D.remove(v)
            assert internal(D)<=h+event+len(tokens[v])
        Q=(P-{u for v,u in chosen})|{v for v,u in chosen}
        ch=[]; success=bool(chosen)
        if chosen:
            for D in components(adj,D):
                ci,ok=visit(D,frozenset(Q),depth+1); ch.append(ci); success &=ok
        nodes[q]=(C,P,depth,chosen,ch,I,ep)
        return q,success
    roots=[]; success=True
    for C in components(adj,set(label)-seeds):
        i,ok=visit(C,frozenset(seeds),1); roots.append(i); success &=ok
    counts['graphs']+=1; counts['successful_graphs']+=int(success)
    counts['nodes']+=len(nodes)
    marked={i for i,n in enumerate(nodes) if marks(n[0])}
    paths=[]; used=set()
    def path(i):
        seq=[]
        while True:
            assert i not in used; used.add(i); seq.append(i)
            ch=[j for j in nodes[i][4] if j in marked]
            if not ch: break
            for j in ch[1:]: path(j)
            i=ch[0]
        paths.append(seq)
    for i in roots:
        if i in marked: path(i)
    assert used==marked and len(paths)<=2*p
    # Charge all internal roots to fragment increases and endpoint deletions.
    M=[i for i in roots if i not in marked]
    for i in marked: M.extend(j for j in nodes[i][4] if j not in marked)
    I=sum(nodes[i][5] for i in marked)
    assert len(M)<=k-1+2*p+I
    assert sum(internal(nodes[i][0]) for i in roots)<=k-1
    if success:
        t=max((n[2] for n in nodes),default=0)
        for i in M:
            C,P,d,_,_,_,_=nodes[i]
            assert len(C)<=16*(t-d+1)
    # Good blocks have fixed labels, endpoint tokens, and present labels.
    exceptional=0; presence_changes=0; blocks=[]
    for seq in paths:
        block=[]
        for i,j in zip(seq,seq[1:]):
            C,P,_,chosen,_,_,_=nodes[i]; D,Q=nodes[j][:2]
            L={label[u] for u in P}; L2={label[u] for u in Q}
            first=any(set(lanes[label[v]])<=C for v,u in chosen)
            bad=first or marks(C)!=marks(D) or L!=L2
            pres={label[v] for v in C}&L; pres2={label[v] for v in D}&L2
            extra=not bad and pres!=pres2
            if bad or extra:
                exceptional+=bad; presence_changes+=extra
                if block: blocks.append(block); block=[]
            else: block.append((i,j))
        if block: blocks.append(block)
    assert exceptional<=12*p and presence_changes<=4*(exceptional+len(paths))
    assert len(blocks)<=70*p
    charged=0
    for block in blocks:
        C0,P0=nodes[block[0][0]][:2]
        L={label[v] for v in C0}&{label[u] for u in P0}
        w=len(L); counts[f'blocks_w{w}']+=1
        for i,j in block:
            C,P,_,chosen,_,_,_=nodes[i]
            assert all(label[v] in L for v,u in chosen)
            assert ({label[v] for v in C}&{label[u] for u in P})==L
        if w<=2:
            # Restricted graph includes initial whites on L and initial pool.
            S={v for v in C0 if label[v] in L}; white=set(S); blue=set(P0)
            def stats(R):
                B=set().union(*(adj[v]&blue for v in R))
                F=len(fragments(R)); e=len(marks(R)); x=sum(label[u] not in L for u in B)
                b=len(B); W=len({label[v] for v in R})
                assert b<=k and F+W-e<=b and x<=b-W
                return F,b+e+x
            def weight(st):
                F,z=st; return F*((1<<(z+1))-1)
            budget=sum(weight(stats(R)) for R in components(adj,white))
            assert budget<=(k+2)*((1<<(2*k+3))-1)
            events=0
            for i,j in block:
                C,P,_,chosen,_,_,_=nodes[i]
                for v,u in chosen:
                    R=next(R for R in components(adj,white) if v in R)
                    assert R<=C and u in blue and adj[u]&R=={v}
                    old=stats(R); event=interior(v,R)
                    if event:
                        assert label[u]!=label[v]
                        counts['restricted_interior_events']+=1
                        counts['restricted_external_events']+=label[u] not in L
                    white.remove(v); blue.add(v)
                    child=[stats(D) for D in components(adj,R-{v})]
                    assert all(z<=old[1]-event for F,z in child)
                    assert sum(F for F,z in child)<=old[0]+event
                    assert weight(old)-sum(weight(s) for s in child)>=event
                    events+=event
                # The actual path's sequential charge equals the restriction's.
            assert events==sum(nodes[i][5] for i,j in block)
            assert events<=budget
            counts['max_two_lane_events']=max(counts['max_two_lane_events'],events)
        elif w==3:
            cross=[]
            for i,j in block:
                C,P,_,chosen,_,_,_=nodes[i]
                c=[(u,v) for v,u in chosen if label[u]!=label[v]]
                assert len(c)<=1
                if c:
                    cross.append((C,c[0]))
                    own={u for u in P if any(label[u]==label[v] for v in adj[u]&C)}
                    assert P-own=={c[0][0]}
            counts['three_lane_cross_events']+=len(cross)
            for (C,(u,v)),(D,(s,z)) in zip(cross,cross[1:]):
                B=label[v]; e=sum(x[0]==B for x in marks(C))
                assert e==1 and label[s]==B and label[z]!=B
                retained=[x for x in D if label[x]==B]
                assert retained
                if all(index[x]>index[v] for x in retained):
                    assert index[s]<index[v] and end[s]<=birth[v]<end[u]
                else:
                    assert all(index[x]<index[v] for x in retained)
                    assert index[s]>index[v] and birth[s]>=end[v]>birth[u]
                counts['three_lane_completed_transfers']+=1
            assert len(cross)<=41
            counts['max_three_lane_crosses']=max(counts['max_three_lane_crosses'],len(cross))
        else:
            assert w==4
            assert all(label[u]==label[v] for i,j in block for v,u in nodes[i][3])
        charged+=sum(nodes[i][5] for i,j in block)
    assert I<=charged+k*(exceptional+presence_changes+len(paths))
    assert I<=70*p*(k+(k+2)*((1<<(2*k+3))-1))


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=2000); ap.add_argument('--seed',type=int,default=180914); args=ap.parse_args()
    rng=random.Random(args.seed); counts=Counter()
    for p in (2,3,4,5,6,8):
        for _ in range(args.trials): check_instance(instance(rng,p),counts)
    print('PASS',dict(counts))

if __name__=='__main__': main()

#!/usr/bin/env python3
"""Sharp disjoint strict-hyperedge diameter: all caps, literal swaps.
Uses strict_exchange_agent21.py for the local universal/one-buffer rotation.
Random and structured tests corroborate the unbounded proof, not replace it.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random
try:
    from strict_exchange_agent21 import State, tight, legal, fixture, short_core_fixture
except ModuleNotFoundError:  # standalone local reproduction layout
    from strict_exchange import State, tight, legal, fixture, short_core_fixture


def arcs(S):
    own = S.owner(); target = {a:i for i,b in enumerate(S.y) for a in b}
    return {a:(i,target[a]) for a,i in own.items() if i!=target[a]}


def directed_cycle(A):
    """One simple directed cycle in a finite graph, or None, no loops needed."""
    out=defaultdict(list)
    for a,(i,j) in A.items():out[i].append((a,j))
    color={}; parent={}
    # Iterative DFS, parent stores the edge entering a vertex.
    for root in list(out):
        if color.get(root,0):continue
        color[root]=1; stack=[(root,iter(out[root]))]
        while stack:
            i,it=stack[-1]
            try:a,j=next(it)
            except StopIteration:color[i]=2;stack.pop();continue
            if color.get(j,0)==0:
                color[j]=1;parent[j]=(i,a);stack.append((j,iter(out[j])))
            elif color[j]==1:
                rev=[a];z=i
                while z!=j:
                    z,b=parent[z];rev.append(b)
                return list(reversed(rev))
    return None


def decompose(A):
    A=dict(A);cycles=[]
    while A:
        C=directed_cycle(A);assert C is not None, A
        for a in C:del A[a]
        cycles.append(C)
    return cycles


def components(A):
    adj=defaultdict(list)
    for i,j in A.values():adj[i].append(j);adj[j].append(i)
    ids={}
    for v in adj:
        if v in ids:continue
        ids[v]=v; q=[v]
        for i in q:
            for j in adj[i]:
                if j not in ids:ids[j]=v;q.append(j)
    return ids


def path(A,src,dst):
    out=defaultdict(list)
    for a,(i,j) in A.items():out[i].append((a,j))
    parent={src:None};q=[src]
    for i in q:
        if i==dst:break
        for a,j in out[i]:
            if j not in parent:parent[j]=(i,a);q.append(j)
    assert dst in parent
    rev=[];i=dst
    while i!=src:i,a=parent[i];rev.append(a)
    return list(reversed(rev))


def downshift(S,C,H):
    own=S.owner()
    return any(a in H[own[a]] and C[j-1] not in H[own[a]] for j,a in enumerate(C))


def shorten_marked(S,C,H):
    own=S.owner()
    assert S.cycle_legal(C) and downshift(S,C,H)
    while len({own[a] for a in C})<len(C):
        seen={}
        for j,a in enumerate(C):
            i=own[a]
            if i in seen:p,q=seen[i],j;break
            seen[i]=j
        opts=[c for c in (C[p:q],C[q:]+C[:p])
              if len(c)>=2 and S.cycle_legal(c) and downshift(S,c,H)]
        assert opts,(C,p,q,H,S.x)
        C=opts[0]
    return C


def cheap_phase(S, first=None, force=None):
    cycles=[];states=[[b.copy() for b in S.x]]
    while True:
        if not cycles and first is not None:C=first
        elif force is not None and len(cycles)<len(force):C=force[len(cycles)]
        else:C=S.get_cycle(universal=True)
        if C is None:break
        w=S.wrong();assert S.rotate(C)==len(C)-1;assert S.wrong()==w-len(C)
        cycles.append(C);states.append([b.copy() for b in S.x])
    return cycles,states


def finish(S):
    for C in decompose(arcs(S)):
        # Used only when all residual transfers preserve their tight core.
        S.rotate(C)
    assert S.x==S.y


def topological(A):
    indeg=Counter();out=defaultdict(list);nodes=set()
    for i,j in A.values():out[i].append(j);indeg[j]+=1;nodes|={i,j}
    q=sorted(i for i in nodes if indeg[i]==0)
    for i in q:
        for j in out[i]:
            indeg[j]-=1
            if indeg[j]==0:q.append(j)
    assert len(q)==len(nodes)
    return q


def solve(x,y,hs,force=None,first=None):
    """Return branch, literal swaps, initial wrong count and cheap savings."""
    S=State(x,y,hs);W=S.wrong();r=S.r;k=S.k;T=r*k-W
    cycles,states=cheap_phase(S,first=first,force=force)
    g=len(cycles); active=[i for i in range(k) if S.x[i]!=S.y[i]]
    H=[tight(S.x[i],S.hs) if i in active else None for i in range(k)]
    assert all(H[i] is not None and not any(a in H[i] for a in S.x[i]-S.y[i]) for i in active)
    assert all(tight(S.y[i],S.hs)==H[i] for i in active)
    # A row completed or enough good cycles: no need for the final repair.
    if len(active)<k or T+g>=r or len({frozenset(H[i]) for i in active})<=1:
        finish(S);assert len(S.moves)<=r*(k-1)
        return 'ordinary',len(S.moves),W,W-len(S.moves)
    # All rows active with distinct final tight cores. Last increase into the
    # final H-tight band allows moving residual cycles before it.
    caps=[next(u for h,u in S.hs if h==H[i]) for i in range(k)]
    tau=[max([t+1 for t in range(g) if len(states[t][i]&H[i])<caps[i]]+[0]) for i in range(k)]
    R=decompose(arcs(S));own0={a:i for i,b in enumerate(x) for a in b}
    if any(tau):
        moved=defaultdict(list)
        for C in R:moved[max(tau[own0[a]] for a in C)].append(C)
        S=State(x,y,hs)
        for t,C in enumerate(cycles,1):
            for D in moved[t]:assert S.rotate(D)==len(D)-1
            assert S.rotate(C)==len(C)-1
        for D in moved[0]:S.rotate(D)
        assert S.x==S.y and len(S.moves)<=r*(k-1)
        return ('downshift-' if first is not None else '')+'dynamic',len(S.moves),W,W-len(S.moves)
    assert first is None, 'a seeded downshift must produce a dynamic or ordinary finish'
    # Every original row was tight in its target H throughout the cheap phase.
    # Start over and split the transfer graph by core/outside slots.
    S=State(x,y,hs);A=arcs(S)
    B={a:((i,a in H[i]),(j,a in H[j])) for a,(i,j) in A.items()}
    ids=components(B)
    for i in range(k):
        if (i,True) in ids and (i,False) in ids and ids[i,True]==ids[i,False]:
            C=shorten_marked(S,path(B,(i,True),(i,False)),H)
            assert downshift(S,C,H) and S.good_cycle(C)
            branch,n,w,savings=solve(x,y,hs,first=C)
            return 'slot-'+branch,n,w,savings
    p=[len((S.x[i]-S.y[i])&H[i]) for i in range(k)]
    if any(p[i]==0 for i in range(k)) or any(H[i]!=H[j] and ids[i,True]!=ids[j,True]
              for i,j in combinations(range(k),2)):
        for C in decompose(B):S.rotate(C)
        assert S.x==S.y and len(S.moves)<=r*(k-1)
        return 'separated',len(S.moves),W,W-len(S.moves)
    # All core slots in the same component, no outside slots there.
    assert len({ids[i,True] for i in range(k)})==1
    assert all(s[1]==t[1] for s,t in B.values())
    core={a:A[a] for a,(s,t) in B.items() if s[1]}
    outside={a:A[a] for a,(s,t) in B.items() if not s[1]}
    v=0
    F={a:core[a] for C in decompose(core) if any(core[a][0]==v for a in C) for a in C}
    assert sum(i==v for i,j in F.values())==p[v]
    while True:
        D=directed_cycle({a:(i,j) for a,(i,j) in F.items() if i!=v and j!=v})
        if D is None:break
        for a in D:del F[a]
    order=topological({a:(i,j) for a,(i,j) in F.items() if i!=v and j!=v})
    # Vertices of F whose only edges touch v are absent from this order;
    # add them (isolated in F-v) anywhere, e.g. first.
    verts={i for i,j in F.values()}|{j for i,j in F.values()}
    order=sorted(verts-{v}-set(order))+order
    j=next((i for i in order if H[i]!=H[v]),None)
    if j is None:j=next(i for i in range(k) if H[i]!=H[v])
    incoming=[a for a,(i,z) in F.items() if z==j]
    assert all(a in H[v]&H[j] for a in incoming)
    assert len(incoming)<=caps[v]+caps[j]-r-1
    rest={a:e for a,e in core.items() if a not in F}
    D=decompose(F);E=decompose(rest)
    assert len(D)==p[v]
    assert len(D)+len(E)+T>=r+1
    for C in D+E:assert S.rotate(C)==len(C)-1
    for C in decompose(outside):S.rotate(C)
    assert S.x==S.y and len(S.moves)<=r*(k-1)
    return 'core-first-cross',len(S.moves),W,W-len(S.moves)


def slot_fixture():
    # r=5, three disjoint cap-3 hyperedges, four rows per class.  Each of
    # four forced Hamiltonian phase-1 cycles visits three core rows and
    # one outside row of each class; all original/target rows are tight.
    r=5;k=12;groups=[list(range(4*g,4*g+4)) for g in range(3)]
    x=[set() for _ in range(k)];y=[set() for _ in range(k)];hs=[(set(),3) for _ in groups];force=[];a=0
    for t in range(4):
        c=[[i for i in G if i%4!=t] for G in groups];o=[G[t] for G in groups]
        order=c[0]+[o[1]]+c[2]+[o[0]]+c[1]+[o[2]]
        C=[]
        for i,j in zip(order,order[1:]+order[:1]):
            x[i].add(a);y[j].add(a);C.append(a)
            types={z//4 for z in (i,j) if z%4!=t};assert len(types)<=1
            for g in types:hs[g][0].add(a)
            a+=1
        force.append(C)
    for i in range(k):x[i].add(a);y[(i+1)%k].add(a);a+=1
    assert all(len(b)==r for b in x+y)
    return x,y,hs,force


def main():
    rng=random.Random(20261206);counts=Counter();n=0;overlap=0
    x,y,hs,f=slot_fixture();b,*_=solve(x,y,hs,force=f);assert b.startswith('slot-');counts['forced-'+b]+=1;n+=1
    for r,k in [(4,7),(5,11),(6,11),(7,13),(8,17)]:
        x,y,hs,f=short_core_fixture(r,k)
        b,*_=solve(x,y,hs,force=f);counts['forced-'+b]+=1;n+=1
    for r in range(3,8):
        for k in range(3,9):
            for ov in [False,True]:
                try:x,y,hs,f=fixture(r,k,overlap=ov)
                except AssertionError:continue
                b,*_=solve(x,y,hs,force=f);counts['forced-'+b]+=1;n+=1
    for r in range(3,11):
        for k in range(2,12):
            E=list(range(r*k))
            for it in range(150):
                hs=[]
                for _ in range(rng.randrange(2,9)):
                    u=r-1 if it%3==0 else rng.randrange(1,r)
                    h=set(rng.sample(E,min(len(E),u+rng.randrange(1,r+1))))
                    if all(len(h&g)<=u+v-r-1 for g,v in hs):hs.append((h,u))
                if not hs:continue
                a=[]
                for _ in range(80):
                    rng.shuffle(E);x=[set(E[i*r:(i+1)*r]) for i in range(k)]
                    if all(legal(b,hs,r) for b in x):a.append(x)
                    if len(a)==2:break
                if len(a)<2:continue
                x,y=a;b,*_=solve(x,y,hs);counts[b]+=1;n+=1
                if any(h&g for (h,u),(g,v) in combinations(hs,2)):overlap+=1
    print('PASS',n,'instances; random nonempty overlaps',overlap,'branches',dict(counts))

if __name__=='__main__':main()

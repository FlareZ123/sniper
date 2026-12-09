"""Finite closure + constructor for cacti with independent multi-cycle vertices.
Run with Python 3 and NetworkX; sibling check_disjoint_cycle_palette_agent54.py required.
The closure certificate covers arbitrary word lengths, not merely sampled graphs.
"""
from itertools import product
import random
import networkx as nx
import check_disjoint_cycle_palette_agent54 as old
C=range(3); W=old.W; T=range(8)
# Regular cycle types 0,1,2,3: d=2,3,>=4 even,>=5 odd.
# Hub cycle types 4,5,6,7: exactly 2 or at least 3 cycles, even/odd total degree.
# States (type, left port, right port, profile or marker, parity or None).
S=[(t,a,b,q,None) for d,a,b,q in old.S for t in ((2,3) if d==2 else (d,))]
for t in range(4,8):
    for z in C:
        x,y=[i for i in C if i!=z]
        for px in range(2):
            p=[0]*3; p[x]=px; p[y]=(t-px)%2
            for a,b in product(C,repeat=2):
                if a!=b and (t>=6 or z in (a,b)):
                    S.append((t,a,b,z,tuple(p)))
N=len(S)
assert N==213

def parity(s):
    t,a,b,q,_=s
    if W not in q:return tuple(x%2 for x in q)
    return tuple((t-sum(x for x in q if x!=W))%2 if x==W else x%2 for x in q)

def hubgood(z,p,s):
    q=s[3]
    return q[z]==1 or (q[z]==0 and parity(s)!=p)

def compatible(u,v):
    if u[2]!=v[1]:return False
    if u[0]>=4 and v[0]>=4:return False
    if u[0]>=4:return hubgood(u[3],u[4],v)
    if v[0]>=4:return hubgood(v[3],v[4],u)
    return old.good(u[3],v[3])

M=[tuple(sum(1<<j for j,v in enumerate(S) if v[0]==d and compatible(u,v)) for u in S) for d in T]
def bits(x):
    while x:
        b=x&-x; x-=b; yield b.bit_length()-1

def closure(two=False):
    # The Boolean tag records whether the word ends in a hub.
    if two:
        D={(old.mul(A,B),e>=4) for d,A in enumerate(M) for e,B in enumerate(M) if not(d>=4 and e>=4)}
    else:
        D={(M[d],d>=4) for d in T}
    Q=list(D); checks=0
    for A,hub in Q:
        for d,B in enumerate(M):
            if hub and d>=4:continue
            AB=old.mul(A,B); key=(AB,d>=4); checks+=1
            if key not in D:D.add(key);Q.append(key)
    return Q,checks

def regular_entry(s,parent,c):
    t,a,b,q,_=s
    if t>=4:return False
    used=old.cnt(a,b)[c]
    if not (used<2 if q[c]==W else used<q[c]):return False
    if parent[0]=='R':return old.good(parent[1],q)
    return hubgood(parent[1],parent[2],s)

def certify():
    Q,c1=closure(); Q2,c2=closure(True)
    assert len(Q)==124 and len(Q2)==116
    masks={}
    # Fixed hub marker 2, arbitrary parity, distinct cycle port pair.
    # The first and last interior vertices are regular.  Reversal and
    # color permutations give every ordered distinct pair and every marker.
    count=0
    for pp in product(range(2),repeat=2):
        p=(*pp,0)
        for a,b in ((0,1),(0,2),(1,2)):
            y=sum(1<<j for j,s in enumerate(S) if s[0]<4 and s[2]==b and hubgood(2,p,s))
            for d in range(4):
                x=sum(1<<j for j,s in enumerate(S) if s[0]==d and s[1]==a and hubgood(2,p,s))
                for A,hub in Q:
                    if hub:continue
                    assert any(A[i]&y for i in bits(x)),(p,a,b,d)
                    count+=1
    # Regular root in a cycle, entered by a bridge.  d cannot be 0.
    entries=0
    parents=[(('R',p),c) for p in old.P for c in C if p[c]>0]
    parents += [(('H',2,(*pp,0)),c) for pp in product(range(2),repeat=2) for c in (0,1)]
    for d in (1,2,3):
        masks={(p,c):sum(1<<j for j,s in enumerate(S) if s[0]==d and regular_entry(s,p,c)) for p,c in parents}
        for A,hub in Q2:
            D=old.diag(old.mul(A,M[d]));assert D
            for pc,x in masks.items():
                assert D&x,(d,pc)
                entries+=1
    return c1,c2,count,entries

def regular_type(d):return d-2 if d<=3 else 2+d%2

def hub_type(d,t):return (4 if t==2 else 6)+d%2

def solve(G):
    assert nx.is_connected(G) and len(G)>=3
    cycles=[tuple(c) for c in nx.cycle_basis(G)]
    which={v:[] for v in G}; cyclic=set()
    for ci,cyc in enumerate(cycles):
        for i,v in enumerate(cyc):
            which[v].append(ci)
            e=frozenset((v,cyc[i-1]));assert e not in cyclic;cyclic.add(e)
    H={v for v in G if len(which[v])>1}
    assert all(not (v in H and w in H) for v,w in G.edges)
    if not H:return old.solve(G)
    ty={v:(hub_type(G.degree(v),len(which[v])) if v in H else regular_type(G.degree(v))) for v in G if which[v]}
    lab={}; profiles={}; todo=[]; usedcycles=set()
    def put(v,w,c):
        e=frozenset((v,w));assert e not in lab;lab[e]=c
    def fill_regular(v,q,omit):
        assert v not in profiles;profiles[v]=('R',q)
        rest=list(q)
        for w in omit:rest[lab[frozenset((v,w))]]-=1
        assert min(rest)>=0
        children=[w for w in G[v] if w not in omit]
        labels=[c for c in C for _ in range(rest[c])]
        assert len(children)==len(labels)
        for w,c in zip(children,labels):
            put(v,w,c);todo.append(('bridge',w,v,c))
    def fill_hub(v,z,p,pc=None,ppair=None,pbridge=None):
        assert v not in profiles
        a,b=[i for i in C if i!=z]
        # Exactly two cycles have a marker incidence; all others have AB.
        # Parent pair, if fixed, is among these choices. Parent bridge is nonmarker.
        choices=[j for j in which[v] if j!=pc]
        marker_needed=2-int(ppair is not None and z in ppair)
        assert len(choices)>=marker_needed>=1
        cc=choices[:marker_needed];other=choices[marker_needed:]
        pairs={j:(a,b) for j in other}
        for j in cc:pairs[j]=(z,a)
        if pc is not None:pairs[pc]=ppair
        bridges=[w for w in G[v] if frozenset((v,w)) not in cyclic and (pbridge is None or w!=pbridge[0])]
        if G.degree(v)%2:
            lc=a if p[a]==0 else b
        else:lc=a
        counts=[0]*3
        for x,y in pairs.values():counts[x]+=1;counts[y]+=1
        counts[lc]+=len(bridges)
        if pbridge is not None:counts[pbridge[1]]+=1
        if counts[a]%2!=p[a]:
            j=cc[0];pairs[j]=(z,b);counts[a]-=1;counts[b]+=1
        assert counts[z]==2 and sum(counts)==G.degree(v) and tuple(x%2 for x in counts)==p
        profiles[v]=('H',z,p,tuple(counts))
        for j,pair in pairs.items():
            if j!=pc:todo.append(('cycle',j,v,pair))
        for w in bridges:
            put(v,w,lc);todo.append(('bridge',w,v,lc))
    def q_regular(s,v):
        t,a,b,q,_=s
        return old.actual((min(t,2),a,b,q),G.degree(v))
    def walk(word,starts,ends):
        # Dynamic programming with constant number of states and linear backpointer storage.
        reach=set(starts); back=[]
        for d in word:
            nxt={}
            for i in reach:
                for j in bits(M[d][i]):nxt.setdefault(j,i)
            back.append(nxt);reach=set(nxt)
        end=next((i for i in reach if i in ends),None)
        if end is None:return None
        out=[end]
        for nxt in reversed(back):out.append(nxt[out[-1]])
        return out[::-1]
    def set_cycle(ci,vs,ss,entrybridge=None):
        # Full cyclic state list (regular or hub). Every cycle edge is installed first.
        for k,v in enumerate(vs):put(v,vs[(k+1)%len(vs)],ss[k][2])
        for k,v in enumerate(vs):
            s=ss[k];omit={vs[k-1],vs[(k+1)%len(vs)]}
            if entrybridge is not None and v==entrybridge[0]:omit.add(entrybridge[1])
            if v in H:fill_hub(v,s[3],s[4],pc=ci,ppair=(s[1],s[2]))
            else:fill_regular(v,q_regular(s,v),omit)
    def root_cycle(ci,v,pair):
        assert ci not in usedcycles;usedcycles.add(ci)
        cyc=cycles[ci];j=cyc.index(v);vs=cyc[j+1:]+cyc[:j]
        _,z,p,_=profiles[v];a,b=pair
        starts=[i for i,s in enumerate(S) if s[0]==ty[vs[0]] and s[1]==a and hubgood(z,p,s)]
        ends={i for i,s in enumerate(S) if s[0]==ty[vs[-1]] and s[2]==b and hubgood(z,p,s)}
        path=walk([ty[w] for w in vs[1:]],starts,ends);assert path is not None
        ss=[S[i] for i in path]
        put(v,vs[0],a)
        for i,w in enumerate(vs):put(w,vs[i+1] if i+1<len(vs) else v,ss[i][2])
        for i,w in enumerate(vs):
            s=ss[i];omit={vs[i-1] if i else v,vs[i+1] if i+1<len(vs) else v}
            if w in H:fill_hub(w,s[3],s[4],pc=ci,ppair=(s[1],s[2]))
            else:fill_regular(w,q_regular(s,w),omit)
    def regular_cycle(ci,v,par,c,parent):
        assert ci not in usedcycles;usedcycles.add(ci)
        cyc=cycles[ci];j=cyc.index(v);vs=cyc[j+1:]+cyc[:j+1]
        for i,s in enumerate(S):
            if s[0]!=ty[v] or not regular_entry(s,parent,c):continue
            path=walk([ty[w] for w in vs],[i],{i})
            if path is not None:
                set_cycle(ci,vs,[S[k] for k in path[1:]],(v,par));return
        raise AssertionError('no entry cycle')
    v=min(H);fill_hub(v,2,(G.degree(v)%2,0,0))
    while todo:
        tag,*arg=todo.pop()
        if tag=='cycle':root_cycle(*arg);continue
        v,par,c=arg;parent=profiles[par]
        if v in H:
            assert parent[0]=='R';q=parent[1]
            z=next(i for i in C if i!=c and q[i] in (0,1))
            a,b=[i for i in C if i!=z]
            p=next(tuple(0 if i==z else k if i==a else (G.degree(v)-k)%2 for i in C) for k in range(2) if q[z]==1 or tuple(0 if i==z else k if i==a else (G.degree(v)-k)%2 for i in C)!=tuple(x%2 for x in q))
            fill_hub(v,z,p,pbridge=(par,c));continue
        if which[v]:
            P=('R',old.abstract(parent[1])) if parent[0]=='R' else parent[:3]
            regular_cycle(which[v][0],v,par,c,P);continue
        d=G.degree(v)
        if d==1:profiles[v]=('R',tuple(int(i==c) for i in C));continue
        if parent[0]=='R':q=old.child_profile(parent[1],c,d)
        else:
            z=parent[1];assert c!=z
            q=tuple(1 if i in (z,c) else d-2 for i in C)
        fill_regular(v,q,{par})
    assert len(lab)==G.number_of_edges() and len(profiles)==len(G)
    counts={v:tuple(sum(lab[frozenset((v,w))]==i for w in G[v]) for i in C) for v in G}
    from math import gcd
    for v in G:assert counts[v]==profiles[v][-1]
    for v,w in G.edges:assert gcd(*(abs(a-b) for a,b in zip(counts[v],counts[w])))==1,(v,w,counts[v],counts[w])
    return len(lab)

def random_graph(rng):
    G=nx.Graph();G.add_node(0);ct={0:0}
    for _ in range(rng.randint(1,35)):
        v=rng.choice(list(G));k=rng.choice([1,1,3,4,5,6,7,9])
        if k==1:
            w=len(G);G.add_edge(v,w);ct[w]=0;continue
        if ct[v]==1 and any(ct[w]>1 for w in G[v]):continue
        vs=[v]+list(range(len(G),len(G)+k-1));G.add_edges_from(zip(vs,vs[1:]+vs[:1]));ct[v]+=1
        for w in vs[1:]:ct[w]=1
    while len(G)<3:G.add_edge(0,len(G))
    return G

if __name__=='__main__':
    c1,c2,c3,c4=certify()
    rng=random.Random(5414);graphs=2000;edges=sum(solve(random_graph(rng)) for _ in range(graphs))
    print(f'PASS states={N} closure={c1}+{c2} hub_ports={c3} bridge_entries={c4} graphs={graphs} edges={edges}')

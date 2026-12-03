#!/usr/bin/env python3
"""All-order construction for normal form with K2 and K1,3 Q components.
The 3-coloring subroutine is exact backtracking for the diagnostic, not
an asserted polynomial implementation of Brooks's theorem.
"""
from collections import defaultdict
from itertools import combinations, product
from random import Random
from star_core_packing_agent47 import adjacency, components, core_order, cycle_word, verify, P


def maximal(g, M, initial=()):
    S=set(initial)
    assert S<=M and all(not (g[v]&S) for v in S)
    for v in sorted(M-S):
        if not (g[v]&S):S.add(v)
    assert all(v in S or g[v]&S for v in M)
    return S


def square(g):
    return {v:(g[v] | set().union(*(g[w] for w in g[v]))) - {v} for v in g}


def avoid_k4(C, vs, M, mate):
    """Independent dominating set of C[M], repairing a K4 if necessary."""
    S=maximal(C,M)
    if not S:return S
    B=set().union(*(C[v] for v in S))-S
    sq=square(C)
    def bad(B):
        return len(B)==4 and B<=M and all(
            y in sq[x] or mate[x]==y for x,y in combinations(B,2))
    if not bad(B):return S
    assert all(len(sq[x]&B)==2 and mate[x] in B-sq[x] for x in B)
    s=min(S);a,b=sorted(C[s]);assert a in B and b in B and b not in C[a] and mate[a]!=b
    initial={a,b}
    if len(S)==4:
        initial.add(min(x for x in S if not C[x]&{a,b}))
    S=maximal(C,M,initial)
    B=set().union(*(C[v] for v in S))-S
    assert not bad(B)
    return S


def runs(order,S):
    """Positive runs in cyclic order between independent selected vertices."""
    if not S:return []
    i=next(i for i,v in enumerate(order) if v in S)
    ans=[];run=[]
    for v in order[i+1:]+order[:i+1]:
        if v in S:
            assert run
            ans.append(run);run=[]
        else:run.append(v)
    assert not run
    return ans


def square_word(n,a,b):
    """Positive path word, endpoints fixed in 1..3; next-to-ends in 1..3."""
    assert a in (1,2,3) and b in (1,2,3)
    if n==3:
        assert a!=b
        return [a,next(x for x in (1,2,3) if x not in (a,b)),b]
    assert n>=5
    base=5+(n-5)%3
    templates={
      (5,True):(1,2,4,3,1), (5,False):(1,2,3,1,2),
      (6,True):(1,2,3,4,2,1), (6,False):(1,2,3,4,1,2),
      (7,True):(1,2,3,1,2,3,1), (7,False):(1,2,3,1,4,3,2),
    }
    w=list(templates[base,a==b])
    mapping={1:a,4:4}
    if a==b:
        mapping.update(zip((2,3),[x for x in (1,2,3) if x!=a]))
    else:
        mapping[2]=b;mapping[3]=next(x for x in (1,2,3) if x not in (a,b))
    w=[mapping[x] for x in w]
    while len(w)<n:
        x,y=w[:2];z=next(t for t in (1,2,3) if t not in (x,y))
        w=w[:2]+[z,x,y]+w[2:]
    assert len(w)==n and w[0]==a and w[-1]==b and w[1]<4 and w[-2]<4
    assert all(w[i]!=w[j] for i in range(n) for j in range(i+1,min(n,i+3)))
    return w


def three_color(H):
    c={}
    def rec():
        if len(c)==len(H):return True
        v=max((v for v in H if v not in c),key=lambda v:(len({c[w] for w in H[v] if w in c}),len(H[v]),-v))
        for a in range(1,4):
            if all(c.get(w)!=a for w in H[v]):
                c[v]=a
                if rec():return True
                del c[v]
        return False
    assert rec(), 'Brooks graph failed'
    return c


def dense_star3_color(G):
    D={v for v in G if len(G[v])==3};low=set(G)-D
    assert all(G[v]<=D and 1<=len(G[v])<=2 for v in low)
    C={v:G[v]&D for v in D}
    Q={v:set() for v in D};mid={};private={}
    for m in low:
        if len(G[m])==2:
            a,b=sorted(G[m]);assert (a,b) not in mid;mid[a,b]=m;Q[a].add(b);Q[b].add(a)
        else:private[next(iter(G[m]))]=m
    hubs={v for v in D if len(Q[v])==3}
    M=set();mate={};group={};cap={}
    for comp in components(Q):
        j=min(comp)
        for v in comp:group[v]=j
        if len(comp)==4:
            h=next(v for v in comp if v in hubs)
            assert Q[h]==set(comp)-{h} and all(len(Q[v])==1 for v in comp if v!=h)
            cap[j]=2
        elif len(comp)==2:
            a,b=comp;assert Q[a]=={b} and Q[b]=={a};M.update(comp);mate[a]=b;mate[b]=a;cap[j]=0
        else:
            assert len(comp)==1 and comp[0] in private;cap[j]=1
    assert all(len(C[v])==(0 if v in hubs else 2) for v in D)
    cycles=[];S_by=[];tasks=[];task_cycle=[]
    for comp in components(C):
        if len(comp)==1:continue
        order,cyc=core_order(C,comp);assert cyc
        k=len(cycles);cycles.append(order)
        S=avoid_k4(C,order,set(order)&M,mate);S_by.append(S)
        if S:
            for run in runs(order,S):
                if len(run)==4:
                    assert not (set(run[1:3])&M)
                    tasks.append(run[1:3]);task_cycle.append(k)
        elif len(order)==5:
            tasks.append(order);task_cycle.append(k)
    # Capacitated Hall matching on disjoint candidate slots.
    owners={}
    def augment(i,seen):
        for v in tasks[i]:
            j=group[v]
            for q in range(cap[j]):
                key=(j,q)
                if key in seen:continue
                seen.add(key)
                if key not in owners or augment(owners[key][0],seen):
                    owners[key]=(i,v);return True
        return False
    for i in range(len(tasks)):assert augment(i,set()),'capacitated Hall failed'
    for i,v in owners.values():S_by[task_cycle[i]].add(v)
    c={};B=set();active=[];S=set().union(*S_by) if S_by else set()
    for k,order in enumerate(cycles):
        z=S_by[k]
        assert all(not C[v]&z for v in z)
        c.update({v:0 for v in z})
        if not (set(order)&M):
            if z:
                assert len(order)==5 and len(z)==1
                c.update(zip([v for v in order if v not in z],P))
            else:c.update(zip(order,cycle_word(len(order))))
        else:
            active.append(k);B.update(set().union(*(C[v] for v in z))-z)
    assert M-S<=B
    sq=square(C)
    H={v:(sq[v]&B)|({mate[v]} if v in M and mate[v] in B else set()) for v in B}
    assert all(len(H[v])<=3 for v in H)
    assert not any(len(H[v])==3 and all(y in H[x] for x,y in combinations(H[v],2)) for v in H)
    c.update(three_color(H))
    for k in active:
        for run in runs(cycles[k],S_by[k]):
            if len(run)<=2:assert all(v in c for v in run);continue
            assert len(run)!=4 and all(v not in M for v in run[1:-1])
            w=square_word(len(run),c[run[0]],c[run[-1]])
            c.update(zip(run,w))
    def F(v):return {c[w] for w in C[v]|{v} if c[w]}
    for v in M:assert F(v)<= {1,2,3}
    for a,b in mid:
        if a in M:
            assert b in M
            if c[a] and c[b]:assert c[a]!=c[b];c[mid[a,b]]=0
            else:c[mid[a,b]]=4
    for h in sorted(hubs):
        Z=[z for z in Q[h] if not c[z]];R=[z for z in Q[h] if c[z]]
        assert len(Z)<=2
        def m(z):return mid[tuple(sorted((h,z)))]
        for z in R:c[m(z)]=0
        if not Z:c[h]=min(set(P)-{c[z] for z in R})
        elif len(Z)==1:
            z=Z[0];t=min(set(P)-F(z));c[m(z)]=t;c[h]=min(set(P)-{t}- {c[z] for z in R})
        else:
            x,y=Z;p=c[R[0]];A,B=F(x),F(y)
            assert len(A)==len(B)==2
            a=min(A-{p}) if A==B else min(set(P)-{p})
            c[h]=a
            opts=[(b,d) for b in sorted(set(P)-A-{a}) for d in sorted(set(P)-B-{a}) if b!=d]
            assert opts;c[m(x)],c[m(y)]=opts[0]
    for v,m in private.items():c[m]=0 if c[v] else min(set(P)-F(v))
    verify(G,c);return c


def generate(rng,lens,matching_rate):
    edges=[];slots=[];nxt=0
    for n in lens:
        vs=list(range(nxt,nxt+n));nxt+=n;slots+=vs
        edges += [(vs[i],vs[(i+1)%n]) for i in range(n)]
    rng.shuffle(slots)
    nm=int(len(slots)*matching_rate)//2
    for _ in range(nm):
        a,b=slots.pop(),slots.pop();edges += [(a,nxt),(b,nxt)];nxt+=1
    while len(slots)>=3:
        h=nxt;nxt+=1
        for _ in range(3):
            a=slots.pop();edges += [(h,nxt),(a,nxt)];nxt+=1
    for a in slots:edges.append((a,nxt));nxt+=1
    return adjacency(edges)


def main():
    checks=0
    for n in [3]+list(range(5,251)):
        for a,b in product((1,2,3),repeat=2):
            if n==3 and a==b:continue
            square_word(n,a,b);checks+=1
    for A,B in product(combinations(P,2),repeat=2):
        for p in P:
            A,B=set(A),set(B)
            a=min(A-{p}) if A==B else min(set(P)-{p})
            assert any(x!=y for x in set(P)-A-{a} for y in set(P)-B-{a});checks+=1
    rng=Random(47120302)
    num=0;verts=0
    for _ in range(1200):
        lens=[rng.choice([3,4,5,6,7,8,9,10,11,14,17,20]) for _ in range(rng.randrange(1,9))]
        g=generate(rng,lens,rng.random());dense_star3_color(g);num+=1;verts+=len(g)
    print(f'PASS local path/hub checks={checks}; random dense mixed cycle-star graphs={num}, vertices={verts}')

if __name__=='__main__':main()

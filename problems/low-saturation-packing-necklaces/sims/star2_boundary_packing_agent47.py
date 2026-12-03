#!/usr/bin/env python3
"""Boundary extension of the star-core theorem (see manuscript).
None means the sufficient endpoint/Hall conditions were not met, not a
counterexample. Standard-library diagnostic, not a complexity claim.
"""
from itertools import product, combinations
from random import Random
from star_core_packing_agent47 import adjacency, components, core_order, cycle_word, verify, P
from star3_dense_packing_agent47 import maximal, square, avoid_k4, runs, square_word, three_color

P3={1,2,3}; P4=set(P)

def pair_extension(ls):
    """Two adjacent centers with four leaf profiles, exact finite solver."""
    for a,b in product(range(5),repeat=2):
        if a==b:continue
        ms=[]
        for x,y,leaves in [(a,b,ls[:2]),(b,a,ls[2:])]:
            if x and any(v==x for v,F in leaves):break
            opts=[{0} if x and v else P4-set(F)-{x,y} for v,F in leaves]
            choices=[(u,v) for u,v in product(*opts) if not(u==v and u)]
            if not choices:break
            ms.append(choices[0])
        if len(ms)==2:return a,b,ms
    raise AssertionError(('pair extension',ls))

def boundary_color(G):
    D={v for v in G if len(G[v])==3};low=set(G)-D
    assert all(G[v]<=D and 1<=len(G[v])<=2 for v in low)
    C={v:G[v]&D for v in D};Q={v:set() for v in D};mid={};private={}
    for m in low:
        if len(G[m])==2:
            a,b=sorted(G[m]);assert (a,b) not in mid;mid[a,b]=m;Q[a].add(b);Q[b].add(a)
        else:private[next(iter(G[m]))]=m
    H3={v for v in D if len(Q[v])==3};T={v for v in D if len(Q[v])==2}
    M=set();L2=set();L3=set();mate={};group={};cap={}
    for comp in components(Q):
        j=min(comp)
        for v in comp:group[v]=j
        if len(comp)==4:
            h=next(v for v in comp if v in H3);assert Q[h]==set(comp)-{h}
            L3.update(Q[h]);cap[j]=2
        elif len(comp)==3:
            h=next(v for v in comp if v in T);assert Q[h]==set(comp)-{h}
            L2.update(Q[h]);mate.update({v:h for v in Q[h]});cap[j]=0
        elif len(comp)==2:
            a,b=comp;assert Q[a]=={b} and Q[b]=={a};M.update(comp);mate[a]=b;mate[b]=a;cap[j]=0
        else:
            assert len(comp)==1 and comp[0] in private;cap[j]=1
    assert all(len(C[v])==(0 if v in H3 else 1 if v in T else 2) for v in D)
    special=M|L2;orders=[];is_cycle=[];selected=[];active=[];short2=[];short4=[];tasks=[];task_comp=[];forced=set()
    for comp in components(C):
        if len(comp)==1:continue
        order,cyc=core_order(C,comp)
        if not cyc and len(order)==2:
            assert set(order)<=T;short2.append(order);continue
        k=len(orders);orders.append(order);is_cycle.append(cyc)
        if cyc:
            z=avoid_k4(C,order,set(order)&special,mate)
            if z:active.append(k)
            elif len(order)==5:tasks.append(order);task_comp.append(k)
        elif len(order)==4:
            if set(order[1:3])&L2:return None
            z=set();short4.append(k);active.append(k)
        else:
            assert len(order)==3 or len(order)>=5
            initial={order[1],order[-2]};forced.update(initial)
            z=maximal(C,(set(order)&special)|initial,initial);active.append(k)
        selected.append(z)
    # Decide short-four orientations when exactly one center has two zero arms.
    S=set().union(*selected) if selected else set()
    for k in short4:
        a,w,x,b=orders[k];both=[Q[v]<=S for v in (a,b)]
        if both[0]!=both[1]:
            v=w if both[0] else x;selected[k].add(v);forced.add(v)
        else:tasks.append([w,x]);task_comp.append(k)
    for v in forced:
        if v in L3:cap[group[v]]-=1
    if min(cap.values(),default=0)<0:return None
    # Matching candidates of the short-four tasks have independent capacity.
    for k in active:
        if k in short4:continue
        order=orders[k];z=selected[k]
        if is_cycle[k]:rr=runs(order,z)
        else:
            ids=[i for i,v in enumerate(order) if v in z]
            assert ids[0]==1 and ids[-1]==len(order)-2
            rr=[order[:ids[0]]]+[order[i+1:j] for i,j in zip(ids,ids[1:])]+[order[ids[-1]+1:]]
        for run in rr:
            if len(run)==4:
                assert not(set(run[1:3])&special)
                tasks.append(run[1:3]);task_comp.append(k)
    owners={}
    def augment(i,seen):
        for v in tasks[i]:
            j=group[v] if v not in M else ('M',v)
            for q in range(cap[j] if v not in M else 1):
                key=(j,q)
                if key in seen:continue
                seen.add(key)
                if key not in owners or augment(owners[key][0],seen):
                    owners[key]=(i,v);return True
        return False
    for i in range(len(tasks)):
        if not augment(i,set()):return None
    for i,v in owners.values():selected[task_comp[i]].add(v)
    S=set().union(*selected) if selected else set();assert all(not C[v]&S for v in S)
    c={v:0 for v in S};B=set();deferred2={v for p in short2 for v in p}
    for k,order in enumerate(orders):
        z=selected[k]
        if k in active:
            B.update(set().union(*(C[v] for v in z))-z)
            if k in short4:B.update({order[0],order[-1]})
        else:
            assert is_cycle[k] and not(set(order)&special)
            if z:assert len(order)==5 and len(z)==1;c.update(zip([v for v in order if v not in z],P))
            else:c.update(zip(order,cycle_word(len(order))))
    assert special-S<=B
    sq=square(C);H={v:(sq[v]&B)|(Q[v]&B) for v in B}
    assert all(len(H[v])<=3 for v in H)
    assert not any(len(H[v])==3 and all(y in H[x] for x,y in combinations(H[v],2)) for v in H)
    c.update(three_color(H))
    for k in active:
        if k in short4:continue
        order=orders[k];z=selected[k]
        if is_cycle[k]:rr=runs(order,z)
        else:
            ids=[i for i,v in enumerate(order) if v in z]
            rr=[order[:ids[0]]]+[order[i+1:j] for i,j in zip(ids,ids[1:])]+[order[ids[-1]+1:]]
        for run in rr:
            if len(run)<=2:assert all(v in c for v in run);continue
            assert len(run)!=4 and all(v not in special for v in run[1:-1])
            c.update(zip(run,square_word(len(run),c[run[0]],c[run[-1]])))
    def F(v):return {c[w] for w in C[v]|{v} if c[w]}
    assert all(F(v)<=P3 for v in special)
    assert all(len(F(v))==2 if not c[v] else len(F(v))<=2 for v in L2)
    double={t for t in T-deferred2 if Q[t]<=S};undominated={t for t in T-deferred2 if not C[t]&S}
    for t in undominated:
        if t in double:
            order=next(orders[k] for k in short4 if t in orders[k]);assert {order[0],order[-1]}<=double
    regular=double-undominated
    def missing(z):return next(iter(P3-F(z)))
    def bad(t):return all(missing(z)==c[t] for z in Q[t])
    # Repair bad regular centers. A newly created bad regular center has
    # the same old color, so the repair walk cannot revisit a center.
    repairs=0
    while True:
        fails={t for t in regular if bad(t)}
        if not fails:break
        t=min(fails);b=c[t];seen=set()
        while True:
            assert t not in seen and c[t]==b and bad(t);seen.add(t)
            assert len(H[t])==1
            x=next(iter(H[t]));w=next(iter(C[t]));c[t]=next(iter(P3-{b,c[x]}));repairs+=1
            assert not bad(t)
            after={u for u in regular if bad(u)}
            new=after-fails
            if not new:break
            assert len(new)==1;t=next(iter(new));assert c[t]==b
        assert len({u for u in regular if bad(u)})<len(fails)
    # Both-double short-four blocks: adjust x, then the two degree-one centers.
    for k in short4:
        order=orders[k]
        if order[2] in S:order=order[::-1]
        a,w,x,b=order;assert w in S and x not in S
        if b not in double:continue
        assert a in double and w not in L2 and x not in L2
        q=H[x]-{a,b};assert len(q)<=1
        kb=missing(min(Q[b]));c[x]=min(P3-{kb}-{c[v] for v in q})
        c[b]=min(P3-{kb,c[x]})
        opts=[v for v in P3-{c[x]} if any(missing(z)!=v for z in Q[a])];assert opts;c[a]=opts[0]
    assert all(not bad(t) for t in regular)
    for v in H:assert all(c[v]!=c[w] for w in H[v])
    def midpoint(a,b):return mid[tuple(sorted((a,b)))]
    for v in M:
        w=mate[v]
        if v<w:c[midpoint(v,w)]=0 if c[v] and c[w] else 4
    for t in sorted(T-deferred2):
        assert c[t] in P3
        Z=[z for z in Q[t] if not c[z]]
        for v in Q[t]-set(Z):c[midpoint(t,v)]=0;assert c[t]!=c[v]
        if len(Z)==1:c[midpoint(t,Z[0])]=4
        elif len(Z)==2:
            opts=[(a,b) for a,b in product(P4-F(t)-F(Z[0]),P4-F(t)-F(Z[1])) if a!=b];assert opts
            c[midpoint(t,Z[0])],c[midpoint(t,Z[1])]=opts[0]
    for a,b in short2:
        la=sorted(Q[a]);lb=sorted(Q[b]);ca,cb,ms=pair_extension([(c[v],F(v)) for v in la+lb]);c[a]=ca;c[b]=cb
        for t,ls,mcs in [(a,la,ms[0]),(b,lb,ms[1])]:
            for v,mc in zip(ls,mcs):c[midpoint(t,v)]=mc
    for h in H3:
        Z=[z for z in Q[h] if not c[z]];R=[z for z in Q[h] if c[z]];assert len(Z)<=2
        for z in R:c[midpoint(h,z)]=0
        if not Z:c[h]=min(P4-{c[z] for z in R})
        elif len(Z)==1:
            z=Z[0];t=min(P4-F(z));c[midpoint(h,z)]=t;c[h]=min(P4-{t}-{c[z] for z in R})
        else:
            x,y=Z;p=c[R[0]];A,B=F(x),F(y);a=min(A-{p}) if A==B else min(P4-{p});c[h]=a
            opts=[(b,d) for b,d in product(P4-A-{a},P4-B-{a}) if b!=d];assert opts;c[midpoint(h,x)],c[midpoint(h,y)]=opts[0]
    for v,m in private.items():c[m]=0 if c[v] else min(P4-F(v))
    verify(G,c);return c,repairs

def generate(rng,cycles,paths,rate):
    edges=[];slots=[];centers=[];nxt=0
    for n in cycles:
        vs=list(range(nxt,nxt+n));nxt+=n;slots+=vs;edges += [(vs[i],vs[(i+1)%n]) for i in range(n)]
    for n in paths:
        vs=list(range(nxt,nxt+n));nxt+=n;slots+=vs[1:-1];centers += [vs[0],vs[-1]];edges += list(zip(vs,vs[1:]))
    if len(slots)<2*len(centers):return None
    rng.shuffle(slots)
    for h in centers:
        for _ in range(2):
            a=slots.pop();edges += [(h,nxt),(a,nxt)];nxt+=1
    nm=int(len(slots)*rate)//2
    for _ in range(nm):
        a,b=slots.pop(),slots.pop();edges += [(a,nxt),(b,nxt)];nxt+=1
    while len(slots)>=3:
        h=nxt;nxt+=1
        for _ in range(3):
            a=slots.pop();edges += [(h,nxt),(a,nxt)];nxt+=1
    for a in slots:edges.append((a,nxt));nxt+=1
    return adjacency(edges)

def main():
    profiles=[(0,frozenset(a)) for a in combinations(P3,2)]+[(a,frozenset({a}|set(b))) for a in P3 for r in range(2) for b in combinations(P3-{a},r)]
    for ls in product(profiles,repeat=4):pair_extension(ls)
    rng=Random(47120303);ok=rej=vertices=repairs=0
    for _ in range(2500):
        lens=[rng.choice([3,4,5,6,7,8,9,10,11,14,17,20]) for _ in range(rng.randrange(1,8))]
        paths=[rng.choice([2,3,4,5,6,7,8,9,10,11,14]) for _ in range(rng.randrange(1,7))]
        g=generate(rng,lens,paths,rng.random())
        if g is None:continue
        result=boundary_color(g)
        if result is None:rej+=1
        else:ok+=1;vertices+=len(g);repairs+=result[1]
    print(f'PASS pair profiles={len(profiles)**4}; mixed graphs={ok}, vertices={vertices}, center repairs={repairs}, sufficient-condition rejections={rej}')
if __name__=='__main__':main()

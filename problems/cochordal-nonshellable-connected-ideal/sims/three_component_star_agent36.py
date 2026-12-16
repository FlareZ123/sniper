#!/usr/bin/env python3
"""Diagnostics for the exceptional-star three-component theorem.

Checks core inequalities exhaustively, then tests the extended forest shelling
lemma on abstract relative complexes with unsupported marked edges, and tests
literal graph-realizable common-good complexes from seeded random input.
No finite computation is a premise of the analytic theorem.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random


def comps(vs, edges):
    left = set(vs)
    adj = defaultdict(set)
    for a,b in edges:
        adj[a].add(b); adj[b].add(a)
    out = []
    while left:
        a = min(left); left.remove(a); cc = {a}; stack = [a]
        while stack:
            b = stack.pop()
            new = left & adj[b]
            left -= new; cc |= new; stack.extend(new)
        out.append(cc)
    return out


def connected(vs, edges):
    return len(comps(vs, edges)) == 1


def core_shapes(n):
    yield 'path', [(i,i+1) for i in range(n-1)]
    for lens in product(range(1,n),repeat=3):
        if sum(lens) != n-1 or sorted(lens) != list(lens): continue
        es=[]; nxt=1
        for l in lens:
            prev=0
            for _ in range(l): es.append((prev,nxt)); prev=nxt; nxt+=1
        yield 'claw',es
    for lens in product(range(n),repeat=3):
        if sum(lens) != n-3 or sorted(lens) != list(lens): continue
        es=[(0,1),(0,2),(1,2)]; nxt=3
        for j,l in enumerate(lens):
            prev=j
            for _ in range(l): es.append((prev,nxt)); prev=nxt; nxt+=1
        yield 'triangle',es


def core_test():
    ct=Counter()
    for n in range(5,13):
        V=set(range(n))
        for kind,es in core_shapes(n):
            def cc(rem):
                live=V-set(rem)
                return comps(live,[e for e in es if set(e)<=live])
            leaf=[p for p in V if len(cc([p]))==1]
            patterns=[({leaf[0]},{leaf[1]},set(S)) for s in range(1,n+1) for S in combinations(V,s)] if kind=='path' else [tuple({p} for p in leaf)]
            for pat in patterns:
                if kind=='path':
                    b=min(pat[2]) if len(pat[2])<=2 else min(V)
                elif kind=='claw': b=0
                else: b=min(V)
                ct['patterns']+=1
                for p in V-{b}:
                    m=len(cc([p])); t=sum(R<={p} for R in pat)
                    assert (m==1 and t<=1) or (m==2 and t==0),(kind,n,pat,b,p,m,t)
                    ct['one-mark']+=1
                for p,q in combinations(V-{b},2):
                    m=len(cc([p,q])); t=sum(R<={p,q} for R in pat)
                    assert m+t<=3,(kind,n,pat,b,p,q,m,t)
                    ct['two-mark']+=1
                near_b=[]
                for p in V-{b}:
                    for S in cc([p]):
                        if len(S)!=1: continue
                        q=next(iter(S))
                        if q==b: near_b.append(p); continue
                        m=len(cc([p,q]));t=sum(R<={p,q} for R in pat)
                        assert m+t<=2,(kind,n,pat,b,p,q,m,t)
                        ct['near-leaf']+=1
                assert len(near_b)<=1
    return ct


def rank2(vs):
    piv={}
    for v in vs:
        while v:
            b=v.bit_length()-1
            if b in piv: v^=piv[b]
            else: piv[b]=v;break
    return len(piv)


def faces(tris):
    return {tuple(s) for t in tris for k in (1,2,3) for s in combinations(t,k)}


def attach(old,t):
    singles={v for v in t if (v,) in old}
    ridges=[set(e) for e in combinations(t,2) if e in old]
    return bool(ridges) and singles<=set.union(*ridges)


def cycle_span_and_states(tris,H,P):
    H,P=set(H),set(P); horiz=defaultdict(list); vert=defaultdict(list); marked=[]; A=[]
    for t in sorted(tris):
        m=tuple(v for v in t if v in P); ext=[v for v in t if v in H]
        if not m: A.append(t)
        elif len(m)==1: horiz[m[0]].append((ext[0],ext[1],t))
        elif len(m)==2: vert[m].append((ext[0],t))
        else: marked.append(t)
    E=set(vert)|{e for t in marked for e in combinations(t,2)}
    labels={p for e in E for p in e}|set(horiz)
    states=defaultdict(set)
    for p,ls in horiz.items():
        for u,v,t in ls: states[p]|={u,v}
    for (p,q),ls in vert.items():
        for u,t in ls: states[p].add(u);states[q].add(u)
    if not labels or not connected(labels,E) or not any(horiz.values()): return None
    nodes={(p,u) for p in labels for u in states[p]}
    if not nodes:return None
    color={e:i for i,e in enumerate(sorted(E))}; ga=defaultdict(list)
    def add(a,b,z): ga[a].append((b,z));ga[b].append((a,z))
    for p,ls in horiz.items():
        for u,v,_ in ls: add((p,u),(p,v),0)
    for (p,q),ls in vert.items():
        for u,_ in ls:add((p,u),(q,u),1<<color[p,q])
    root=min(nodes);dist={root:0};stack=[root];cycles=[]
    while stack:
        a=stack.pop()
        for b,z in ga[a]:
            if b not in dist:dist[b]=dist[a]^z;stack.append(b)
            else:cycles.append(dist[a]^dist[b]^z)
    if set(dist)!=nodes:return None
    tv=[sum(1<<color[e] for e in combinations(t,2)) for t in marked]
    target=len(E)-len(labels)+1
    if rank2(cycles+tv)!=target:return None
    return A,horiz,vert,marked,E,labels,states,target-rank2(cycles)


def forest_shell(tris,H,P):
    """Construct the extended forest relative shelling, with exact attachments."""
    data=cycle_span_and_states(tris,H,P)
    if data is None:return None
    A,hor,ver,C,E,P,states,deficit=data
    ready={p for p in P if hor[p] and connected(states[p],[(u,v) for u,v,_ in hor[p]])}
    # The lemma only requires a ready subset. Remove labels incident to an
    # unsupported ready-ready edge, choosing a deterministic endpoint.
    for p,q in sorted(E-set(ver)):
        if p in ready and q in ready: ready.remove(p)
    bad=P-ready
    BEs={e for e in E if set(e)<=bad}; Fs=comps(bad,BEs)
    if len(BEs)!=len(bad)-len(Fs):return None
    for F in Fs:
        if not any(states[p] for p in F) and not any(len(set(t)&F)==1 for t in C):return None
    old=faces(A);app=set(A)
    def add(t):
        if t in app:return
        assert attach(old,t),('illegal',t,sorted(app),ready,bad)
        app.add(t);old.update(faces([t]))
    def act(p,u):return tuple(sorted((p,u))) in old
    def edgeact(e):return e in old
    for p in sorted(ready):
        add(hor[p][0][2])
        while any(t not in app for _,_,t in hor[p]):
            hit=False
            for u,v,t in hor[p]:
                if t not in app and (act(p,u) or act(p,v)):add(t);hit=True
            assert hit
    for e in sorted(E):
        if set(e)<=ready:
            assert e in ver
            for _,t in ver[e]:add(t)
    member={};g_of={};glabel=defaultdict(list);gcolors=defaultdict(set);cg={}
    def newgroup(p,coords):
        i=len(member);member[i]=(p,set(coords));glabel[p].append(i)
        for u in coords:g_of[p,u]=i
        return i
    cross=[e for e in sorted(E) if len(set(e)&bad)==1]
    for p in sorted(bad):
        links=[(u,v) for u,v,_ in hor[p]]
        for e in cross:
            if p in e and e in ver:
                us=[u for u,_ in ver[e]]
                links += [(us[0],u) for u in us[1:]]
        for U in comps(states[p],links):newgroup(p,U)
    for e in cross:
        p=next(x for x in e if x in bad)
        if e in ver:
            g=g_of[p,ver[e][0][0]]
            assert all(g_of[p,u]==g for u,_ in ver[e])
        else:g=newgroup(p,[])
        cg[e]=g;gcolors[g].add(e)
    bl=[]
    for p,q in sorted(BEs):
        for u,t in ver.get((p,q),[]):bl.append((g_of[p,u],g_of[q,u],t))
    Us=comps(member,[(a,b) for a,b,_ in bl]);uco={g:i for i,U in enumerate(Us) for g in U}
    W=[]
    for t in C:
        xs=[e for e in combinations(t,2) if e in cg]
        if xs:
            assert len(xs)==2
            W.append((uco[cg[xs[0]]],uco[cg[xs[1]]],xs[0],xs[1],t))
    done=set();doneU=set()
    def saturate(g):
        p,S=member[g]
        if not S:
            assert len(gcolors[g])==1 and all(edgeact(e) for e in gcolors[g]);done.add(g);return
        assert any(act(p,u) for u in S)
        while True:
            before=len(app)
            for u,v,t in hor[p]:
                if u in S and v in S and (act(p,u) or act(p,v)):add(t)
            for e in sorted(gcolors[g]):
                for u,t in ver[e]:
                    if act(p,u) or edgeact(e):add(t)
            if len(app)==before:break
        assert all(act(p,u) for u in S)
        assert all(edgeact(e) for e in gcolors[g])
        done.add(g)
    def flood(i,g):
        saturate(g)
        while not Us[i]<=done:
            hit=False
            for a,b,t in bl:
                if a in done and b in Us[i]-done:add(t);saturate(b);hit=True
                elif b in done and a in Us[i]-done:add(t);saturate(a);hit=True
            assert hit
        doneU.add(i)
    def seed(e):
        assert edgeact(e)
        if e in ver:add(ver[e][0][1])
        g=cg[e];flood(uco[g],g)
    for F in Fs:
        group_ids={g for p in F for g in glabel[p]};uu={uco[g] for g in group_ids}
        e=next((e for e in cross if set(e)&F and e in ver),None)
        if e is not None:add(ver[e][0][1]);seed(e)
        elif any(states[p] for p in F):
            assert not ready
            p=next(p for p in F if hor[p]);u,v,t=hor[p][0];add(t);g=g_of[p,u];flood(uco[g],g)
        else:
            t=next(t for t in C if len(set(t)&F)==1);add(t)
            e=next(e for e in combinations(t,2) if e in cg);seed(e)
        while not uu<=doneU:
            hit=False
            for a,b,e1,e2,t in W:
                if b in doneU and a in uu-doneU:a,b,e1,e2=b,a,e2,e1
                if a in doneU and b in uu-doneU:
                    assert edgeact(e1);add(t);seed(e2);hit=True
            assert hit,('W disconnected',F,uu,doneU,W)
    for t in sorted(tris):add(t)
    assert app==set(tris)
    return len(E-set(ver)),sum(not states[p] for p in P),len(bad),deficit


def abstract_test():
    rng=Random(36031205);ct=Counter()
    # Explicit pure marked ear with no vertical or horizontal state.
    H=set(range(3));P={3,4,5}
    t=set(combinations(H,3))|{(0,1,3),(0,1,4),(0,3,4),(3,4,5)}
    ans=forest_shell(t,H,P);assert ans and ans[:2]==(2,1),ans
    ct['explicit phantom-only']=1
    # Explicit unsupported bad-bad edge (triangle relation starts new bad label).
    H=set(range(4));P={4,5,6,7}
    t=set(combinations(H,3))|{(0,1,4),(1,2,4),(2,3,4),(0,1,7),(1,2,7),(2,3,7),
                            (0,4,5),(3,6,7),(0,4,7),(4,5,6),(4,6,7)}
    # This is admissible only when its signed cycle space is spanned; test if so.
    a=forest_shell(t,H,P)
    assert a is not None, a
    ct['explicit bad-bad']=1
    for _ in range(30000):
        h=rng.randint(3,6);m=rng.randint(3,8);H=set(range(h));P=set(range(h,h+m))
        want_bad=set(rng.sample(sorted(P),rng.randint(0,m)));E=set();be=[]
        t=set(combinations(sorted(H),3))
        for p in P:
            if p not in want_bad:
                for j in range(1,h):t.add((rng.randrange(j),j,p))
            else:
                for u,v in combinations(sorted(H),2):
                    if rng.random()<0.13:t.add((u,v,p))
        for p,q in combinations(sorted(P),2):
            if rng.random()>0.6:continue
            if {p,q}<=want_bad:
                if any({p,q}<=s for s in comps(want_bad,be)):continue
                be.append((p,q))
            E.add((p,q))
            if rng.random()<0.68:
                for u in rng.sample(sorted(H),rng.randint(1,h)):t.add((u,p,q))
        for tri in combinations(sorted(P),3):
            if all(e in E for e in combinations(tri,2)) and rng.random()<0.65:t.add(tri)
        a=forest_shell(t,H,P)
        if a:
            un,s,b,d=a;ct['constructed']+=1;ct['unsupported']+=un>0;ct['no-state marks']+=s>0;ct['bad marks']+=b>0;ct['C-span needed']+=d>0
            ct['max unsupported']=max(ct['max unsupported'],un)
    return ct


def cm2(tris):
    """Independent exact two-dimensional Cohen--Macaulay test over F2."""
    if not tris: return False
    verts={x for t in tris for x in t}; edges={e for t in tris for e in combinations(t,2)}
    if not connected(verts,edges):return False
    for v in verts:
        le=[tuple(x for x in t if x!=v) for t in tris if v in t]
        if not connected({x for e in le for x in e},le):return False
    ei={e:i for i,e in enumerate(sorted(edges))}
    return rank2(sum(1<<ei[e] for e in combinations(t,2)) for t in tris)==len(edges)-len(verts)+1


def relative_search(tris,H):
    """Exact shell search: saturate all legal old-vertex facets, then branch.

    Adding a legal facet without adding a vertex cannot spoil a later legal
    attachment. Thus all choices concern the next new marked vertex.
    """
    ts=sorted(tris);H=set(H);A=[t for t in ts if set(t)<=H]
    assert A
    n=max(max(t) for t in ts)+1
    E={e:i for i,e in enumerate(sorted({e for t in ts for e in combinations(t,2)}))}
    masks=[(sum(1<<v for v in t),tuple(1<<E[e] for e in combinations(t,2))) for t in ts]
    em=[sum(e) for _,e in masks]; vm=[v for v,_ in masks]
    done=sum(1<<i for i,t in enumerate(ts) if t in A);allmask=(1<<len(ts))-1
    V=0;ed=0
    for i,t in enumerate(ts):
        if done>>i&1:V|=vm[i];ed|=em[i]
    # All exterior faces are already in A.
    for i,t in enumerate(ts):
        for v in t:
            if v in H:assert V>>v&1
        for e in combinations(t,2):
            if set(e)<=H:assert ed>>E[e]&1
    memo=set();calls=0
    def rec(V,ed,done):
        nonlocal calls
        calls+=1;added=[]
        while True:
            start=done
            for i,(v,e) in enumerate(masks):
                if done>>i&1 or v&~V:continue
                if sum(bool(ed&x) for x in e)>=2:
                    done|=1<<i;ed|=em[i];added.append(i)
            if start==done:break
        if done==allmask:return added
        key=(V,ed)
        if key in memo:return None
        memo.add(key)
        for i,(v,e) in enumerate(masks):
            if done>>i&1 or (v&~V).bit_count()!=1:continue
            if not any(ed&x for x in e):continue
            ans=rec(V|v,ed|em[i],done|1<<i)
            if ans is not None:return added+[i]+ans
        return None
    ans=rec(V,ed,done)
    if ans is None:return None,calls
    old=faces(A);seen=set(A)
    for i in ans:
        t=ts[i];assert t not in seen and attach(old,t),(t,old)
        seen.add(t);old.update(faces([t]))
    assert seen==set(ts)
    return len(ans),calls


def graph_test(trials=12000):
    rng=Random(36031206);ct=Counter()
    for _ in range(trials):
        p=rng.randint(5,8);P=set(range(p));kind,pe=rng.choice(list(core_shapes(p)))
        pc=[v for v in P if connected(P-{v},[e for e in pe if v not in e])]
        if kind=='path':
            S=set(rng.sample(sorted(P),rng.randint(1,p)))
            root=[{pc[0]},{pc[1]},S];b=min(S) if len(S)<=2 else min(P)
        else:root=[{v} for v in pc];b=0
        n=p;branches=[];edges=list(pe)
        for j in range(3):
            k=rng.randint(1,3);B=list(range(n,n+k));n+=k;branches.append(B)
            for i in range(1,k):edges.append((B[rng.randrange(i)],B[i]))
            for x,y in combinations(B,2):
                if rng.random()<0.18:edges.append((x,y))
            # Local attachments preserve many minimum transversals, while the
            # wide option explores possible shortcuts and multiple terminals.
            anchor=rng.randrange(p)
            pool=[v for v in P if abs(v-anchor)<=rng.choice((0,1,2,p))]
            for x in B:
                for y in pool:
                    if rng.random()<0.35:edges.append((y,x))
            if not any(x in P and y in B for x,y in edges):edges.append((anchor,rng.choice(B)))
            for R in root:
                for x in B:
                    if rng.random()<0.055:R.add(x)
        adj=[0]*n
        for x,y in edges:adj[x]|=1<<y;adj[y]|=1<<x
        R=[sum(1<<x for x in S) for S in root];full=(1<<n)-1
        def good(mask):
            if not all(mask&r for r in R):return False
            reached=mask&-mask;todo=reached
            while todo:
                v=todo&-todo;todo^=v;nb=adj[v.bit_length()-1]&mask&~reached
                reached|=nb;todo|=nb
            return reached==mask
        # Any smaller connected transversal grows to size p-1 inside K.
        if any(good(sum(1<<v for v in S)) for S in combinations(range(n),p-1)):continue
        ct['minimum transversals']+=1
        tris={t for t in combinations(range(n),3) if good(full^sum(1<<v for v in t))}
        if not cm2(tris):continue
        ct['CM']+=1
        H=set(range(p,n));A={t for t in tris if set(t)<=H}
        C={t for t in tris if set(t)<=P};V={tuple(v for v in t if v in P) for t in tris if len(set(t)&P)==2}
        unsupported={e for t in C for e in combinations(t,2)}-V
        for e in unsupported:
            assert b in e or sum(set(e)<=set(t) for t in C)==1
        ct['unsupported edges']+=bool(unsupported)
        ct['multiple unsupported C']+=any(sum(set(e)<=set(t) for t in C)>1 for e in unsupported)
        ct['max unsupported']=max(ct['max unsupported'],len(unsupported))
        ans,calls=relative_search(tris,H)
        assert ans is not None,(kind,p,edges,root,tris)
        ct['literal shellings']+=1;ct['relative facets']+=ans;ct['search nodes']+=calls
        ct['max search nodes']=max(ct['max search nodes'],calls)
    return ct

if __name__=='__main__':
    for f in (core_test,abstract_test,graph_test):print(f.__name__,dict(f()),flush=True)
    print('PASS',flush=True)

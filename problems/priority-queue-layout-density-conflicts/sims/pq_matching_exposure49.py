#!/usr/bin/env python3
"""Canonical minimum crossing covers, exact weighted last-pivot List-3.
Requires pq_palette_reset49.py and pq_unscoped_exposure49.py.
normal=True counts safe-gap-normalized colorings, preserving feasibility only.
"""
from collections import defaultdict,deque
from itertools import product,combinations
import random
from pq_palette_reset49 import graph,setup,add,m_add,m_mul,brute
from pq_unscoped_exposure49 import (gap_data,feasible_extrema,possible_extrema,
    eligible,normalized_color,exposure_width,brute_normal)


def canonical_cover(k,edges):
    """Largest separation among minimum covers of bipartite crossing graph.
    edges are ordered left<k<=right. Exact max matching + reverse residual BFS.
    """
    adj=defaultdict(list); rev=defaultdict(list)
    for u,v in edges:
        assert u<k<=v
        adj[u].append(v); rev[v].append(u)
    right={}
    def aug(u,seen):
        for v in adj[u]:
            if v in seen: continue
            seen.add(v)
            if v not in right or aug(right[v],seen):
                right[v]=u; return True
        return False
    for u in sorted(adj): aug(u,set())
    left={u:v for v,u in right.items()}
    # Reachability TO sink: start unmatched right, go back along every edge,
    # and from matched left back to its matched right. No unmatched left can
    # reach sink (maximum matching). All vertices outside this set constitute
    # the largest minimum-cut source side, including isolated left vertices.
    R=set(rev)-set(right); L=set(); todo=deque(R)
    while todo:
        v=todo.popleft()
        for u in rev[v]:
            if u in L: continue
            L.add(u); assert u in left
            w=left[u]
            if w not in R: R.add(w); todo.append(w)
    C=tuple(sorted(L|(set(rev)-R)))
    assert len(C)==len(right)
    assert all(u in C or v in C for u,v in edges)
    return C


def relevant_edges(k,ext,data,weights,info,normal):
    g,p,X,L,Z,K,sig,comp,H,*_=data
    colors={v:{t for t in (0,1) if eligible(v,t,ext,g,weights)} for v in L}
    if normal:
        for z in Z:
            if colors[z] and normalized_color(z,next(iter(colors[z])),ext,info,p) is not None:
                colors[z].clear()
    return [(u,v) for u in sorted(L) if u<k for v in sorted(H[u])
            if v>=k and colors[u]&colors[v]]


def cover_width(h,data,weights,normal=False):
    xs,gaps,info=gap_data(h,data,weights); p=data[1]
    return max((len(canonical_cover(k,relevant_edges(k,ext,data,weights,info,normal)))
                for k in range(p+1) for ext in possible_extrema(k,xs,p,data)),default=0)


def count_fixed(h,e,weights,data,normal=False):
    g,p,X,L,Z,K,sig,comp,H,F,*_=data
    xs,gaps,info=gap_data(h,data,weights)
    maxK={k[-1] for k in K}; minK={k[0] for k in K}; cache={}
    def get_cover(k,ext):
        key=k,ext
        if key not in cache: cache[key]=canonical_cover(k,relevant_edges(k,ext,data,weights,info,normal))
        return cache[key]
    init=[(ext,-1,()) for ext in possible_extrema(0,xs,p,data)]
    states=[set(init)]; mats=[]; max_cover=0
    for v in range(p):
        M0,M1={},{}; nxt=set()
        for st in states[-1]:
            ext,bit,old=st; old=dict(old)
            if v in X:
                if (ext[2]==v)==(ext[3]==v): continue
                t=0 if ext[2]==v else 1; b=sig[v]^t
                if v not in minK and bit!=b: continue
                if not weights[v][t+1]: continue
                choices=[]
                for r in [x for x in xs if x>v]+[p]:
                    ex=list(ext); ex[t]=v; ex[2+t]=r; ex=tuple(ex)
                    if ex[2]==ex[3] and ex[2]!=p: continue
                    if not feasible_extrema(v+1,ex,data): continue
                    choices.append((ex,-1 if v in maxK else b,weights[v][t+1]))
            else: choices=[(ext,bit,1)]
            for ex,b,w0 in choices:
                C=get_cover(v+1,ex); max_cover=max(max_cover,len(C))
                new=[u for u in C if u not in old]
                dom=[[c for c in range(3) if weights[u][c]] for u in new]
                for vals in product(*dom):
                    live=old.copy(); live.update(zip(new,vals))
                    # Critical: also check bag handoffs when neither endpoint
                    # is the current vertex (even at an X-anchor event).
                    if any(c and any(u2 in H[u] and d==c for u2,d in live.items())
                           for u,c in live.items()): continue
                    st2=(ex,b,tuple((u,live[u]) for u in C))
                    def emit(s,w,score):
                        if not w: return
                        nxt.add(st2); mat=M1 if s else M0
                        key=st,st2; mat[key]=add(mat.get(key),(score,w))
                    if v in X: emit(0,w0,0); continue
                    if v in Z:
                        nc=normalized_color(v,0,ext,info,p) if normal else None
                        if nc is not None:
                            assert v not in live; colors=(nc,)
                        else: colors=(0,1,2)
                        deg=outdeg=0
                    else:
                        ts=[t for t in (0,1) if eligible(v,t,ext,g)]
                        assert len(ts)<=1
                        colors=(0,)+tuple(t+1 for t in ts)
                        ff=[u for u in F[v] if any(eligible(u,t,ext,g) for t in ts)]
                        deg=len(ff); outdeg=sum(u>v for u in ff)
                    for c in colors:
                        if not weights[v][c] or (v in live and live[v]!=c): continue
                        if c and any(u in H[v] and d==c for u,d in live.items()): continue
                        sel=int(c==0); emit(sel,weights[v][c],sel*deg-outdeg)
        mats.append((M0,M1)); states.append(nxt)
        if not nxt: return 0,max_cover
    final={st for st in states[-1] if st[0][2:]==(p,p) and st[1]==-1 and not st[2]}
    table={}
    for a in range(p+1):
        table[a,a]={(st,st):(0,1) for st in states[a]}
        for b in range(a+1,p+1): table[a,b]=m_mul(table[a,b-1],mats[b-1][0])
    for v in sorted(L,key=lambda v:h[v]):
        new=table.copy()
        for a in range(v+1):
            A=m_mul(table[a,v],mats[v][1])
            if not A: continue
            for b in range(e[v]+1,p+1):
                new[a,b]=m_add(table[a,b],m_mul(A,table[v+1,b]))
        table=new
    answer=None
    for (a,b),value in table[0,p].items():
        if b in final: answer=add(answer,value)
    assert answer is None or answer[0]<=0
    return (answer[1] if answer is not None and answer[0]==0 else 0),max_cover


def count(h,e,weights,normal=False):
    data=setup(h,e)
    if data is None: return 0,0
    answer=width=0
    for c in range(3):
        if weights[-1][c]:
            order=[c]+[a for a in range(3) if a!=c]
            w=[tuple(row[a] for a in order) for row in weights]
            a,b=count_fixed(h,e,w,data,normal)
            answer+=a*w[-1][0]; width=max(width,b)
    return answer,width


def strict_family(m,q):
    assert m>=2 and q>=2
    # q independent common-cut X, then m Z with one edge, then two scoped
    # twins, q high hubs, and p. Z reaches twins, not hubs or p.
    h=list(range(m+q+3,m+3,-1))
    h.extend([m+1,m+2]+list(range(m,2,-1)))
    h.extend(range(m+q+4,m+2*q+7)); p=len(h)-1
    assert p+1==m+2*q+3
    e=[p]*q+[q+m+1]*m+list(range(q+m,p+1))
    return h,e


def exhaustive_covers():
    # All graphs through n=5 (not merely grounded L). Independent exact
    # cover enumeration checks canonical maximum separation, nesting,
    # lifetime anchoring and edge visibility at some bag handoff/event.
    checks=graphs=0
    for n in range(1,6):
        all_edges=list(combinations(range(n),2))
        for mask in range(1<<len(all_edges)):
            edges=[e for i,e in enumerate(all_edges) if mask>>i&1]
            old=[0]*n; bags=[]
            for k in range(n+1):
                cross=[(u,v) for u,v in edges if u<k<=v]
                C=set(canonical_cover(k,cross)); bags.append(C)
                sep=[1 if u in C else 2 if u<k else 0 for u in range(n)]
                best=n+1; winners=[]
                for b in range(1<<n):
                    s={u for u in range(n) if b>>u&1}
                    if all(u in s or v in s for u,v in cross):
                        if len(s)<best: best=len(s); winners=[]
                        if len(s)==best: winners.append(s)
                assert len(C)==best
                for s in winners:
                    assert all((1 if u in s else 2 if u<k else 0)<=sep[u] for u in range(n))
                assert all(a<=b for a,b in zip(old,sep)); old=sep; checks+=1
            for u in range(n):
                life=[k for k in range(n+1) if u in bags[k]]
                if life:
                    assert life==list(range(life[0],life[-1]+1))
                    assert u in life or u+1 in life
            for u,v in edges:
                assert any({u,v}<=bags[k]|bags[k+1]|{k} for k in range(n))
            graphs+=1
    print('canonical covers',graphs,'all ordered graphs;',checks,'exact cut checks',flush=True)


def test():
    exhaustive_covers()
    rng=random.Random(4920261213); comparisons=mixed=strict=wordchecks=0
    for n in range(1,12):
        for it in range(90):
            h=rng.sample(range(n-1),n-1)+[n-1]; e=[rng.randrange(i,n) for i in range(n)]
            w=[(1,1,1)]*n if it%3==0 else [tuple(rng.randrange(3) for _ in range(3)) for _ in h]
            a,wa=count(h,e,w); b=brute(h,e,w); assert a==b,(h,e,w,a,b)
            c,wc=count(h,e,w,True); d=brute_normal(h,e,w); assert c==d,(h,e,w,c,d)
            assert bool(a)==bool(c); comparisons+=1
            data=setup(h,e)
            if not data: continue
            g,p,X,L,Z,K,sig,comp,*_=data; mixed+=bool(X and Z and L-Z)
            xs,gaps,info=gap_data(h,data,w)
            mw=cover_width(h,data,w); an=exposure_width(h,data,w,True); mwn=cover_width(h,data,w,True)
            aa=exposure_width(h,data,w); assert mw<=min(aa,data[-2]) and mwn<=min(mw,an)
            strict+=mw<min(aa,data[-2])
            for bits in product((0,1),repeat=len(K)):
                color={x:sig[x]^bits[comp[x]] for x in X}
                for normal in (False,True):
                    old=[0]*p
                    for k in range(p+1):
                        ext=tuple(max((x for x in X if x<k and color[x]==t),default=-1) for t in (0,1))+tuple(min((x for x in X if x>=k and color[x]==t),default=p) for t in (0,1))
                        C=canonical_cover(k,relevant_edges(k,ext,data,w,info,normal))
                        sep=[1 if u in C else 2 if u<k else 0 for u in range(p)]
                        assert all(a<=b for a,b in zip(old,sep)); old=sep; wordchecks+=1
    for m,q in [(2,2),(4,3),(8,4),(12,5),(16,6)]:
        h,e=strict_family(m,q); w=[(1,1,1)]*len(h); data=setup(h,e)
        assert data[-2]==m and len(data[4])==m
        assert exposure_width(h,data,w)==m and exposure_width(h,data,w,True)==m
        assert cover_width(h,data,w)==2 and cover_width(h,data,w,True)==2
        a,wa=count(h,e,w); expected=3*2**(m-1)*(5*2**q-2)
        assert a==expected and wa<=2,(m,q,a,expected,wa)
        print('family',m,q,len(h),'a=w=a_norm',m,'matching width',wa,'count',a,flush=True)
    print('PASS',comparisons,'exact and normalized weighted comparisons each;',mixed,'mixed scope;',strict,'strict random improvements;',wordchecks,'true-word monotonicity checks',flush=True)


if __name__=='__main__': test()

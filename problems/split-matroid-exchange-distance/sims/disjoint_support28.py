"""One-low-cap sharp alignment for disjoint mismatched supports.
All vertices are row indices; each edge is a distinct A occurrence pair.
Stdlib only. The outside-only finishing theorem is analytic, not tested here.
"""
from collections import Counter, defaultdict, deque
from itertools import product
from random import Random


def degrees(E):
    return Counter(v for x, y in E for v in (x,y))


def orient(E):
    """Return oriented edges and one zero-indegree maximum-degree root/component."""
    h=degrees(E); adj=defaultdict(list)
    for i,(v,w) in enumerate(E):
        adj[v].append(i);adj[w].append(i)
    def other(i,v):
        x,y=E[i];return y if x==v else x
    D=[None]*len(E); roots=[]; unseen=set(h)
    while unseen:
        start=min(unseen); C={start}; q=deque([start]); F=set()
        while q:
            v=q.popleft()
            for i in adj[v]:
                F.add(i);w=other(i,v)
                if w not in C:C.add(w);q.append(w)
        unseen-=C
        root=min(C,key=lambda v:(-h[v],v));roots.append(root)
        key=lambda v:(-h[v],v!=root,v)
        for i in F:D[i]=tuple(sorted(E[i],key=key))
        indeg=Counter(D[i][1] for i in F)
        if len(C)>2:
            for w in set(other(i,root) for i in adj[root]):
                if indeg[w]==h[root]:
                    i=next(i for i in adj[w] if D[i][1]==w and D[i][0]!=root)
                    x=D[i][0];D[i]=(w,x);indeg[w]-=1;indeg[x]+=1
            while True:
                z=next((v for v in sorted(C) if v!=root and indeg[v]==0),None)
                if z is None:break
                pred={z:None};q=deque([z]);t=None
                while q and t is None:
                    v=q.popleft()
                    for i in adj[v]:
                        x,w=D[i]
                        if x!=v or w in pred:continue
                        pred[w]=(v,i)
                        if indeg[w]>=2:t=w;break
                        q.append(w)
                assert t is not None
                indeg[z]+=1;indeg[t]-=1
                while t!=z:
                    v,i=pred[t];D[i]=(t,v);t=v
            assert all(indeg[other(i,root)]<h[root] for i in adj[root])
        assert indeg[root]==0 and all(indeg[v]>0 for v in C-{root})
        assert all(indeg[D[i][1]]<=h[D[i][0]] for i in F)
    assert all(D[i] in (E[i],E[i][::-1]) for i in range(len(E)))
    return D,roots


def maximum_matching(E, F):
    """Bipartite edges E[id]=(left,right); augmenting paths."""
    adj=defaultdict(list)
    for i in sorted(F):adj[E[i][0]].append(i)
    atR={}
    def augment(v,seen):
        for i in adj[v]:
            w=E[i][1]
            if w in seen:continue
            seen.add(w)
            if w not in atR or augment(E[atR[w]][0],seen):
                atR[w]=i;return True
        return False
    for v in sorted(adj):augment(v,set())
    return set(atR.values())


def auxiliary(E,F):
    """Construct an edge order with at most max(degrees)-1 seen edges.
    An edge sees smaller edges at left and larger edges at right.
    """
    F=set(F);lo=[];hi=[]
    while F:
        L={E[i][0] for i in F};R={E[i][1] for i in F}
        large,side=(R,1) if len(L)<=len(R) else (L,0)
        M=maximum_matching(E,F);match={v:i for i in M for v in E[i]}
        free=large-set(match)
        if free:
            z=min(free);reach={z};q=deque([z]);adj=defaultdict(list)
            for i in F:adj[E[i][side]].append(i)
            while q:
                v=q.popleft()
                for i in adj[v]:
                    w=E[i][1-side];assert w in match
                    t=E[match[w]][side]
                    if t not in reach:reach.add(t);q.append(t)
            S=reach-{z};M={match[v] for v in S}
        else:S=large
        N={E[i][1-side] for i in F if E[i][side] in S}
        assert M and {E[i][1-side] for i in M}==N
        assert {E[i][side] for i in M}==S
        if side==1:hi.extend(sorted(M))
        else:lo.extend(sorted(M))
        F-=M
    return {i:j for j,i in enumerate(lo+hi[::-1])}


def list_color(E,lists):
    """Constructive local edge list coloring (BKW), actual labels as colors."""
    F=set(lists);L={i:set(lists[i]) for i in F};A=auxiliary(E,F)
    def sees(i,j):
        return (E[i][0]==E[j][0] and A[j]<A[i]) or (E[i][1]==E[j][1] and A[j]>A[i])
    def check():
        for i in F:assert len(L[i])>sum(sees(i,j) for j in F)
    check();ans={}
    while F:
        c=min(L[min(F)]);H={i for i in F if c in L[i]}
        prefs=defaultdict(list)
        for i in sorted(H,key=A.get,reverse=True):prefs[E[i][0]].append(i)
        q=deque(prefs);atR={}
        while q:
            v=q.popleft()
            if not prefs[v]:continue
            i=prefs[v].pop();w=E[i][1]
            if w not in atR:atR[w]=i
            elif A[i]>A[atR[w]]:
                q.append(E[atR[w]][0]);atR[w]=i
            else:q.append(v)
        M=set(atR.values());assert M
        for i in H-M:assert any(sees(i,j) for j in M)
        for i in M:ans[i]=c
        F-=M
        for i in H-M:L[i].remove(c)
        check()
    return ans


def align(X,Y,A,col,r,u):
    """Two-sided alignment; each nonaligned row is occupied at exactly one end."""
    P=[B&A for B in X];Q=[B&A for B in Y]
    L={v for v in range(len(X)) if P[v] and not Q[v]}
    R={v for v in range(len(X)) if Q[v] and not P[v]}
    assert all(P[v]==Q[v] for v in range(len(X)) if v not in L|R)
    E=[];labels=[]
    for a in sorted(A):
        l=sorted(v for v in L if a in P[v]);w=sorted(v for v in R if a in Q[v]);assert len(l)==len(w)
        E.extend(zip(l,w));labels.extend([a]*len(l))
    D,roots=orient(E);h=degrees(E);indeg=Counter(w for v,w in D)
    assert all(h[v]<=u for v in h)
    ret={}
    # Each endpoint's active arcs are disjoint bipartite components;
    # lists depend only on original occupied and originally empty rows.
    for S,side in [(X,L),(Y,R)]:
        ids={i for i,(v,w) in enumerate(D) if v in side}
        lists={i:set(S[D[i][1]])-S[D[i][0]] for i in ids}
        for i in ids:assert len(lists[i])>=h[D[i][0]] and not lists[i]&A
        pre={}
        for v in roots:
            if v not in side:continue
            O=S[v]-A
            if len({col[a] for a in O})!=1:continue
            i=next(i for i in ids if D[i][0]==v);w=D[i][1];c=col[next(iter(O))]
            b=next(b for b in sorted(lists[i]) if col[b]!=c)
            if indeg[w]==h[v]:
                # Isolated two-vertex component, all lists identical.
                J=sorted(j for j in ids if D[j][0]==v)
                assert len(J)==h[v] and all(D[j][1]==w and lists[j]==lists[i] for j in J)
                js=[i]+[j for j in J if j!=i]
                bs=[b]+sorted(lists[i]-{b})[:len(J)-1]
                pre.update(zip(js,bs));ids-=set(J)
                continue
            pre[i]=b;ids.remove(i)
            for j in ids:
                if v==D[j][0] or w==D[j][1]:lists[j].discard(b)
        out=Counter(D[i][0] for i in ids);inc=Counter(D[i][1] for i in ids)
        assert all(len(lists[i])>=max(out[D[i][0]],inc[D[i][1]]) for i in ids)
        ret.update(pre);ret.update(list_color(D,{i:lists[i] for i in ids}))
    XX=[set(B) for B in X];YY=[set(B) for B in Y]
    for i,(v,w) in enumerate(D):
        S=XX if v in L else YY;a=labels[i];b=ret[i]
        assert a in S[v]-S[w] and b in S[w]-S[v]
        S[v].remove(a);S[v].add(b);S[w].remove(b);S[w].add(a)
        for t in (v,w):
            assert len(S[t])==r and len(S[t]&A)<=u
            assert len({col[x] for x in S[t]})>1
    assert all(XX[v]&A==YY[v]&A for v in range(len(X)))
    assert all(not XX[v]&A for v in roots)
    assert Counter(x for B in X for x in B)==Counter(x for B in XX for x in B)
    assert Counter(x for B in Y for x in B)==Counter(x for B in YY for x in B)
    return XX,YY,len(E),roots


def test():
    rng=Random(2812072);ng=0;nl=0;na=0;nc=0
    for m in product(range(3),repeat=9):
        E=[(i,3+j) for i in range(3) for j in range(3) for _ in range(m[3*i+j])]
        orient(E);ng+=1
    for _ in range(1000):
        E=[(rng.randrange(6),6+rng.randrange(6)) for j in range(rng.randint(1,35))]
        h=degrees(E);ls={i:set(rng.sample(range(20),max(h[v],h[w]))) for i,(v,w) in enumerate(E)}
        C=list_color(E,ls);assert len(C)==len(E)
        for i,(v,w) in enumerate(E):
            assert C[i] in ls[i] and all(C[i]!=C[j] for j,(x,y) in enumerate(E) if j!=i and (x==v or y==w))
        nl+=1
    for _ in range(3000):
        r=rng.randint(4,12);u=rng.randint(2,r-2);k=rng.randint(2,12);s=rng.randint(1,k-1)
        E=[];h=Counter();A=set(range(2*u+2));lab=[];used=defaultdict(set)
        for j in range(rng.randint(1,k*u)):
            v=rng.randrange(s);w=rng.randrange(s,k)
            cand=A-used[v]-used[w]
            if h[v]>=u or h[w]>=u or not cand:continue
            a=rng.choice(sorted(cand));E.append((v,w));lab.append(a);h[v]+=1;h[w]+=1;used[v].add(a);used[w].add(a)
        pool=list(range(len(A),len(A)+3*r));col={a:0 for a in A};col.update({a:1+(a-len(A))//r for a in pool})
        X=[];Y=[]
        def outside(n):
            if n==r:
                while True:
                    T=set(rng.sample(pool,n))
                    if len({col[x] for x in T})>1:return T
            if rng.randrange(2):return set(rng.sample(pool[:r],n))
            return set(rng.sample(pool,n))
        for v in range(k):
            P=used[v] if v<s else set();Q=used[v] if v>=s else set()
            X.append(set(P)|outside(r-len(P)));Y.append(set(Q)|outside(r-len(Q)))
        XX,YY,n,roots=align(X,Y,A,col,r,u);assert n==len(E);na+=1
        # Also construct genuinely compatible pairs: try transferring all A to
        # right in a randomized order with literal legal exchanges from X.
        Z=[set(B) for B in X];J=list(range(len(E)));rng.shuffle(J);ok=True
        for i in J:
            v,w=E[i];a=lab[i]
            cs=[b for b in Z[w]-Z[v]-A if len({col[x] for x in Z[v]-{a}|{b}})>1]
            if not cs or a in Z[w]:ok=False;break
            b=rng.choice(cs);Z[v]=Z[v]-{a}|{b};Z[w]=Z[w]-{b}|{a}
        if ok:
            # Shake outside labels while holding all A memberships fixed.
            for j in range(k*4):
                v,w=rng.sample(range(k),2)
                a=sorted(Z[v]-Z[w]-A);b=sorted(Z[w]-Z[v]-A)
                if not a or not b:continue
                a=rng.choice(a);b=rng.choice(b);p=Z[v]-{a}|{b};q=Z[w]-{b}|{a}
                if len({col[x] for x in p})>1 and len({col[x] for x in q})>1:Z[v]=p;Z[w]=q
            XX,ZZ,n,roots=align(X,Z,A,col,r,u)
            assert Counter(a for B in XX for a in B)==Counter(a for B in ZZ for a in B)
            nc+=1
    print('PASS orientations',ng,'local-list colorings',nl,'A-compatible alignments',na,'fully compatible pairs',nc)

if __name__=='__main__':test()

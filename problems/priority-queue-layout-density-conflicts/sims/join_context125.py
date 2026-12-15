"""Exact ordered-matrix counter using a low-defect union/join tree.
The code is a diagnostic implementation, not a premise of the proof.
Pure Python; depends only on support_cover125.py in this directory.
"""
from itertools import product, combinations
from random import Random
from collections import defaultdict
from support_cover125 import edges, proper, brute, propagate, supports, geometry, matmul, add, weighted_word, family_weight

I = (1,0,0,1)
Z = (0,0,0,0)


def mulword(ms):
    z=I
    for m in ms: z=matmul(z,m)
    return z


def mat_sub(a,b): return tuple(x-y for x,y in zip(a,b))


def leaf(v): return ('L',v)
def node(t,cs):
    cs=tuple(c for c in cs if c is not None)
    if not cs: return None
    if len(cs)==1: return cs[0]
    return (t,cs)


def vertices(t):
    if t is None: return set()
    if t[0]=='L': return {t[1]}
    return set().union(*(vertices(c) for c in t[1]))


def restrict(t,A):
    if t is None: return None
    if t[0]=='L': return t if t[1] in A else None
    return node(t[0],[restrict(c,A) for c in t[1]])


def components(A,E):
    N={v:set() for v in A}
    for u,v in E:
        if u in N and v in N: N[u].add(v); N[v].add(u)
    A=set(A); out=[]
    while A:
        s=min(A); A.remove(s); Q=[s]; B={s}
        for v in Q:
            for w in N[v]&A: A.remove(w); Q.append(w); B.add(w)
        out.append(B)
    return out


def normalize(t,E):
    """Split every disconnected induced subproblem; union children connected."""
    if t is None or t[0]=='L': return t
    A=vertices(t); cc=components(A,E)
    if len(cc)>1: return node('U',[normalize(restrict(t,B),E) for B in cc])
    assert t[0]=='J',(t,E)
    return node('J',[normalize(c,E) for c in t[1]])


def budgets(t,E):
    """Check exact union nodes and count missing pairs across join LCAs."""
    B={v:0 for v in vertices(t)}
    def go(t):
        if t is None or t[0]=='L': return
        for i,j in combinations(range(len(t[1])),2):
            for u in vertices(t[1][i]):
                for v in vertices(t[1][j]):
                    e=tuple(sorted((u,v)))
                    if t[0]=='U': assert e not in E
                    elif e not in E: B[u]+=1; B[v]+=1
        for c in t[1]: go(c)
    go(t)
    return B


def cograph_tree(A,E):
    """Exact union/join tree if cograph, otherwise None (except empty)."""
    A=set(A)
    if len(A)<2: return leaf(next(iter(A))) if A else None
    cc=components(A,E)
    if len(cc)>1: typ='U'; parts=cc
    else:
        NE={e for e in combinations(sorted(A),2) if e not in E}
        parts=components(A,NE); typ='J'
        if len(parts)==1: return None
    cs=[cograph_tree(B,E) for B in parts]
    return node(typ,cs) if all(c is not None for c in cs) else None


def recover_parts(A,E,k):
    """3-approx to external nonneighbor defect of independent parts, promised k."""
    A=set(A)
    N={u:{v for v in A if u==v or tuple(sorted((u,v))) not in E} for u in A}
    F={tuple(sorted((u,v))) for u,v in combinations(sorted(A),2) if len(N[u]&N[v])>2*k}
    cs=components(A,F)
    if any((u,v) in E for B in cs for u,v in combinations(sorted(B),2)): return None
    t=node('J',[node('U',[leaf(v) for v in sorted(B)]) for B in cs])
    return t if max(budgets(t,E).values(),default=0)<=3*k else None


def contract_tree(t,groups):
    """groups: new id -> nonempty connected subset of old leaves, disjoint."""
    def go(t,G):
        if not G: return None
        if t[0]=='L':
            assert len(G)==1 and next(iter(G.values()))=={t[1]}
            return leaf(next(iter(G)))
        A=[vertices(c) for c in t[1]]; cross=[]; child=[{} for _ in A]
        for v,C in G.items():
            hits=[i for i,B in enumerate(A) if C&B]
            assert hits
            if len(hits)>1:
                assert t[0]=='J'; cross.append(leaf(v))
            else: child[hits[0]][v]=C
        return node(t[0],[go(c,g) for c,g in zip(t[1],child)]+cross)
    return go(t,groups)


def relations(S,so,E):
    """Exact local unary and binary predicates on support orientations."""
    D={v:set(range(len(vals))) for v,(sites,vals) in enumerate(S)}
    pos={x:j for sites,vals in S for j,x in enumerate(sites)}
    R={}
    for x,y in E:
        u,v=so[x],so[y]
        if u==v:
            D[u]={a for a in D[u] if S[u][1][a][pos[x]]!=S[u][1][a][pos[y]]}
        else:
            if u>v: u,v,x,y=v,u,y,x
            key=(u,v)
            if key not in R: R[key]=set(product(range(len(S[u][1])),range(len(S[v][1]))))
            R[key]={ (a,b) for a,b in R[key] if S[u][1][a][pos[x]]!=S[v][1][b][pos[y]]}
    return D,R


def allowed(R,u,a,v,b):
    if u>v: u,v,a,b=v,u,b,a
    return (u,v) not in R or (a,b) in R[u,v]


def sat(D,R):
    """2-SAT on Boolean support ids with arbitrary unary and binary relations."""
    if any(not B for B in D.values()): return None
    A=sorted(D); index={v:i for i,v in enumerate(A)}
    G=[[] for _ in range(2*len(A))]; T=[[] for _ in G]
    def arc(a,b): G[a].append(b); T[b].append(a)
    for v in A:
        assert D[v]<={0,1}
        for a in {0,1}-D[v]: arc(2*index[v]+a,2*index[v]+(a^1))
    for (u,v),Q in R.items():
        if u not in D or v not in D: continue
        for a,b in set(product((0,1),repeat=2))-Q:
            x,y=2*index[u]+a,2*index[v]+b
            arc(x,y^1);arc(y,x^1)
    seen=set();order=[]
    for s in range(len(G)):
        if s in seen: continue
        seen.add(s); stack=[(s,0)]
        while stack:
            u,j=stack[-1]
            if j==len(G[u]): order.append(u); stack.pop(); continue
            v=G[u][j]; stack[-1]=(u,j+1)
            if v not in seen: seen.add(v); stack.append((v,0))
    comp=[-1]*len(G); k=0
    for s in reversed(order):
        if comp[s]>=0: continue
        comp[s]=k; stack=[s]
        while stack:
            for v in T[stack.pop()]:
                if comp[v]<0: comp[v]=k; stack.append(v)
        k+=1
    if any(comp[2*i]==comp[2*i+1] for i in range(len(A))): return None
    x={v:int(comp[2*i+1]>comp[2*i]) for i,v in enumerate(A)}
    assert feasible(x,D,R)
    return x


def feasible(x,D,R):
    return all(x[v] in B for v,B in D.items()) and all((x[u],x[v]) in Q for (u,v),Q in R.items() if u in D and v in D)


def unique_or_multiple(D,R):
    x=sat(D,R)
    if x is None: return None,False
    for v in D:
        if x[v]^1 in D[v]:
            B=dict(D); B[v]={x[v]^1}
            if sat(B,R) is not None: return x,True
    return x,False


def restricted(D,R,inside,outside):
    """Fix complement assignment, check outside predicates, impose unary bans."""
    E={u:D[u] for u in outside}
    if not feasible(outside,E,R): return None
    return {v:{a for a in D[v] if all(allowed(R,v,a,u,b) for u,b in outside.items())} for v in inside}


def flippable(v,D,R):
    if D[v]!={0,1}: return False
    B={u:{a for a in D[u] if all(allowed(R,v,b,u,a) for b in (0,1))} for u in D if u!=v}
    return sat(B,R) is not None


def fibers(t,D,R):
    """All nontrivial fibers obtained by fixing complement of one join child."""
    A=set(D); out=[]
    for child in t[1]:
        U=vertices(child); V=sorted(A-U); seen=set()
        for v in sorted(U):
            if D[v]!={0,1}: continue
            choices=[sorted(b for b in D[u] if all(allowed(R,v,a,u,b) for a in (0,1))) for u in V]
            for vals in product(*choices):
                if vals in seen: continue
                x=dict(zip(V,vals)); B=restricted(D,R,U,x)
                if B is None: continue
                if not flippable(v,B,R): continue
                seen.add(vals); out.append((child,x,B))
    return out


def intersection(a,b,D,R):
    """Fibers of distinct children meet in at most one assignment."""
    x=dict(a[1]); y=b[1]
    if any(u in x and x[u]!=v for u,v in y.items()): return None
    x.update(y)
    if set(x)!=set(D): return None # equal child, distinct fixed tuples
    return x if feasible(x,D,R) else None


# Events are (support id or None, tuple of matrices indexed by orientation).
# Fixed events are (None,(matrix,)).
def fixed_events(E,x): return [(None,(M[x[v]],)) if v in x else (v,M) for v,M in E]
def literal(E,x): return mulword(M[0 if v is None else x[v]] for v,M in E)


def independent_blocks(E,blocks,evaluate):
    """Laminar connected anticomplete blocks: bottom-up gap composition."""
    own={v:j for j,B in enumerate(blocks) for v in B}
    loc=defaultdict(list)
    for i,(v,M) in enumerate(E):
        if v is not None: loc[own[v]].append(i)
    assert set(loc)==set(range(len(blocks)))
    spans={j:(min(xs),max(xs)) for j,xs in loc.items()}
    for a,b in combinations(spans,2):
        l,r=spans[a]; p,q=spans[b]
        assert not(l<p<r<q or p<l<q<r),(a,b,spans)
        if l<p<=q<r: assert all(not p<=i<=q for i in loc[a])
        if p<l<=r<q: assert all(not l<=i<=r for i in loc[b])
    parent={}
    for j,(l,r) in spans.items():
        C=[k for k,(p,q) in spans.items() if p<l and r<q]
        parent[j]=min(C,key=lambda k:spans[k][1]-spans[k][0]) if C else None
    children=defaultdict(list)
    for j,k in parent.items(): children[k].append(j)
    def collect(l,r,cs):
        start={spans[j][0]:j for j in cs}; out=[]; i=l
        while i<=r:
            if i in start:
                j=start[i]; p,q=spans[j]
                sub=collect(p,q,children[j]); out.append((None,(evaluate(j,sub),))); i=q+1
            else: out.append(E[i]); i+=1
        return out
    return literal(collect(0,len(E)-1,children[None]),{})


def binary_eval(t,D,R,E,stats):
    """Count binary model words on a supplied tree; original SCC ids retained."""
    stats['calls']+=1
    x,multi=unique_or_multiple(D,R)
    if x is None: return Z
    if not multi: return literal(E,x)
    stats['multi']+=1
    if t[0]=='L':
        v=t[1]; return add(literal(E,{v:0}),literal(E,{v:1}))
    if t[0]=='U':
        blocks=[vertices(c) for c in t[1]]
        return independent_blocks(E,blocks,lambda j,F:binary_eval(t[1][j],{v:D[v] for v in blocks[j]},R,F,stats))
    fs=fibers(t,D,R); assert fs
    stats['fibers']+=len(fs); out=Z
    for i,(c,x,B) in enumerate(fs):
        out=add(out,binary_eval(c,B,R,fixed_events(E,x),stats))
        common=set()
        for other in fs[:i]:
            y=intersection((c,x,B),other,D,R)
            if y is not None: common.add(tuple(sorted(y.items())))
        for y in common: out=mat_sub(out,literal(E,dict(y)))
    return out


def event_word(S,W,physical=None):
    pos={x:(v,j) for v,(sites,vals) in enumerate(S) for j,x in enumerate(sites)}
    physical=range(len(W)) if physical is None else physical
    return [(v,tuple(W[x][a[j]] for a in S[v][1])) for x in physical for v,j in [pos[x]]]


def support_instance(L,E):
    data=supports(L,E)
    if data is None: return None
    S,so,H=data; D,R=relations(S,so,E)
    return S,so,H,D,R


def all_binary_count(L,E,W,t=None):
    data=support_instance(L,E)
    if data is None: return Z,{},None
    S,so,H,D,R=data
    assert all(len(a)==2 for a in L)
    if t is None: t=cograph_tree(D,H)
    if t is None: return None,{},None
    t=normalize(t,H); budgets(t,H)
    stats=defaultdict(int)
    out=binary_eval(t,D,R,event_word(S,W),stats)
    return out,dict(stats),t


def branch_component(L,E,W,tree,initial,physical,word,stats):
    """One connected original support component; word may contain constants.
    Initial support ids are global; physical indices local to original L.
    """
    S,so,H,D,R=initial; A=vertices(tree)
    if tree[0]=='L':
        v=tree[1]; out=Z
        for a in D[v]: out=add(out,literal(word,{v:a}))
        return out
    full={v for v in A if len(S[v][1])==3}
    pivots=set()
    if full:
        assert tree[0]=='J'
        pivots={min(vertices(tree[1][0])),min(vertices(tree[1][1]))}
        pivots|={v for v in full if all(v!=u and tuple(sorted((v,u))) not in H for u in pivots)}
    pivots=sorted(pivots)
    sites=sorted(physical); idx={v:i for i,v in enumerate(sites)}
    EE=[(idx[u],idx[v]) for u,v in E if u in idx and v in idx]
    # Map each support event to its original physical site by ordered occurrence.
    out=Z
    for vals in product(*(sorted(D[v]) for v in pivots)):
        LL=[L[x] for x in sites]
        for v,a in zip(pivots,vals):
            for x,c in zip(S[v][0],S[v][1][a]): LL[idx[x]]=(c,)
        LL=propagate(LL,EE)
        if LL is None: continue
        assert all(len(a)<=2 for a in LL)
        new=support_instance(LL,EE)
        if new is None: continue
        SS,ss,HH,DD,RR=new
        active={v for v,B in DD.items() if len(SS[v][1])==2}
        groups={v:set() for v in active}
        for old in A:
            mapped={ss[idx[x]] for x in S[old][0]}
            if mapped&active:
                assert len(mapped)==1 and mapped<=active
                groups[next(iter(mapped))].add(old)
        tt=contract_tree(tree,groups) if groups else None
        if tt is not None:
            tt=normalize(tt,HH); kk=max(budgets(tt,HH).values(),default=0)
            assert kk<=2*max(budgets(tree,H).values(),default=0)
        # Every singleton fixed by propagation; retain its weight at old position.
        pos={x:j for g,(xs,vs) in enumerate(SS) for j,x in enumerate(xs)}
        stream=[]; it=iter(sites)
        for old,M in word:
            if old is None: stream.append((None,M)); continue
            x=next(it); j=idx[x]; v=ss[j]; assert so[x]==old
            if v not in active:
                stream.append((None,(W[x][LL[j][0]],)))
            else:
                stream.append((v,tuple(W[x][vs[pos[j]]] for vs in SS[v][1])))
        assert next(it,None) is None
        if not active: out=add(out,literal(stream,{}))
        else:
            # Fixed singleton constraints have been propagated; local unary tests retained.
            out=add(out,binary_eval(tt,{v:DD[v] for v in active},RR,stream,stats))
        stats['branches']+=1
    return out


def full_count(L,E,W,tree=None):
    """Initial propagation + SCC quotient, then low-defect hierarchy algorithm."""
    L=propagate(L,E)
    if L is None: return Z,{},None
    initial=support_instance(L,E)
    if initial is None: return Z,{},None
    S,so,H,D,R=initial
    A={v for v in D if len(S[v][1])>1}
    if tree is None: tree=cograph_tree(A,H)
    if not A: return weighted_word(tuple(a[0] for a in L),W),{},None
    if tree is None: return None,{},None
    assert vertices(tree)==A
    tree=normalize(tree,H); budgets(tree,H)
    word=[]; pos={x:j for v,(xs,vs) in enumerate(S) for j,x in enumerate(xs)}
    for x in range(len(L)):
        v=so[x]
        if v not in A: word.append((None,(W[x][L[x][0]],)))
        else: word.append((v,tuple(W[x][vs[pos[x]]] for vs in S[v][1])))
    stats=defaultdict(int)
    if tree[0]=='U':
        blocks=[vertices(c) for c in tree[1]]
        out=independent_blocks(word,blocks,lambda j,F:branch_component(L,E,W,tree[1][j],initial,{x for x,v in so.items() if v in blocks[j]},F,stats))
    else: out=branch_component(L,E,W,tree,initial,{x for x,v in so.items() if v in A},word,stats)
    return out,dict(stats),tree


def brute_weight(L,E,W):
    out=Z
    for x in brute(L,E): out=add(out,weighted_word(x,W))
    return out


def weights(n,rng): return [[tuple(rng.randrange(3) for _ in range(4)) for c in range(3)] for i in range(n)]


def random_geometric_tests():
    rng=Random(1251215); count=0; nontrivial=0; near=0
    for n in range(1,11):
        for it in range(180):
            E=edges([rng.randrange(-5,6) for _ in range(n)],[rng.randrange(i,n) for i in range(n)])
            L=[tuple(c for c in range(3) if (mask>>c)&1) for mask in [rng.randrange(1,8) for _ in range(n)]]
            W=weights(n,rng)
            ans,st,t=full_count(L,E,W)
            if ans is not None:
                assert ans==brute_weight(L,E,W),(L,E,ans,brute_weight(L,E,W),t)
                count+=1; nontrivial+=bool(st.get('multi'))
            else:
                LL=propagate(L,E); data=support_instance(LL,E)
                S,so,H,D,R=data; A={v for v in D if len(S[v][1])>1}
                # Any graph is a defect-parameter hierarchy of singleton join leaves.
                t=node('J',[leaf(v) for v in sorted(A)])
                if max(budgets(t,H).values(),default=0)<=4:
                    ans,st,t=full_count(L,E,W,t)
                    assert ans==brute_weight(L,E,W),(L,E,ans,t)
                    near+=1
    return count,nontrivial,near


def family_tests():
    rng=Random(125124); count=0
    for r in range(1,7):
        for m in range(1,5):
            L,E,T,F=geometry(0,r,m); W=weights(len(L),rng)
            ans,st,t=full_count(L,E,W)
            assert ans==family_weight(0,r,m,L,E,T,F,W),(r,m,ans,t)
            count+=1
    for r in (12,30,80):
        L,E,T,F=geometry(0,r,r); W=[[(1,0,0,1)]*3 for _ in L]
        ans,st,t=full_count(L,E,W)
        exp=2*2**r+r-1
        assert ans==(exp,0,0,exp),(r,ans,st)
    # All-full K_{a,b}, arbitrarily many models (not enumeration).
    for a,b in [(4,5),(12,20),(70,90)]:
        n=a+b; E=edges([0]*a+[1]*b,[n-1]*a+list(range(a,n)))
        L=[(0,1,2)]*n; W=[[(1,0,0,1)]*3 for _ in L]
        ans,st,t=full_count(L,E,W)
        exp=3*(2**a+2**b-2)
        assert ans==(exp,0,0,exp),(a,b,ans,st)
    return count


def partition_tests():
    rng=Random(12515); count=0
    for n in range(2,31):
        for k in range(4):
            labels=[rng.randrange(1+n//3) for _ in range(n)]
            E={(u,v) for u,v in combinations(range(n),2) if labels[u]!=labels[v]}
            deg=[0]*n
            Q=list(E);rng.shuffle(Q)
            for u,v in Q:
                if deg[u]<k and deg[v]<k and rng.random()<.35:
                    E.remove((u,v));deg[u]+=1;deg[v]+=1
            t=recover_parts(range(n),E,k)
            assert t is not None
            assert max(budgets(t,E).values())<=3*k
            count+=1
    return count


def ancestor_family(stem,depth,m):
    """Nested triangle supports for a stem over a complete binary tree.
    Cross edges are exactly descendant-x to ancestor-z, and x to full suffix.
    """
    children=[]
    def make(d):
        u=len(children); children.append([])
        if d: children[u].extend((make(d-1),make(d-1)))
        return u
    root=make(depth)
    for _ in range(stem):
        u=len(children); children.append([root]); root=u
    order=[]; T={}; ancestors={}
    def walk(v,A):
        x=len(order); order.extend(((v,0),(v,1))); ancestors[v]=set(A)
        for w in children[v]: walk(w,A+[v])
        z=len(order); order.append((v,2)); T[v]=(x,x+1,z)
    walk(root,[])
    n=len(order)+m; h=[0]*n; R=list(range(n)); L=[(0,1,2)]*n
    for i,(v,j) in enumerate(order):
        x,y,z=T[v]; h[i]=-4*x+j
        L[i]=((0,1),(1,2),(0,2))[j]
        if j==0: R[i]=n-1
        elif j==1: R[i]=z
    F=list(range(len(order),n))
    for v in F: h[v]=3
    E=edges(h,R); exp=set()
    for v,(x,y,z) in T.items():
        exp.update(((x,y),(x,z),(y,z)))
        exp.update((x,T[w][2]) for w in ancestors[v])
        exp.update((x,w) for w in F)
    assert set(E)==exp
    def models(v): return 1+__import__('math').prod(models(w) for w in children[v])
    return L,E,T,F,models(root),ancestors


def ancestor_tests():
    rng=Random(1251221); count=0
    for stem,depth,m in [(0,0,1),(1,0,2),(0,1,2),(1,1,1),(0,2,1)]:
        L,E,T,F,M,A=ancestor_family(stem,depth,m); W=weights(len(L),rng)
        ans,st,t=full_count(L,E,W)
        # Independent literal orientation oracle, then full-site factor sums.
        expected=Z
        for bits in product((0,1),repeat=len(T)):
            if any(bits[w]>bits[v] for v in T for w in A[v]): continue
            x={i:c for v in T for i,c in zip(T[v],(0,1,2) if bits[v]==0 else (1,2,0))}
            choices=set(range(3))-{x[t[0]] for t in T.values()}
            ms=[]
            for i in range(len(L)):
                if i in x: ms.append(W[i][x[i]])
                else:
                    a=Z
                    for c in choices: a=add(a,W[i][c])
                    ms.append(a)
            expected=add(expected,mulword(ms))
        assert ans==expected,(stem,depth,m,ans,st)
        count+=1
    stress=[]
    for stem,depth,m in [(5,3,6),(15,4,20),(30,5,50)]:
        L,E,T,F,M,A=ancestor_family(stem,depth,m); W=[[I]*3 for _ in L]
        ans,st,t=full_count(L,E,W); exp=M+2*((1<<m)-1)
        assert ans==(exp,0,0,exp),(stem,depth,m,ans,st)
        stress.append((len(T),len(L),M.bit_length(),st))
    return count,stress


def random_cograph_tests():
    rng=Random(1251222); count=0
    def gen(A):
        if len(A)==1: return leaf(A[0])
        i=rng.randrange(1,len(A)); return node(rng.choice(('U','J')),[gen(A[:i]),gen(A[i:])])
    def heights(t,low=0):
        if t[0]=='L': return {t[1]:low}
        cs=t[1] if t[0]=='J' else tuple(reversed(t[1])); out={}
        for c in cs:
            out.update(heights(c,low)); low+=len(vertices(c))
        return out
    for n in range(2,11):
        for _ in range(75):
            t=gen(list(range(n))); h=heights(t)
            E=edges([h[i] for i in range(n)],[n-1]*n)
            assert max(budgets(t,set(E)).values())==0
            L=[tuple(c for c in range(3) if (mask>>c)&1) for mask in [rng.randrange(1,8) for _ in range(n)]]
            W=weights(n,rng); ans,st,t=full_count(L,E,W)
            assert ans==brute_weight(L,E,W),(L,E,ans,t)
            count+=1
    return count

if __name__=='__main__':
    print('PASS geometric:',random_geometric_tests(),'family weighted:',family_tests(),'partition recovery:',partition_tests(),'cograph:',random_cograph_tests(),'ancestor:',ancestor_tests())

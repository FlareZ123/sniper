"""Finite certificates for equality of homogeneous cluster order-polytope kernels.
No reliance on graph-isomorphism libraries or finite-horizon extrapolation.
"""
from collections import Counter
from functools import lru_cache
from general_wait_replay_agent19 import advance, num, gaps, sym

@lru_cache(None)
def relation_table(p,g):
    k=len(p);tab=[];H=0
    for a in range(g):
        x=tuple(2 if i==a else -1 if p[a]<p[i] else 1 for i in range(k));seen={};hist=[]
        while x not in seen:
            seen[x]=len(hist);hist.append(x[:g]);x=advance(p,x,g)
        h=seen[x]
        # Present certificate supports eventual constant relation; otherwise decline.
        if len(hist)!=h+1:return None
        H=max(H,h);tab.append(tuple(hist))
    return H,tuple(tab)

def rel(tab,a,b,d):
    if d<0:
        x=rel(tab,b,a,-d);return -x if x!=2 else x
    v=tab[a];return v[min(d,len(v)-1)][b]

def domain(k,g):return {a: -((k-g-1-a)//g) for a in range(g)}

def marks(k,g,h):
    ell=k-g
    # (residue, coordinate constant, coefficient of r)
    return [(v%g,v//g,0)for v in range(h)]+[(v%g,v//g,1)for v in range(ell-h,ell)]

def active_bounds(k,g,H,tab):
    U=domain(k,g);A={};cut=1
    for a in range(g):
        plus=[U[b]+d for b in range(g) for d in range(1,max(1,H)+1)if rel(tab,a,b,d)==0]
        minus=[d for b in range(g) for d in range(1,max(1,H)+1)if rel(tab,b,a,d)==0]
        # Positive difference gives prefix; negative gives suffix.
        up=max(U[a],min(plus)) if plus else None
        lo=min(minus) if minus else None
        if plus and minus:
            cut=max(cut,up+lo-1);A[a]=(0,U[a])
        elif plus:A[a]=(0,up)
        elif minus:A[a]=(lo,U[a])
        if a in A:cut=max(cut,sum(A[a]))
    return A,cut

def data(k,g,h,r,tab):
    U=domain(k,g);V=[(a,i)for a in range(g)for i in range(r-U[a]+1)];M=marks(k,g,h)
    mv=[(a,c+r*e)for a,c,e in M]
    adj={v:set()for v in V}
    for i,(a,s) in enumerate(V):
        for b,t in V[i+1:]:
            if rel(tab,a,b,t-s)==0:adj[a,s].add((b,t));adj[b,t].add((a,s))
    act=tuple(bool(adj[v])for v in mv)
    ranks=tuple(sum(rel(tab,a,b,t-s)==-1 for a,s in V) if not ac else -1 for (b,t),ac in zip(mv,act))
    def color(v):
        a,s=v
        return tuple(rel(tab,a,b,t-s)if ac else (2 if v==(b,t) else 3) for (b,t),ac in zip(mv,act))
    col={v:color(v)for v in V}
    return adj,col,act,ranks

def exact_iso(G,C,H,D):
    # Full exact individualization after color refinement, graph vertices arbitrary hashables.
    if len(G)!=len(H):return False
    G={v:N for v,N in G.items()if N};H={v:N for v,N in H.items()if N}
    C={v:C[v]for v in G};D={v:D[v]for v in H}
    if Counter(C.values())!=Counter(D.values()):return False
    if not G:return True
    while True:
        def refine(G,C):return {v:(C[v],tuple(sorted(C[w]for w in N)))for v,N in G.items()}
        E=refine(G,C);F=refine(H,D)
        if Counter(E.values())!=Counter(F.values()):return False
        codes={c:i for i,c in enumerate(sorted(set(E.values())))}
        E={v:codes[c]for v,c in E.items()};F={v:codes[c]for v,c in F.items()}
        if len(set(E.values()))==len(set(C.values())):C,D=E,F;break
        C,D=E,F
    by={c:[w for w in H if D[w]==c]for c in set(D.values())}
    def dfs(mp,used):
        if len(mp)==len(G):return True
        v=min((v for v in G if v not in mp),key=lambda v:(len(by[C[v]])-sum(w in used for w in by[C[v]]),-sum(u in mp for u in G[v])))
        for w in by[C[v]]:
            if w in used:continue
            if any((u in G[v])!=(y in H[w]) for u,y in mp.items()):continue
            mp[v]=w;used.add(w)
            if dfs(mp,used):return True
            used.remove(w);del mp[v]
        return False
    return dfs({},set())

def small_iso(k,g,h,r,T,S):
    G,C,a,rank=data(k,g,h,r,T);H,D,b,rk=data(k,g,h,r,S)
    if a!=b or rank!=rk:return False
    if Counter(C[v]for v in G if not G[v])!=Counter(D[v]for v in H if not H[v]):return False
    return exact_iso(G,C,H,D)

@lru_cache(None)
def certify(p,q,g,h):
    """Return explicit all-r strand map or None. h=0 unmarked, h>=1 each end."""
    k=len(p);assert len(q)==k and g in gaps(p)and g in gaps(q)and 2*h<=k
    rt=relation_table(p,g);rs=relation_table(q,g)
    if rt is None or rs is None:return None
    hp,T=rt;hq,S=rs;H=max(hp,hq,1);A,ra=active_bounds(k,g,hp,T);B,rb=active_bounds(k,g,hq,S)
    if len(A)!=len(B):return None
    U=domain(k,g);M=marks(k,g,h)
    K=H+max([abs(x)for x in U.values()]+[abs(x)for a in (A,B)for t in a.values()for x in t]+[abs(c)for _,c,_ in M]+[1])+3
    R=max(ra,rb,2*K+2)
    # Membership of all marker vertices is constant for r>=R; rank and isolated-color counts affine.
    for r in (R,R+1):
        G,C,ac,rk=data(k,g,h,r,T);J,D,bc,rl=data(k,g,h,r,S)
        if ac!=bc or rk!=rl:return None
        if Counter(C[v]for v in G if not G[v])!=Counter(D[v]for v in J if not J[v]):return None
        assert {v for v in G if G[v]}=={(a,i)for a,(l,u)in A.items()for i in range(l,r-u+1)}
        assert {v for v in J if J[v]}=={(a,i)for a,(l,u)in B.items()for i in range(l,r-u+1)}
    def color(tab,a,i,r):
        return tuple(rel(tab,a,b,c+e*r-i)if active else (2 if (a,i)==(b,c+e*r) else 3)for (b,c,e),active in zip(M,ac))
    # Candidate tuple (target residue, orientation +/-1, offset c): i'=i+c or r-i+c.
    opts={a:[]for a in A}
    for a,(l,u)in A.items():
        for b,(ll,uu)in B.items():
            if l+u!=ll+uu:continue
            for e,c in ((1,ll-l),(-1,l-uu)):
                # s=i, t=r-i, clamp each at L. All comparisons stabilize beyond L.
                L=R+H+abs(c)+max([abs(z)for _,z,_ in M]+[0])+max(0,-u)+2
                if h and any(color(T,a,s,s+t)!=color(S,b,s+c if e==1 else t+c,s+t)
                             for s in range(l,L+1)for t in range(u,L+1)if s+t>=R):continue
                opts[a].append((b,e,c))
    def compatible(a,x,z,y):
        b,e,c=x;d,f,w=y
        if e==f:
            L=H+abs(w-c)+2
            return all((rel(T,a,z,j)==0)==(rel(S,b,d,e*j+w-c)==0)for j in range(-L,L+1))
        # For opposite directions the two difference arguments vary independently.
        P={rel(T,a,z,j)==0 for j in range(-H,H+1)}
        Q={rel(S,b,d,j)==0 for j in range(-H,H+1)}
        return len(P)==1 and P==Q
    aa=sorted(A,key=lambda a:len(opts[a]));mp={}
    def dfs(i,used):
        if i==len(aa):return dict(mp)
        a=aa[i]
        for x in opts[a]:
            if x[0] in used or not compatible(a,x,a,x):continue
            if any(not compatible(a,x,z,y)for z,y in mp.items()):continue
            mp[a]=x;z=dfs(i+1,used|{x[0]})
            if z is not None:return z
            del mp[a]
        return None
    result=dfs(0,set())
    if result is None:return None
    for r in range(1,R):
        if not small_iso(k,g,h,r,T,S):return None
    return (R,tuple(sorted(A.items())),tuple(sorted(B.items())),tuple(sorted(result.items())))

# A gap with prefix h smallest and last maximum is an ordinal cut in any cluster.
def ordinal_cuts(p,gs):
    k=len(p)
    if p[0]!=0 or p[-1]!=k-1 or 2*min(gs)<k:return set()
    cuts=set()
    for g in gs:
        h=k-g;left=set(p[:h]);right=set(p[-h:])
        if any(set(range(j))<=left and set(range(k-h+j-1,k))<=right for j in range(1,h+1)):
            cuts.add(g)
    return cuts

@lru_cache(None)
def equivalent(p,q):
    """All-gap cluster equality certificate using homogeneous-run kernels and ordinal cuts."""
    gs=gaps(p)
    if gs!=gaps(q):return None
    # Same cuts on both sides; remove those first, factor extension counts.
    cuts=ordinal_cuts(p,gs)&ordinal_cuts(q,gs)
    rem=tuple(g for g in gs if g not in cuts)
    if not rem:return ('allcuts',tuple(sorted(cuts)))
    g=rem[0];h=len(p)-rem[1] if len(rem)>1 else 0
    cert=certify(p,q,g,h)
    if cert is None:return None
    return ('strand',tuple(sorted(cuts)),g,h,cert)


from itertools import permutations

def seeds(p):return [tuple(2 if i==j else -1 if p[i]<p[j]else 1 for j in range(len(p))) for i in range(len(p))]
def reachable(p,gs,X):
    seen=set(X);work=list(seen)
    while work:
        x=work.pop()
        for g in gs:
            y=advance(p,x,g)
            if y not in seen:seen.add(y);work.append(y)
    return seen

def cut_after(p,gs,gcut):
    X=reachable(p,gs,seeds(p));Y={advance(p,x,gcut)for x in X};Y={y for y in Y if 2 not in y}
    left={j for y in Y for j,z in enumerate(y)if z==0}
    for y in reachable(p,gs,Y):
        for g in gs:
            if 0 in advance(p,y,g)[-g:]:return False,('cross',y,g)
    right=set()
    for j,x in enumerate(seeds(p)):
        if any(0 in advance(p,y,g)[-g:]for y in reachable(p,gs,[x])for g in gs):right.add(j)
    return not(left&right),(len(X),len(Y),sorted(left),sorted(right))

@lru_cache(None)
def tail_edges(p,g,h):
    k=len(p);rt=relation_table(p,g)
    if rt is None:return None
    H,T=rt;U=domain(k,g);seed=seeds(p);E={}
    for a in range(g):
        rows={}
        for t in range(U[a],H+2):
            if t>=1:
                x=seed[a]
                for _ in range(t-1):x=advance(p,x,g)
            else:x=seed[(1-t)*g+a]
            y=advance(p,x,h)
            rows[t]=tuple(v==0 for v in y[-h:])
        E[a]=rows
    def fn(a,t):return E[a][min(t,H+1)]
    return H,T,fn

def tail_data(p,g,h,r,E):
    k=len(p);H,T,F=E;U=domain(k,g);V=[(a,i)for a in range(g)for i in range(r-U[a]+1)];W=[(g,j)for j in range(h)]
    G={v:set()for v in V+W}
    for j,(a,s) in enumerate(V):
        for b,t in V[j+1:]:
            if rel(T,a,b,t-s)==0:G[a,s].add((b,t));G[b,t].add((a,s))
        for j,z in enumerate(F(a,r-s)):
            if z:G[a,s].add((g,j));G[g,j].add((a,s))
    return G

def tail_active(p,g,h,E,R,B):
    G=tail_data(p,g,h,R,E);U=domain(len(p),g);A={}
    for a in range(g):
        I=[i for i in range(R-U[a]+1)if G[a,i]]
        if I:
            l,u=I[0],R-I[-1]
            assert I==list(range(l,R-u+1)) and l<=B and u<=B and l+u<R-1
            A[a]=(l,u)
    return A,tuple(j for j in range(h)if G[g,j])

@lru_cache(None)
def tail_cert(p,q,g,h):
    E=tail_edges(p,g,h);F=tail_edges(q,g,h)
    if E is None or F is None:return None
    hp,T,P=E;hq,S,Q=F;H=max(hp,hq,1);U=domain(len(p),g)
    A0,ra=active_bounds(len(p),g,hp,T);B0,rb=active_bounds(len(p),g,hq,S)
    B=H+max([abs(x)for t in list(A0.values())+list(B0.values())for x in t]+[abs(x)for x in U.values()]+[1])+3
    R=max(2*B+2,ra,rb)
    # Homogeneous interval and tail adjacency both stabilize in the boundary/interior zones.
    A,J=tail_active(p,g,h,E,R,B);C,K=tail_active(q,g,h,F,R,B)
    assert (A,J)==tail_active(p,g,h,E,R+1,B) and (C,K)==tail_active(q,g,h,F,R+1,B)
    if len(A)!=len(C)or len(J)!=len(K):return None
    def compatible(a,x,z,y):
        b,e,c=x;d,f,w=y
        if e==f:
            L=H+abs(w-c)+2
            return all((rel(T,a,z,j)==0)==(rel(S,b,d,e*j+w-c)==0)for j in range(-L,L+1))
        P1={rel(T,a,z,j)==0 for j in range(-H,H+1)};Q1={rel(S,b,d,j)==0 for j in range(-H,H+1)}
        return len(P1)==1 and P1==Q1
    for KK in permutations(K):
        tailmap=dict(zip(J,KK));opts={a:[]for a in A}
        for a,(l,u)in A.items():
            for b,(ll,uu)in C.items():
                if l+u!=ll+uu:continue
                for e,c in ((1,ll-l),(-1,l-uu)):
                    L=R+H+abs(c)+max(0,-u)+3
                    if any(tuple(P(a,t)[j]for j in J)!=tuple(Q(b,t-c if e==1 else s-c)[j]for j in KK)
                           for s in range(l,L+1)for t in range(u,L+1)if s+t>=R):continue
                    opts[a].append((b,e,c))
        aa=sorted(A,key=lambda a:len(opts[a]));mp={}
        def dfs(i,used):
            if i==len(aa):return dict(mp)
            a=aa[i]
            for x in opts[a]:
                if x[0] in used or not compatible(a,x,a,x):continue
                if any(not compatible(a,x,z,y)for z,y in mp.items()):continue
                mp[a]=x;z=dfs(i+1,used|{x[0]})
                if z is not None:return z
                del mp[a]
            return None
        result=dfs(0,set())
        if result is None:continue
        for r in range(1,R):
            G=tail_data(p,g,h,r,E);L=tail_data(q,g,h,r,F)
            if not exact_iso(G,{v:0 for v in G},L,{v:0 for v in L}):return None
        return (R,tuple(sorted(A.items())),tuple(sorted(C.items())),tuple(sorted(result.items())),tuple(sorted(tailmap.items())))
    return None


# The exceptional mixed-gap identity, after reversing/complementing the second pattern.
SPECIAL=(tuple(int(c)-1 for c in '124783569'),tuple(int(c)-1 for c in '136724589'))

@lru_cache(None)
def special_certificate():
    p,q=SPECIAL;gs=(5,6)
    assert gaps(p)==gaps(q)==(5,6,7,8)
    assert {7,8}<=ordinal_cuts(p,gaps(p))&ordinal_cuts(q,gaps(q))
    assert cut_after(p,gs,6)[0] and cut_after(q,gs,6)[0]
    plain=certify(p,q,5,0);tail=tail_cert(p,q,5,6)
    assert plain is not None and tail is not None
    return plain,tail

@lru_cache(None)
def new_equiv(p,q):
    from general_wait_replay_agent19 import equality_graphs
    if any(equality_graphs(p,r)for r in sym(q)):return True
    if any(p0==SPECIAL[0] and q0==SPECIAL[1] or p0==SPECIAL[1] and q0==SPECIAL[0]
           for p0 in sym(p)for q0 in sym(q)):
        special_certificate();return True
    return any(equivalent(a,b) is not None for a in sym(p)for b in sym(q))

def partition(G):
    from general_wait_replay_agent19 import equality_graphs
    # First exhaust the inexpensive labeled graph criterion. Do not rely on
    # the previous four special identities at length 7.
    base=[]
    for p in G:
        hit=[i for i,H in enumerate(base)if any(any(equality_graphs(p,r)for r in sym(q))for q in H)]
        H=[p]
        for i in reversed(hit):H+=base.pop(i)
        base.append(H)
    parts=[]
    for group in base:
        hit=[i for i,H in enumerate(parts)if any(new_equiv(p,q)for p in group for q in H)]
        H=list(group)
        for i in reversed(hit):H+=parts.pop(i)
        parts.append(H)
    return parts

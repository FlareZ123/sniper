"""Literal exchange checker for one interior pivot, arbitrary multiplicities.
Python 3 standard library. Every intermediate row, exact walk endpoint and total cost checked.
"""
from collections import Counter, defaultdict
import random


def valid(S,col,r,cap=None):
    return len(S)==r and max(Counter(col[a] for a in S).values(),default=0)<=(r-1 if cap is None else cap)


def difference_walk(X,Y,col,pivot):
    """Return an allowed alternating closed walk, shortened whenever possible."""
    r=len(X[0]); ins=defaultdict(list); outs=defaultdict(list)
    for i,(S,T) in enumerate(zip(X,Y)):
        u=(0,i)
        for a in sorted(S-T): v=(1,a); outs[u].append(v); ins[v].append(u)
        for a in sorted(T-S): v=(1,a); outs[v].append(u); ins[u].append(v)
    succ={}
    for u in sorted(outs):
        I=list(ins[u]); O=list(outs[u]); assert len(I)==len(O)
        if u[0]==0:
            pairs=[]
            for v in I[:]:
                w=next((w for w in O if col[v[1]]==col[w[1]]),None)
                if w is not None: pairs.append((v,w)); I.remove(v); O.remove(w)
            pairs+=list(zip(I,O))
        else: pairs=list(zip(I,O))
        for v,w in pairs: succ[v,u]=(u,w)
    if not succ: return []
    edge=min(succ); cur=edge; V=[]
    while True:
        V.append(cur[0]); cur=succ[cur]
        if cur==edge: break
    def allowed(U):
        for j,u in enumerate(U):
            if u[0]==0:
                i=u[1]; a=U[(j+1)%len(U)][1]; z=U[j-1][1]
                if not valid((X[i]-{a})|{z},col,r,r-2 if i==pivot else r-1): return False
        return True
    assert allowed(V)
    while True:
        seen=defaultdict(list); short=None
        for q,u in enumerate(V):
            for p in seen[u]:
                for U in (V[p:q],V[q:]+V[:p]):
                    if len(U)>=4 and allowed(U): short=U; break
                if short: break
            if short: break
            seen[u].append(q)
        if short is None: break
        V=short
    rows=[u for u in V if u[0]==0]; labels=[u for u in V if u[0]==1]
    assert len(labels)==len(set(labels))
    assert len([u for u in rows if u[1]!=pivot])==len(set(u for u in rows if u[1]!=pivot))
    assert rows.count((0,pivot))<=min(3,r//(r-2))
    return V


def solve(X,Y,col,anchor,stats):
    X=[set(S) for S in X]; Y=[set(S) for S in Y]; r=len(X[0]); k=len(X)
    assert Counter(a for S in X for a in S)==Counter(a for S in Y for a in S)
    assert all(valid(S,col,r) for S in X+Y)
    assert valid(X[anchor],col,r,r-2) and valid(Y[anchor],col,r,r-2)
    W=sum(len(S-T) for S,T in zip(X,Y)); D=len(X[anchor]-Y[anchor]); cost=0
    def swap(i,j,a,b):
        nonlocal cost
        assert i!=j and a in X[i]-X[j] and b in X[j]-X[i],(i,j,a,b,X)
        U=(X[i]-{a})|{b}; V=(X[j]-{b})|{a}
        assert valid(U,col,r) and valid(V,col,r),(i,j,a,b,U,V)
        X[i],X[j]=U,V; cost+=1
    def advance(i,K,p,q):
        R,A=K
        for j in range(p+1,q+1): swap(i,R[j-1],A[j-1],A[j])
    def segs(K,B):
        R,A=K; e=len(A)-1
        P=[p for p,a in enumerate(A) if a in B]+[e]
        assert P[0]==0 and A[e] not in B and len(P)==len(set(P))
        return list(zip(P,P[1:]))
    def blockers(K,B,S):
        A=K[1]; B=set(B); bad=[]
        for p,q in reversed(S):
            assert A[p] in B and A[q] not in B
            F=B-{A[p]}
            assert valid(F|{A[q]},col,r)
            if any(not valid(F|{A[j]},col,r) for j in range(p+1,q)):
                bad.append((p,q))
            B=F|{A[q]}
        return bad
    def reverse(i,K,S):
        for p,q in reversed(S): advance(i,K,p,q)
    def one_interior(i,K):
        B=X[i].copy(); A=K[1]; S=segs(K,B); bad=blockers(K,B,S)
        if not bad: reverse(i,K,S); stats['interior_single_plain']+=1; return
        assert len(bad)==1; p,q=bad[0]; l=S.index((p,q)); assert 0<l<len(S)-1
        w=S[l-1][0]; v=S[l+1][1]; C=col[A[-1]]
        h=next(j for j in range(p+1,q) if col[A[j]]==C)
        reverse(i,K,S[l+2:]); advance(i,K,p,h); advance(i,K,w,p)
        advance(i,K,q,v); advance(i,K,h,q); reverse(i,K,S[:l-1])
        stats['interior_single_interleave']+=1
    def two(i,K,L):
        B=X[i].copy(); A=K[1]; Z=L[1]; S=segs(K,B); T=segs(L,B)
        bad=blockers(K,B,S)
        if bad:
            assert bad==[S[0]] and len(S)>=2
            reverse(i,K,S[1:]); reverse(i,L,T); advance(i,K,*S[0]); stats['two_head_interleave']+=1; return
        B1=(B-{A[0]})|{A[-1]}; bad=blockers(L,B1,T)
        if bad:
            assert bad==[T[-1]] and len(T)>=2
            advance(i,L,*T[-1]); reverse(i,K,S); reverse(i,L,T[:-1]); stats['two_tail_interleave']+=1; return
        reverse(i,K,S); reverse(i,L,T); stats['two_plain']+=1
    def three(i,chains):
        for K in chains:
            assert len(segs(K,X[i]))==1; advance(i,K,0,len(K[1])-1)
        stats['three']+=1
    def ordinary(rows,A):
        s=len(rows); p=next((j for j in range(s) if col[A[j]]!=col[A[j-1]]),0)
        rows=rows[p:]+rows[:p]; A=A[p:]+A[:p]; i=rows[0]; K=(rows[1:],A); B=X[i].copy()
        S=segs(K,B); bad=blockers(K,B,S)
        if not bad: reverse(i,K,S); stats['ordinary_cheap']+=1; return
        if len(bad)==2:
            assert r==3 and len(S)==3 and set(bad)=={S[0],S[2]}
            b=S[0][1]; c=S[1][1]; e=S[2][1]; C=col[A[e]]; d=col[A[0]]
            h=next(j for j in range(1,b) if col[A[j]]==C); t=next(j for j in range(c+1,e) if col[A[j]]==d)
            advance(i,K,0,h); advance(i,K,c,t); advance(i,K,b,c); advance(i,K,h,b); advance(i,K,t,e)
            stats['ordinary_double']+=1; return
        assert len(bad)==1; P,Q=bad[0]
        for p,q in reversed(S):
            if (p,q)!=(P,Q): advance(i,K,p,q); continue
            F=X[i]-{A[p]}; C=col[next(iter(F))]; assert all(col[a]==C for a in F)
            j=max(j for j in range(p+1,q) if col[A[j]]==C); R=K[0]
            b=next(b for b in sorted(F-X[R[j]]) if col[b]==C)
            swap(i,R[j],b,A[j+1]); advance(i,K,j+1,q); advance(i,K,p,j); swap(i,R[j],A[j],b)
            stats['ordinary_buffer']+=1
    while X!=Y:
        V=difference_walk(X,Y,col,anchor); assert V
        start=V.index((0,anchor)) if (0,anchor) in V else next(j for j,u in enumerate(V) if u[0]==0)
        V=V[start:]+V[:start]; rows=[u[1] for u in V[::2]]; A=[u[1] for u in V[1::2]]
        s=len(rows); t=rows.count(anchor); oldcost=cost; endpoint=[S.copy() for S in X]
        for j,i in enumerate(rows): endpoint[i].remove(A[j]); endpoint[i].add(A[j-1])
        assert all(valid(S,col,r,r-2 if i==anchor else r-1) for i,S in enumerate(endpoint))
        if t==0: ordinary(rows,A)
        else:
            P=[j for j,i in enumerate(rows) if i==anchor]+[s]
            chains=[(rows[p+1:q],A[p:q]) for p,q in zip(P,P[1:])]
            assert all(len(K[0])>=1 for K in chains)
            if t==1: one_interior(anchor,chains[0])
            elif t==2: two(anchor,*chains)
            else: assert t==3; three(anchor,chains)
        assert X==endpoint and cost-oldcost<=s-t
        if t: assert cost-oldcost==s-t
    assert cost<=W-D<=r*(k-1)
    return cost


def fixture(r,B,chains,col):
    col=dict(col); X=[set(B)]; Y=[(set(B)-{A[0] for A in chains})|{A[-1] for A in chains}]
    label=max(col)+1; c=max(col.values())+1
    for A in chains:
        for a,b in zip(A,A[1:]):
            F=set(range(label,label+r-1)); label+=r-1
            for x in F: col[x]=c; c+=1
            X.append(F|{b}); Y.append(F|{a})
    return X,Y,col,0


def forced():
    for r in range(3,10):
        col={0:0,1:0,2:1,3:0,4:2,5:0,6:0}; B={0,2,4}
        for a in range(100,100+r-3): B.add(a); col[a]=0
        yield 'single-interleave',fixture(r,B,[list(range(7))],col)
    for r in (3,4):
        col={0:0,1:1,2:2 if r==3 else 0,3:1,10:1,11:2,12:0}; B={0,2,10}
        if r==4:B.add(100);col[100]=1
        yield 'two-head',fixture(r,B,[[0,1,2,3],[10,11,12]],col)
        col={0:0,1:0,2:1,10:1,11:2,12:2 if r==3 else 0,13:1,14:0}; B={0,10,12}
        if r==4:B.add(100);col[100]=1
        yield 'two-tail',fixture(r,B,[[0,1,2],[10,11,12,13,14]],col)
    yield 'three',fixture(3,{0,10,20},[[0,1,2],[10,11,12],[20,21,22]],{0:0,1:0,2:1,10:1,11:1,12:2,20:2,21:2,22:0})


def random_case(r,k,rng):
    n=r+rng.randrange(1,r*k+1); nc=rng.randrange(3,min(9,n)+1)
    col={a:rng.randrange(nc) for a in range(n)}; X=[]
    for i in range(k):
        for _ in range(100):
            S=set(rng.sample(range(n),r))
            if valid(S,col,r,r-2 if i==0 else r-1): break
        else:return None
        X.append(S)
    Y=[S.copy() for S in X]
    for _ in range(8*r*k):
        i,j=rng.sample(range(k),2)
        if not Y[i]-Y[j]: continue
        a=rng.choice(sorted(Y[i]-Y[j]));b=rng.choice(sorted(Y[j]-Y[i]));U=(Y[i]-{a})|{b};V=(Y[j]-{b})|{a}
        if valid(U,col,r,r-2 if i==0 else r-1) and valid(V,col,r,r-2 if j==0 else r-1):Y[i],Y[j]=U,V
    return X,Y,col,0

if __name__=='__main__':
    rng=random.Random(286122026); stats=Counter(); n=0
    for name,args in forced():
        before=stats.copy(); L=solve(*args,stats); print(name,'rank',len(args[0][0]),'cost',L,'branches',dict(stats-before),flush=True)
    assert stats['interior_single_interleave']==7 and stats['two_head_interleave']==2 and stats['two_tail_interleave']==2 and stats['three']==1
    for r in range(3,9):
        for k in range(2,13):
            for _ in range(55):
                args=random_case(r,k,rng)
                if args is None: continue
                solve(*args,stats); n+=1
    print('random instances',n);print(dict(sorted(stats.items())))

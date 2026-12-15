"""Full-VD certificates for all block graphs, with arbitrary clique sizes."""
from itertools import combinations
from collections import Counter
import random,sys
from two_degenerate_vd_agent43 import edge,check,extend
from subcubic_vd_agent43 import components,bounded_two,wide_base


def clique(X):return set(combinations(sorted(X),2))


def odd_seed(V):
    L=sorted(V);q=len(L);assert q%2 and q>=3
    R={(u,v):L[(i+j)%q] for i,u in enumerate(L) for j,v in enumerate(L) if u!=v}
    check(V,clique(V),R);return R


def add_odd_clique(V,H,R,a,W):
    assert a in V and not V&W and len(W)>=2 and len(W)%2==0
    L=sorted(W);C=[min(V)]+L;X=[a]+L;q=len(C)
    S=extend(V,R,W);J=H|clique(W|{a})
    for i,u in enumerate(X):
        for j,v in enumerate(X):
            if i!=j:S[u,v]=C[(i+j)%q]
    for u in W:
        for v,c in zip(sorted(V-{a}),sorted(V-{C[0]})):S[u,v]=c
    check(V|W,J,S);return J,S


def even_local(W,a,c,d,cycle=False):
    """An even clique, colored by an odd cyclic complete graph with vertex 0 deleted.
    Local missing phi(u), spare phi(2u); new-vertex label path or nonzero cycle.
    """
    L=sorted(W);k=len(L);q=k+2;assert k%2 and k>=1
    assert c!=d and c not in W and d not in W
    phi=[L[0],c,d]+L[1:];assert len(phi)==q
    to_row={phi[(2*u)%q]:u for u in range(2,q)}
    assert set(to_row)==set(L[1:])|{c}
    if cycle:
        assert k>=5
        P=L[1:];rows={to_row[P[(i+1)%len(P)]]:x for i,x in enumerate(P)};rows[to_row[c]]=L[0]
    else:
        rows={to_row[L[i+1]]:L[i] for i in range(k-1)};rows[to_row[c]]=L[-1]
    rows[1]=a
    assert set(rows.values())==W|{a}
    R={(x,y):phi[(u+v)%q] for u,x in rows.items() for v,y in rows.items() if u!=v}
    spare={x:phi[(2*u)%q] for u,x in rows.items() if u!=1}
    omit={x:phi[u] for u,x in rows.items() if u!=1}
    assert set(omit.values())==(W-{L[0]})|{d}
    return R,spare,omit


def add_even_clique(V,H,R,a,W):
    assert a in V and not V&W and len(W)%2 and len(H)>=3
    M,Q=check(V,H,R);active={v for e in Q for v in e}
    b=next(v for v in sorted(V-{a}) if M[v] in active);d=M[b];c=min(V-{d})
    f=next(v for v in sorted(V-{c,d}) if edge(d,v) in Q)
    x0=min(W);T,spare,omit=even_local(W,a,c,d)
    S=extend(V,R,W);S.update(T);J=H|clique(W|{a})
    S[b,x0]=d
    for u in W:
        slots=V-{a};colors=(V-{c,d})|{spare[u]}
        if u==x0:
            S[u,b]=f;slots=slots-{b};colors=colors-{f}
        assert len(slots)==len(colors)
        for v,l in zip(sorted(slots),sorted(colors)):S[u,v]=l
    M2,_=check(V|W,J,S);assert M2[b]==x0 and all(M2[v]==M[v] for v in V-{b}) and all(M2[v]==omit[v] for v in W)
    return J,S


def star_seed(B,z,a=None):
    """Even clique plus an isolate or pendant vertex: odd cyclic star rotation."""
    V=B|{z};L=[z]+sorted(B);q=len(L);assert q%2 and len(B)>=4
    H=clique(B)|({edge(z,a)} if a is not None else set())
    R={(u,v):L[(i+j)%q] for i,u in enumerate(L) for j,v in enumerate(L) if u!=v}
    leaves=sorted(B-({a} if a is not None else set()));assert len(leaves)>=3
    for i,v in enumerate(leaves):R[z,v]=leaves[(i+1)%len(leaves)]
    check(V,H,R);return H,R


def two_even_seed(A,B,a):
    assert not A&B and a not in A|B and len(A)%2 and len(B)%2
    if len(A)==1:return star_seed(B|{a},next(iter(A)),a)
    if len(B)==1:return star_seed(A|{a},next(iter(B)),a)
    V=A|B|{a};H=clique(A|{a})|clique(B|{a})
    if len(A)==len(B)==3:
        # Literal two-K4 seed, independently checked (no search during replay).
        mat=[[-1,4,1,2,6,3,5],[4,-1,5,0,3,2,6],[1,5,-1,4,3,6,0],
             [2,0,4,-1,1,5,6],[6,0,5,3,-1,2,1],[3,1,4,6,2,-1,0],[5,2,4,3,1,0,-1]]
        L=[a]+sorted(A)+sorted(B);R={(u,v):L[mat[i][j]] for i,u in enumerate(L) for j,v in enumerate(L) if i!=j}
        check(V,H,R);return H,R
    if len(A)==3:A,B=B,A
    a0=min(A);b0=min(B)
    R,sa,ma=even_local(A,a,a,b0,cycle=True);T,sb,mb=even_local(B,a,a,a0)
    R.update(T)
    for x in A:
        for y in B:
            R[x,y]=sa[x] if y==b0 else y
            R[y,x]=sb[y] if x==a0 else x
    M,_=check(V,H,R);assert M[a]==a and all(M[x]==ma[x] for x in A) and all(M[y]==mb[y] for y in B)
    return H,R


def block_decompose(V,H):
    """Elementary articulation recursion; rejects a nonclique terminal block."""
    out=[]
    for C,E in components(V,H):
        if len(C)<=1:continue
        if E==clique(C):out.append(C);continue
        for a in sorted(C):
            W=C-{a};J={e for e in E if a not in e};P=components(W,J)
            if len(P)>1:
                for U,B in P:out+=block_decompose(U|{a},{e for e in E if set(e)<=U|{a}})
                break
        else:raise ValueError('not a block graph')
    assert set().union(*(clique(B) for B in out))==H
    return out


def construct(V,H,solver,stats):
    V=set(V);H=set(H);assert len(V)>=4 and len(H) not in (1,2)
    if not H:return {(u,v):v for u in V for v in V if u!=v}
    blocks=block_decompose(V,H)
    odd=next((B for B in blocks if len(B)%2 and len(B)>=3),None)
    if odd is not None:
        U=set(odd);E=clique(U);R=odd_seed(U);blocks.remove(odd);stats['odd_seed']+=1
    else:
        K=next((B for B in blocks if len(B)>=4),None)
        if K is None:
            stats['forest']+=1
            return bounded_two(V,H,solver) if len(V)>=5 else wide_base(V,H,solver)
        assert K!=V,'even complete graph needs n+1 colors'
        C=next(C for C,J in components(V,H) if K<=C)
        if C!=V:
            z=min(V-C);U=K|{z};E,R=star_seed(K,z);blocks.remove(K);stats['isolate_seed']+=1
        else:
            D=next(B for B in blocks if B!=K and B&K);a=next(iter(K&D));assert K&D=={a}
            U=K|D;E,R=two_even_seed(K-{a},D-{a},a);blocks.remove(K);blocks.remove(D);stats['two_even_seed']+=1
    while blocks:
        D=next((B for B in blocks if len(U&B)==1),None)
        if D is None:
            D=blocks[0];assert not U&D
            a=min(D);R=extend(U,R,{a});U.add(a)
        a=next(iter(D&U));assert D&U=={a};W=D-U
        if len(D)%2:
            E,R=add_odd_clique(U,E,R,a,W);stats['odd_attach']+=1
        else:
            E,R=add_even_clique(U,E,R,a,W);stats['even_attach']+=1
        U|=W;blocks.remove(D)
    R=extend(U,R,V-U);assert E==H;check(V,H,R);return R


def test(solver):
    rng=random.Random(434370);stats=Counter();N=0
    # Every even and odd clique size, including a large even clique on a tiny triangle seed.
    V={0,1,2};H=clique(V);R=odd_seed(V)
    for s in range(2,42):
        W=set(range(3,s+2));a=rng.choice(sorted(V));E,T=(add_odd_clique if s%2 else add_even_clique)(V,H,R,a,W)
        check(V|W,E,T);N+=1
    # All pairs of even blocks through order 32 each, including K4,K4 and pendant cases.
    for s in range(4,34,2):
        for t in range(2,34,2):
            A=set(range(1,s));B=set(range(s,s+t-1));E,T=two_even_seed(A,B,0);check(A|B|{0},E,T);N+=1
    # Random full block decompositions, disconnected components and isolated vertices.
    for _ in range(180):
        V={0};H=set()
        for i in range(rng.randrange(1,10)):
            if rng.randrange(5)==0:V.add(max(V)+1)
            a=rng.choice(sorted(V));s=rng.randrange(2,13);W=set(range(max(V)+1,max(V)+s));H|=clique(W|{a});V|=W
        if rng.randrange(3)==0:V.add(max(V)+1)
        if len(V)<4 or len(H) in (1,2) or (len(V)%2==0 and H==clique(V)):continue
        L=list(range(len(V)));rng.shuffle(L);p=dict(zip(sorted(V),L));H={edge(p[u],p[v]) for u,v in H};V=set(L)
        T=construct(V,H,solver,stats);check(V,H,T);N+=1
    assert all(stats[k]>0 for k in ('odd_seed','isolate_seed','two_even_seed','odd_attach','even_attach'))
    print('block clique certificates',N,'seed/attachment counts',dict(stats));print('PASS')

if __name__=='__main__':test(sys.argv[1])

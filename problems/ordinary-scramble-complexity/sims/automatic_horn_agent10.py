#!/usr/bin/env python3
"""Finite diagnostics for automatic Horn renaming. Standard library only.

The analytic proof handles all graphs; the tests exhaust finite Boolean
relations, test actual graph deletion domains and sample larger families.
"""
from collections import deque
from itertools import combinations, product
from functools import lru_cache
import random
from relative_horn_agent10 import build, Graph


def litmask(ls):
    return sum(1 << x for x in set(ls))


def orient(x,n):
    return sum(1 << (2*i+((x>>i)&1)) for i in range(n))


def comp(M):
    out=0
    for a in bits(M): out |= 1 << (a^1)
    return out


def bits(M):
    while M:
        t=M&-M;yield t.bit_length()-1;M^=t


def reach(n,edges):
    R=[1<<i for i in range(2*n)]
    for a,b in edges:R[a]|=1<<b
    for k in range(2*n):
        for a in range(2*n):
            if R[a]>>k&1:R[a]|=R[k]
    return R


def implication_edges(clauses):
    return {(a^1,b) for a,b in clauses}|{(b^1,a) for a,b in clauses}


def canonical(n,R,order):
    if any((R[a]>>(a^1)&1) and (R[a^1]>>a&1) for a in range(2*n)):
        return None
    D=[tuple((R[a]>>b)&1 for a in order) for b in range(2*n)]
    Q=litmask(b for b in range(2*n) if D[b]>D[b^1]);assert Q.bit_count()==n
    assert all(R[a]&Q==R[a] for a in bits(Q))
    return Q


def model_set(n,clauses):
    return [orient(x,n) for x in range(1<<n) if all(orient(x,n)&((1<<a)|(1<<b)) for a,b in clauses)]


def partials(n):
    for signs in product((-1,0,1),repeat=n):
        yield litmask(2*i+sg for i,sg in enumerate(signs) if sg>=0)


def prime_forbidden(n,W):
    @lru_cache(None)
    def ex(L):return any(L&P==L for P in W)
    return [L for L in partials(n) if not ex(L) and all(ex(L^(1<<a)) for a in bits(L))]


def meet(P,T,Q):
    return Q^((P^Q)&(T^Q))


def all_prime_pairs(n,W):
    return {tuple(sorted((u,v))) for L in prime_forbidden(n,W) for u,v in combinations(bits(L),2)}


def pair_test(n,A,R,terms,u,v,q,principals):
    """Return retained-term witness or None using the two analytic tests."""
    U,V=1<<u,1<<v;exclude=U|V|(1<<(u^1))|(1<<(v^1))
    @lru_cache(None)
    def ax(L):return any(L&P==L for P in A)
    def witness(L):return next((s for s in terms if ax(L|s)),None)
    # Generate only small consistent lists of other literals.
    candidates=[a for a in range(2*n) if not (exclude>>a)&1]
    for k in range(q-1):
        for aa in combinations(candidates,k):
            M=litmask(aa)
            if M&comp(M):continue
            s,t=witness(M|U),witness(M|V)
            if s is not None and t is not None and witness(M|U|V) is None:
                return (s,t,'small',M)
    for P in principals:
        if (R[u]|R[v])&P!=(R[u]|R[v]):continue
        pool=[a for a in candidates if R[a]&P==R[a]]
        for s in terms:
            if not ax(s|U):continue
            for t in terms:
                if not ax(t|V):continue
                M=litmask(a for a in pool if ax(s|U|(1<<a)) and ax(t|V|(1<<a)))
                assert ax(M|s|U) and ax(M|t|V)
                if witness(M|U|V) is None:return (s,t,'principal',M)
    return None


def abstract_checks():
    rng=random.Random(31022026);relations=renamings=pairchecks=canonicalchecks=0
    # Exhaust every Boolean relation on three variables. This checks exact
    # renaming constraints independently of the DNF/graph representation.
    n=3;cube=[orient(x,n) for x in range(1<<n)]
    for z in range(1<<len(cube)):
        W={P for i,P in enumerate(cube) if z>>i&1};Pp=all_prime_pairs(n,W)
        for Q in cube:
            horn=all(meet(x,y,Q) in W for x,y in product(W,repeat=2))
            assert horn==all(not ((Q>>u&1) and (Q>>v&1)) for u,v in Pp)
            renamings+=1
        relations+=1
    # Arbitrary binary ambients and DNF terms, all abstract principal
    # orientations admitted for this oracle diagnostic. Actual graph tests
    # below use ONLY the principals at deleted graph vertices.
    for n in range(1,5):
        cube=[orient(x,n) for x in range(1<<n)]
        for _ in range(100):
            clauses=[tuple(rng.randrange(2*n) for _ in range(2)) for j in range(rng.randrange(2*n+1))]
            A=model_set(n,clauses)
            if not A:continue
            R=reach(n,implication_edges(clauses))
            terms=list({litmask(a for a in bits(rng.choice(A)) if rng.randrange(3)==0) for _ in range(6)})
            if rng.randrange(4)==0:terms=[]
            W={P for P in A if any(P&s==s for s in terms)};prime=all_prime_pairs(n,W)
            for u,v in combinations(range(2*n),2):
                if u//2==v//2:continue
                w=pair_test(n,A,R,terms,u,v,2,cube)
                assert bool(w)==((u,v) in prime)
                if w and w[2]=='principal':
                    # Even when no principal chosen is an A-model the oracle
                    # cannot generate a spurious pair: its explicit extensions
                    # below are independently tested.
                    s,t,_,M=w;assert any(P&(M|s|(1<<u))==M|s|(1<<u) for P in A)
                    assert any(P&(M|t|(1<<v))==M|t|(1<<v) for P in A)
                pairchecks+=1
            E=implication_edges(clauses)|{(u,v^1) for u,v in prime}|{(v,u^1) for u,v in prime}
            order=list(range(2*n));rng.shuffle(order);Q=canonical(n,reach(n,E),order)
            exact={P for P in A if all(meet(x,y,P) in W for x,y in product(W,repeat=2))}
            assert (Q is not None)==bool(exact)
            if Q is not None:assert Q in exact
            canonicalchecks+=1
    print('abstract:',relations,'all three-variable relations;',renamings,'renaming checks;',pairchecks,'two-test pair checks;',canonicalchecks,'canonical SCC checks')


def graph_oracle(G,H,r,cuts,A,R):
    n=len(cuts);Cs=G.components(H)
    terms=[]
    for C in Cs:
        # F contains only empty; omit the forced full/empty variable.
        s=litmask(2*j+int(C&S==C) for j,(S,T) in enumerate(cuts) if C&S==C or C&T==C)
        terms.append(s)
    terms=[s for s in set(terms) if not any(t!=s and t&s==t for t in terms)]
    W={P for P in A if any(P&s==s for s in terms)}
    # Independently build every orientation-domain relation using intersection.
    assert W=={P for P in A if any(all(C&(S if P>>(2*j+1)&1 else T) for j,(S,T) in enumerate(cuts)) for C in Cs)}
    Ps=[litmask(2*j+int(bool(S>>a&1)) for j,(S,T) in enumerate(cuts)) for a in H]
    q=max(2,r*len(H));prime=prime_forbidden(n,W);long=0;bad_principal=0
    for L in prime:
        if L.bit_count()>q:
            U=0
            for a in bits(L):U|=R[a]
            assert any(U&P==U for P in Ps)
            long+=1
            if any(U&P==U and P not in A for P in Ps):bad_principal+=1
    pairs={tuple(sorted((u,v))) for L in prime for u,v in combinations(bits(L),2)}
    checks=principals=0
    for u,v in combinations(range(2*n),2):
        if u//2==v//2:continue
        w=pair_test(n,A,R,terms,u,v,q,Ps)
        assert bool(w)==((u,v) in pairs)
        checks+=1;principals+=bool(w and w[2]=='principal')
    return checks,long,principals,bad_principal


def literal_cuts(G,r):
    n=len(G.adj);allmask=(1<<n)-1
    return [(S,allmask^S) for S in range(1,1<<(n-1)) if sum(w for a,b,w in G.edges if bool(S>>a&1)!=bool(S>>b&1))<r]


def graph_checks():
    rng=random.Random(18122026);checks=longs=principals=bad=domains=0
    for n in range(3,8):
        G=Graph();G.adj=[[] for i in range(n+1)]
        for i in range(1,n+1):G.edge(0,i,1)
        cuts=literal_cuts(G,2);assert len(cuts)==n
        for clauses in [[],[(1,3)],[(0,3)],[(0,2),(4,1)]]:
            A=model_set(n,clauses);R=reach(n,implication_edges(clauses))
            a,b,c,d=graph_oracle(G,{0},2,cuts,A,R);checks+=a;longs+=b;principals+=c;bad+=d;domains+=1
    # Random connected small weighted graphs with manageable literal universe.
    for _ in range(75):
        n=rng.randrange(3,7);r=rng.randrange(2,4);G=Graph();G.adj=[[] for i in range(n)]
        for v in range(1,n):G.edge(v,rng.randrange(v),rng.randrange(1,r+1))
        for u,v in combinations(range(n),2):
            if rng.randrange(8)==0 and not any(w==v for w,_ in G.adj[u]):G.edge(u,v,rng.randrange(1,r+1))
        cuts=literal_cuts(G,r);N=len(cuts)
        if not N or N>7:continue
        clauses=[tuple(rng.randrange(2*N) for _ in range(2)) for j in range(rng.randrange(N+1))]
        A=model_set(N,clauses)
        if not A:continue
        R=reach(N,implication_edges(clauses))
        for size in range(r):
            for H in combinations(range(n),size):
                a,b,c,d=graph_oracle(G,set(H),r,cuts,A,R);checks+=a;longs+=b;principals+=c;bad+=d;domains+=1
    # Four-leaf star at r=3. The two pair-leaf shores t,w must have at
    # least one inward sign. Every leaf-principal is an A-model, but the
    # center-principal is not. All four outward singleton literals are
    # a long minimal forbidden assignment, and its closure stays principal.
    G=Graph();G.adj=[[] for _ in range(5)]
    for i in range(1,5):G.edge(0,i,1)
    cuts=literal_cuts(G,3);N=len(cuts);assert N==10
    def literal(S):
        j,side=next((j,int(S==a)) for j,(a,b) in enumerate(cuts) if S in (a,b));return 2*j+side
    t,w=literal((1<<1)|(1<<2)),literal((1<<3)|(1<<4));cl=[(t,w)]
    A=model_set(N,cl);R=reach(N,implication_edges(cl));P=litmask(literal(((1<<5)-1)^(1<<i)) for i in range(1,5))
    Pa=litmask(2*j+int(bool(S&1)) for j,(S,T) in enumerate(cuts));assert Pa not in A
    U=0
    for a in bits(P):U|=R[a]
    assert P.bit_count()==4 and U&Pa==U
    terms=[litmask(2*j+int(bool(S>>i&1)) for j,(S,T) in enumerate(cuts)) for i in range(1,5)]
    assert all(s in A for s in terms) and not any(s&P==P for s in terms)
    assert all(any(s&(P^(1<<a))==P^(1<<a) for s in terms) for a in bits(P))
    for u,v in combinations(bits(P),2):
        ans=pair_test(N,A,R,terms,u,v,2,[Pa]);assert ans and ans[2]=='principal'
    longs+=1;bad+=1;principals+=6;checks+=6;domains+=1
    assert longs and principals and bad
    print('actual graphs:' ,domains,'deletion domains;',checks,'pair checks;',longs,'long prime assignments;',principals,'principal-test pairs;',bad,'long primes with some principal not an A-model')


def core_search_checks():
    rng=random.Random(19122026);cases=nodes=paths=0
    jobs=[]
    for n in range(2,5):
        for _ in range(130):
            clauses=[tuple(rng.randrange(2*n) for _ in range(2)) for j in range(rng.randrange(n+1))]
            A=model_set(n,clauses)
            if not A:continue
            ts=list({litmask(a for a in bits(rng.choice(A)) if rng.randrange(2)==0) for _ in range(7)})
            if len(ts)>6:ts=ts[:6]
            ds=[rng.sample(ts,rng.randrange(len(ts)+1)) for _ in range(3)]
            jobs.append((n,clauses,A,ds,None))
    # Exactly-one and exactly-two relations on the same three bits are
    # individually not renamable Horn; their terms are disjoint, so any
    # simultaneous valid core must delete at least one from each.
    n=3;A=model_set(n,[])
    one=[orient(x,n) for x in (1,2,4)];two=[orient(x,n) for x in (3,5,6)]
    jobs.extend([(n,[],A,[one],1),(n,[],A,[one,two],2)])
    for n,clauses,A,ds,known in jobs:
            E0=implication_edges(clauses)
            T=set().union(*(set(d) for d in ds))
            def relations(B):return [{P for P in A if any(P&s==s for s in D if s not in B)} for D in ds]
            def valid(B):return any(all(all(meet(x,y,Q) in W for x,y in product(W,repeat=2)) for W in relations(B)) for Q in A)
            opt=next(k for k in range(len(T)+1) if any(valid(set(B)) for B in combinations(T,k)))
            if known is not None:assert opt==known
            def branch(B,budget):
                nonlocal nodes,paths
                nodes+=1;E=set(E0);cert={}
                for D,W in zip(ds,relations(B)):
                    rem=set(D)-B
                    for L in prime_forbidden(n,W):
                        for u,v in combinations(bits(L),2):
                            s=next(s for s in rem if any(P&(s|(L^(1<<v)))==s|(L^(1<<v)) for P in A))
                            t=next(t for t in rem if any(P&(t|(L^(1<<u)))==t|(L^(1<<u)) for P in A))
                            for a,b in [(u,v^1),(v,u^1)]:E.add((a,b));cert[a,b]=(s,t)
                R=reach(n,E);Q=canonical(n,R,list(range(2*n)))
                if Q is not None:
                    assert all(all(meet(x,y,Q) in W for x,y in product(W,repeat=2)) for W in relations(B))
                    return B
                if not budget:return None
                S=next(a for a in range(2*n) if R[a]>>(a^1)&1 and R[a^1]>>a&1)
                def path(a,b):
                    seen={a:None};Q=deque([a])
                    while b not in seen:
                        x=Q.popleft()
                        for u,v in E:
                            if u==x and v not in seen:seen[v]=u;Q.append(v)
                    out=[]
                    while b!=a:out.append((seen[b],b));b=seen[b]
                    return out
                es=path(S,S^1)+path(S^1,S);paths+=1
                W=set().union(*(set(cert[e]) for e in es if e not in E0));assert W
                for s in W:
                    ans=branch(B|{s},budget-1)
                    if ans is not None:return ans
                return None
            for k in range(opt+1):
                ans=branch(set(),k)
                assert (ans is not None)==(k==opt)
            assert len(ans)==opt;cases+=1
    print('minimum cores:',cases,'brute-force comparisons;',nodes,'search nodes;',paths,'contradictory path certificates')


def chain_checks():
    rng=random.Random(23122026);domains=meets=refchecks=pairchecks=0
    for d,m,L in [(3,1,0),(3,2,0),(3,3,0),(3,7,0),(3,1,5),(3,2,4)]:
        G,info,qe,q,base,cuts,models,leaves=build(d,m,L);rev={v:x for x,v in models.items()}
        pos={x:[S if x>>j&1 else T for j,(_,S,T) in enumerate(cuts)] for x in models}
        allowed={rev[i,J] for i in range(m) for J in (0,1,2,4)}
        Hs=[set(),*({v} for v in range(len(G.adj)))];special=[]
        for i,I in enumerate(info):
            H={B[0] for B in I['B']}|{I['z']}|{B[0] for B in I['first']};special.append(H);Hs.append(H)
        for i,I in enumerate(info):
            for p,q in combinations(I['ps'],2):Hs.append({p,q})
        for _ in range(25):Hs.append(set(rng.sample(range(len(G.adj)),rng.randrange(3*d))))
        survived=set(models)
        for H in Hs:
            Cs=G.components(H);D={x for x,P in pos.items() if any(all(C&S for S in P) for C in Cs)}
            for i in range(m):assert rev[i,0] in D
            for Q in allowed:
                assert all(Q^((x^Q)&(y^Q)) in D for x,y in product(D,repeat=2));meets+=len(D)**2
            survived={Q for Q in survived if all(Q^((x^Q)&(y^Q)) in D for x,y in product(D,repeat=2))}
            domains+=1
        assert survived==allowed;refchecks+=len(models)
        # Check the semantic completeness of K=A + forbidden inward pairs.
        # All cheap variants of a sign are kept as separate variables.
        N=len(cuts);A=[orient(x,N) for x in models];B=[orient(x,N) for x in allowed]
        # Bitsets of model indices satisfying a literal make even leaf
        # inflation manageable. Compare each two-literal feasibility.
        def support(M):
            S=[0]*(2*N)
            for i,P in enumerate(M):
                for u in bits(P):S[u]|=1<<i
            return S
        U,V=support(A),support(B)
        for u,v in combinations(range(2*N),2):
            if u//2==v//2:continue
            if (U[u]&U[v]) and not (V[u]&V[v]):
                lu,lv=cuts[u//2][0],cuts[v//2][0]
                assert u%2 and v%2 and lu[0]==lv[0]=='branch' and lu[1]==lv[1] and lu[2]!=lv[2]
            pairchecks+=1
        assert all(bool(U[u])==bool(V[u]) for u in range(2*N))
    print('chain family:',domains,'deletion domains;',meets,'allowed-reference meet checks;',refchecks,'exact reference cases;',pairchecks,'semantic pair checks')


if __name__=='__main__':
    abstract_checks();graph_checks();core_search_checks();chain_checks();print('PASS')

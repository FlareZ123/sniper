#!/usr/bin/env python3
"""Independent Agent7 directed-message recognition and weighted good-packing oracle."""
from collections import defaultdict
from functools import lru_cache
from itertools import product, combinations
import networkx as nx

def edge(u,v):
    return (u,v) if u<v else (v,u)

class Model:
    def __init__(self, tree, paths):
        # Paths specified as edge sets, with separately identifiable labels.
        # Simultaneously contract all but one representative of each maximal clique mask.
        T=nx.Graph(tree); P=[frozenset(edge(*e) for e in p) for p in paths]
        M=defaultdict(set)
        for i,p in enumerate(P):
            for e in p: M[e].add(i)
        bymask=defaultdict(list)
        for e in T.edges:
            e=edge(*e); bymask[frozenset(M[e])].append(e)
        masks=[k for k in bymask if k and not any(k<l for l in bymask)]
        keep={min(bymask[k]) for k in masks}
        F=nx.Graph(); F.add_nodes_from(T); F.add_edges_from(edge(*e) for e in T.edges if edge(*e) not in keep)
        rep={v:min(c) for c in nx.connected_components(F) for v in c}
        mapping={e:edge(rep[e[0]],rep[e[1]]) for e in keep}
        self.T=nx.Graph(); self.T.add_nodes_from(set(rep.values())); self.T.add_edges_from(mapping.values())
        self.P=[frozenset(mapping[e] for e in p if e in keep) for p in P]
        self.active={i for i,p in enumerate(self.P) if p}
        self.isolated=set(range(len(P)))-self.active
        self.E=frozenset(edge(*e) for e in self.T.edges)
        self.K={e:frozenset(i for i in self.active if e in self.P[i]) for e in self.E}
        self.types={x:defaultdict(set) for x in self.T}
        for i,p in enumerate(self.P):
            t=defaultdict(list)
            for e in p:
                for x in e: t[x].append(e)
            for x,es in t.items():
                assert 1<=len(es)<=2
                self.types[x][frozenset(es)].add(i)
        self.B={}
        self.D=[set(p) for p in self.P]
        for x in self.T:
            for y in self.T[x]:
                e=edge(x,y)
                options=[s-{e} for s in self.types[x] if e in s]
                if all(len(a)==1 for a in options):
                    others=frozenset().union(*options)
                    assert len(others)!=1
                    if len(others)==2:
                        self.B[x,e]=others
                        for i in self.types[x].get(others,()):
                            self.D[i].add(e)
        self.owner={i:min(v for e in self.P[i] for v in e) for i in self.active}

    def oracle(self, region=None, allowed=None, required=None, weights=None, prescribed=()):
        return Oracle(self,region,allowed,required,weights,prescribed)

class Oracle:
    """Component messages; maximization of signed integer label weights.
       A result None means infeasible. A tuple (value,local labels) is a feasible optimum.
    """
    def __init__(self, M, region=None, allowed=None, required=None, weights=None, prescribed=()):
        self.M=M
        self.E=M.E if region is None else frozenset(region)
        self.A={i for i in (M.active if allowed is None else allowed) if M.P[i] and M.P[i]<=self.E}
        self.W=self.E if required is None else frozenset(required)
        assert self.W<=self.E
        self.w=defaultdict(int,{} if weights is None else weights)
        self.F=frozenset(prescribed)
        self.bad=not self.F<=self.A
        self.forced_at=defaultdict(set)
        for i in self.F & self.A:
            for v in {v for e in M.P[i] for v in e}: self.forced_at[v].add(i)
        self.adj=defaultdict(list)
        for e in self.E:
            u,v=e; self.adj[u].append(v); self.adj[v].append(u)
        self.calls=0

    @lru_cache(None)
    def msg(self,x,p,state):
        """For boundary edge xp: label (int), U(unused), C(bridge), N(no bridge)."""
        return self.local(x,p,state)

    def local(self,x,p=None,state="U",force=(),unused=()):
        self.calls+=1
        if self.bad: return None
        M=self.M
        pe=None if p is None else edge(x,p)
        force=set(force)|self.forced_at[x]; unused=set(unused)
        banned_pair=None; required_pair=None
        if p is not None:
            if isinstance(state,int):
                force.add(state)
            else:
                unused.add(pe)
                if state=="C":
                    required_pair=M.B.get((x,pe))
                    if required_pair is None: return None
                elif state=="N":
                    banned_pair=M.B.get((x,pe))
        # Base score of each child (unmatched, no local bridge); hard requirements
        # are predicates each of which can be hit at most once in a matching.
        req=[]; base={}; bonus={}; child={}
        for y in self.adj[x]:
            if y==p: continue
            e=edge(x,y)
            U=self.msg(y,x,"U")
            C=self.msg(y,x,"C") if e in self.W else None
            b=M.B.get((x,e))
            child[e]=(y,U,C,b)
            if U is None:
                req.append(("vertex",e))
                base[e]=0; bonus[e]=0
            elif e in self.W and C is None:
                req.append(("cover",e,b) if b else ("vertex",e))
                base[e]=U[0]; bonus[e]=0
            elif e in self.W:
                base[e]=C[0]; bonus[e]=U[0]-C[0]
                assert bonus[e]>=0
            else:
                base[e]=U[0]; bonus[e]=0
        if required_pair is not None: req.append(("pair",required_pair))
        def hits(s,r):
            if r[0]=="vertex": return r[1] in s
            if r[0]=="pair": return s==r[1]
            return r[1] in s or s==r[2]
        cand={}
        for s,labels in M.types[x].items():
            if not s<=self.E or s&unused or s==banned_pair: continue
            for i in labels & self.A:
                val=self.w[i] if M.owner[i]==x else 0
                ok=True
                for e,(y,U,C,b) in child.items():
                    if e in s:
                        ans=self.msg(y,x,i)
                        if ans is None:
                            ok=False; break
                        val+=ans[0]-base[e]
                    elif s==b:
                        val+=bonus[e]
                if ok:
                    # terminals have distinct private dummy vertices, never host edges
                    endpoints=tuple(sorted(s))
                    if len(endpoints)==1: endpoints=(endpoints[0],("dummy",i))
                    cand[i]=(s,endpoints,val)
        chosen=[]; occupied=set(); score=sum(base.values()); hit=set()
        for i in force:
            if i not in cand: return None
            s,ends,v=cand[i]
            if any(a in occupied for a in ends): return None
            occupied.update(ends); chosen.append(i); score+=v
            hit.update(j for j,r in enumerate(req) if hits(s,r))
        # Lexicographic objective: satisfy all hard requirements, then maximize weight.
        rem=[j for j in range(len(req)) if j not in hit]
        scale=1+2*sum(abs(v) for _,_,v in cand.values())
        G=nx.Graph()
        for i,(s,ends,v) in cand.items():
            a,b=ends
            if a in occupied or b in occupied: continue
            h=sum(hits(s,req[j]) for j in rem)
            z=scale*h+v
            if not G.has_edge(a,b) or G[a][b]["weight"]<z:
                G.add_edge(a,b,weight=z,label=i)
        for a,b in nx.max_weight_matching(G,weight="weight"):
            i=G[a][b]["label"]; s,_,v=cand[i]
            chosen.append(i); score+=v
            hit.update(j for j,r in enumerate(req) if hits(s,r))
        if len(hit)!=len(req): return None
        return score,tuple(chosen)

    def solve(self,root=None,force=(),unused=()):
        if not self.E:
            return (0,tuple()) if not force and not self.F else None
        x=min(self.adj) if root is None else root
        return self.local(x,force=force,unused=unused)

    def trace(self,root=None,force=(),unused=()):
        """Recover the selected labels for a feasible root optimum."""
        if not self.E: return set()
        x=min(self.adj) if root is None else root
        ans=self.solve(x,force,unused)
        if ans is None: return None
        def rec(x,p,ans):
            chosen=set(ans[1]); types={s for s,ls in self.M.types[x].items() if ls&chosen}
            for y in self.adj[x]:
                if y==p: continue
                e=edge(x,y)
                labels=[i for i in ans[1] if e in self.M.P[i]]
                if labels: state=labels[0]
                elif e in self.W and self.M.B.get((x,e)) not in types: state="C"
                else: state="U"
                sub=self.msg(y,x,state)
                assert sub is not None
                chosen.update(rec(y,x,sub))
            return chosen
        return rec(x,None,ans)

def local_recognize(M):
    """Recognition indexed by local path types, not entire inserting paths."""
    if not M.E: return True,0,0
    O=M.oracle()
    if O.solve() is None: return False,O.calls,0
    tests=0
    for x in M.T:
        for tau in M.types[x]:
            # Remove just incident type spokes; the x component is the repair component.
            seen={x}; todo=[x]; region=set()
            while todo:
                u=todo.pop()
                for v in M.T[u]:
                    e=edge(u,v)
                    if e in tau: continue
                    region.add(e)
                    if v not in seen: seen.add(v); todo.append(v)
            opts=[(None,*M.K[e]) for e in tau]
            for state in product(*opts):
                force={i for i in state if i is not None}
                unused={e for e,i in zip(tau,state) if i is None}
                if O.local(x,force=force,unused=unused) is None: continue
                C=set().union(*(M.D[i] for i in force))&region
                B=set().union(*(M.P[i] for i in force))&region
                body={x}|{v for e in B for v in e}
                W=set(B)
                for e in C-B:
                    u,v=e
                    assert (u in body) != (v in body)
                    if v in body: u,v=v,u
                    if O.msg(v,u,"N") is not None: W.add(e)
                W={e for e in W if M.B.get((x,e))!=tau}
                if not W: continue
                tests+=1
                repair=M.oracle(C,required=W)
                if repair.solve(root=x) is None: return False,O.calls,tests
    return True,O.calls,tests

def maximal_packings(P):
    G=nx.Graph(); G.add_nodes_from(range(len(P)))
    G.add_edges_from((i,j) for i,j in combinations(range(len(P)),2) if not P[i]&P[j])
    yield from (set(c) for c in nx.find_cliques(G))

def good_graph(P,S):
    out=set(range(len(P)))-S
    return all(not(P[i]&P[j]) or any(P[i]&P[k] and P[j]&P[k] for k in S)
               for i,j in combinations(out,2))

def brute_good(M,region,required,allowed):
    A=sorted(allowed)
    for bits in range(1<<len(A)):
        S=[i for j,i in enumerate(A) if bits>>j&1]
        if any(M.P[i]&M.P[j] for i,j in combinations(S,2)): continue
        if required<=set().union(*(M.D[i] for i in S)): yield set(S)

def run_tests(seed=719180, count=1000):
    import random
    rng=random.Random(seed)
    yes=0; calls=0; repairs=0; wtests=0; ntests=0
    for t in range(count):
        size=rng.randrange(2,11)
        T=nx.from_prufer_sequence([rng.randrange(size) for _ in range(size-2)])
        ap=[frozenset(edge(*e) for e in zip(p,p[1:]))
            for a,b in combinations(T,2) for p in [nx.shortest_path(T,a,b)]]
        P=rng.sample(ap,rng.randrange(1,min(15,len(ap))+1))
        if rng.random()<.25: P.append(rng.choice(P))
        if rng.random()<.1: P.append(frozenset())
        M=Model(T,P)
        # Reduction and direct graph condition independently verified.
        assert all(bool(P[i]&P[j])==bool(M.P[i]&M.P[j]) for i,j in combinations(range(len(P)),2))
        assert all(M.D[i]=={e for e in M.E if all(M.P[i]&M.P[j] for j in M.K[e])} for i in M.active)
        allmax=list(maximal_packings(P))
        good=[S for S in allmax if good_graph(P,S)]
        want=len(good)==len(allmax)
        got,nc,nr=local_recognize(M)
        assert got==want,(t,P,want)
        yes+=got; calls+=nc; repairs+=nr
        weights={i:rng.randrange(-7,8) for i in M.active}
        O=M.oracle(weights=weights)
        ans=O.solve()
        wantval=max((sum(weights.get(i,0) for i in S) for S in good),default=None)
        assert (ans[0] if ans is not None else None)==wantval,(t,"weighted")
        if ans is not None:
            S=O.trace()|M.isolated
            assert S in good and sum(weights.get(i,0) for i in S)==ans[0]
        wtests+=1
        # Test N messages on actual side components by unrestricted exhaustive subsets.
        if M.E and len(M.active)<=13:
            e=rng.choice(tuple(sorted(M.E))); u,v=e
            if rng.randrange(2):u,v=v,u
            TT=M.T.copy(); TT.remove_edge(*e)
            vs=nx.node_connected_component(TT,v)
            side={edge(*f) for f in TT.subgraph(vs).edges}
            allowed={i for i in M.active if M.P[i]<=side and e not in M.D[i]}
            wantN=next(brute_good(M,side,side,allowed),None) is not None
            assert (O.msg(v,u,"N") is not None)==wantN,(t,"N",u,v)
            ntests+=1
    print(dict(seed=seed,instances=count,yes=yes,root_or_message_matchings=calls,nonempty_repairs=repairs,weighted_checks=wtests,N_checks=ntests))

def strong_clique_certificate(M):
    """Call only after recognition YES. Return strong clique cover and integer weights."""
    K=set(M.K.values())
    for x in M.T:
        spokes=[edge(x,y) for y in M.T[x]]
        for trip in combinations(spokes,3):
            trip=set(trip)
            C=frozenset(i for s,ls in M.types[x].items() if len(s)==2 and s<=trip for i in ls)
            if C: K.add(C)
    K.update(frozenset({i}) for i in M.isolated)
    strong={C for C in K if C&M.isolated or M.oracle(allowed=M.active-C).solve() is None}
    # Select at most one clique per uncovered edge / vertex.
    cover=[]
    edges={(i,j) for i,j in combinations(range(len(M.P)),2) if M.P[i]&M.P[j]}
    for i,j in sorted(edges):
        if not any({i,j}<=C for C in cover):
            C=min((C for C in strong if {i,j}<=C), key=lambda C:tuple(sorted(C)))
            cover.append(C)
    for i in range(len(M.P)):
        if not any(i in C for C in cover):
            cover.append(min((C for C in strong if i in C),key=lambda C:tuple(sorted(C))))
    base=len(M.P)+1
    w=[sum(base**j for j,C in enumerate(cover) if i in C) for i in range(len(M.P))]
    target=sum(base**j for j in range(len(cover)))
    return cover,w,target

def run_extra_tests(seed=77931,count=500):
    import random
    rng=random.Random(seed)
    certs=0; weighted_partial=0; subset_checks=0
    for t in range(count):
        size=rng.randrange(2,10)
        T=nx.from_prufer_sequence([rng.randrange(size) for _ in range(size-2)])
        ap=[frozenset(edge(*e) for e in zip(p,p[1:]))
            for a,b in combinations(T,2) for p in [nx.shortest_path(T,a,b)]]
        P=rng.sample(ap,rng.randrange(1,min(11,len(ap))+1))
        if rng.random()<.2: P.append(rng.choice(P))
        if rng.random()<.1: P.append(frozenset())
        M=Model(T,P)
        W={e for e in M.E if rng.random()<.6}
        A={i for i in M.active if rng.random()<.8}
        F={i for i in A if rng.random()<.2}
        weights={i:rng.randrange(-17,18) for i in M.active}
        oracle=M.oracle(allowed=A,required=W,weights=weights,prescribed=F)
        ans=oracle.solve()
        feasible=[S for S in brute_good(M,M.E,W,A) if F<=S]
        expected=max((sum(weights[i] for i in S) for S in feasible),default=None)
        assert (ans[0] if ans is not None else None)==expected,(t,"weighted partial")
        if ans is not None:
            S=oracle.trace()
            assert S in feasible and sum(weights[i] for i in S)==expected
        weighted_partial+=1
        allmax=list(maximal_packings(P))
        if not all(good_graph(P,S) for S in allmax): continue
        cover,w,target=strong_clique_certificate(M)
        assert all(wi>0 for wi in w)
        assert all(len(S&C)==1 for S in allmax for C in cover)
        assert all(not(P[i]&P[j]) or any({i,j}<=C for C in cover)
                   for i,j in combinations(range(len(P)),2))
        # Check actual integer weighting against every subset, not merely maximal stable sets.
        maximals={frozenset(S) for S in allmax}
        for mask in range(1<<len(P)):
            S=frozenset(i for i in range(len(P)) if mask>>i&1)
            assert (sum(w[i] for i in S)==target)==(S in maximals)
            subset_checks+=1
        certs+=1
    print(dict(seed=seed,instances=count,weighted_partial=weighted_partial,integer_certificates=certs,subset_checks=subset_checks))


def affine_basis(M):
    """Integer difference basis of the affine hull of full-D-cover packings."""
    from sympy import Matrix
    from math import lcm
    n=len(M.P)
    first=M.oracle().trace()
    if first is None: return None
    first|=M.isolated
    chi=lambda S: [int(i in S) for i in range(n)]
    x0=chi(first); rows=[]
    while True:
        mat=Matrix(rows) if rows else Matrix.zeros(0,n)
        found=False
        for direction in mat.nullspace():
            scale=lcm(*(int(v.q) for v in direction))
            z=[int(v*scale) for v in direction]
            v0=sum(a*b for a,b in zip(z,x0))
            for sign in (1,-1):
                O=M.oracle(weights={i:sign*z[i] for i in M.active})
                S=O.trace()|M.isolated
                x=chi(S)
                if sum(a*b for a,b in zip(z,x))!=v0:
                    rows.append([a-b for a,b in zip(x,x0)])
                    found=True; break
            if found: break
        if not found: return x0,rows

def compressed_certificate(M):
    """Use a linear basis of strong clique indicators, not every clique."""
    from sympy import Matrix
    n=len(M.P)
    K=set(M.K.values())
    for x in M.T:
        spokes=[edge(x,y) for y in M.T[x]]
        for trip in combinations(spokes,3):
            trip=set(trip)
            C=frozenset(i for s,ls in M.types[x].items() if len(s)==2 and s<=trip for i in ls)
            if C: K.add(C)
    K.update(frozenset({i}) for i in M.isolated)
    strong=sorted((C for C in K if C&M.isolated or M.oracle(allowed=M.active-C).solve() is None),
                  key=lambda C:tuple(sorted(C)))
    if not n: return [],[],0
    M0=Matrix([[int(i in C) for i in range(n)] for C in strong])
    pivots=M0.T.rref()[1]
    basis=[strong[j] for j in pivots]
    base=n+1
    w=[sum(base**j for j,C in enumerate(basis) if i in C) for i in range(n)]
    target=sum(base**j for j in range(len(basis)))
    return basis,w,target

def run_affine_tests(seed=745129,count=300):
    from sympy import Matrix
    import random
    rng=random.Random(seed)
    nonempty=0; yes=0; subsets=0; totalrank=0
    for t in range(count):
        size=rng.randrange(2,9)
        T=nx.from_prufer_sequence([rng.randrange(size) for _ in range(size-2)])
        ap=[frozenset(edge(*e) for e in zip(p,p[1:]))
            for a,b in combinations(T,2) for p in [nx.shortest_path(T,a,b)]]
        P=rng.sample(ap,rng.randrange(1,min(11,len(ap))+1))
        if rng.random()<.2: P.append(rng.choice(P))
        if rng.random()<.1: P.append(frozenset())
        M=Model(T,P); n=len(P)
        maxs=list(maximal_packings(P)); good=[S for S in maxs if good_graph(P,S)]
        ab=affine_basis(M)
        assert (ab is None)==(not good)
        if ab is not None:
            x0,rows=ab
            D=[[int(i in S)-x0[i] for i in range(n)] for S in good]
            B=Matrix(rows) if rows else Matrix.zeros(0,n)
            assert len(rows)==B.rank()==Matrix(D).rank()
            assert B.col_join(Matrix(D)).rank()==len(rows)
            nonempty+=1; totalrank+=len(rows)
        if len(good)!=len(maxs):continue
        basis,w,target=compressed_certificate(M)
        assert len(basis)<=n and all(wi>0 for wi in w)
        maximals={frozenset(S) for S in maxs}
        for mask in range(1<<n):
            S=frozenset(i for i in range(n) if mask>>i&1)
            assert (sum(w[i] for i in S)==target)==(S in maximals)
            subsets+=1
        yes+=1
    print(dict(seed=seed,instances=count,nonempty_good_hulls=nonempty,total_affine_rank=totalrank,compressed_certificates=yes,subset_checks=subsets))

if __name__=="__main__":
    run_tests(count=1500)
    run_extra_tests()
    run_affine_tests()

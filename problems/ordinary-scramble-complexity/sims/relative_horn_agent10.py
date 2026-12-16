#!/usr/bin/env python3
"""Finite diagnostics for the relative Horn-core proof (standard library only).

The theorem is analytic; these tests check the formulas, exact small quotient
catalogues and selected/sampled graph deletions. They do not exhaust all graph
orders or all size-(h-1) deletions.
"""
from itertools import combinations, product
from collections import defaultdict, deque
import random


def literals(x,n):
    return {2*i+((x>>i)&1) for i in range(n)}


def closure(n,clauses):
    R=[{i} for i in range(2*n)]
    for a,b in clauses:
        R[a^1].add(b);R[b^1].add(a)
    for k in range(2*n):
        for i in range(2*n):
            if k in R[i]: R[i] |= R[k]
    return R


def all_models(n,clauses):
    return [x for x in range(1<<n) if all(a in literals(x,n) or b in literals(x,n) for a,b in clauses)]


def ext(R,required):
    return all((b^1) not in R[a] for a in required for b in required)


def horn_solve(n,models,domains,units=frozenset()):
    # Direct finite version of symbolic iteration; each domain is a set of
    # models. The implementation uses intersections for the local queries.
    positive=0; rounds=0
    ambient={x for x in models if units <= literals(x,n)}
    while True:
        local=[{x for x in D if x&positive==positive} for D in [ambient]+[D&ambient for D in domains]]
        if any(not D for D in local): return None,rounds
        nxt=positive
        for D in local:
            y=(1<<n)-1
            for x in D: y &= x
            nxt |= y
        if nxt==positive: return positive,rounds
        positive=nxt;rounds+=1


def meet_closed(D):
    return all((a&b) in D for a in D for b in D)


def majority_closed(D):
    return all(((a&b)|(b&c)|(c&a)) in D for a,b,c in product(D,repeat=3))


def abstract_checks():
    rng=random.Random(10122026)
    image_tests=ext_tests=overwrites=branch_tests=0
    for n in range(1,7):
        for _ in range(120):
            # Reference all-zero: every clause has a negative literal.
            clauses=[]
            for _ in range(rng.randrange(0,3*n+1)):
                a=2*rng.randrange(n);b=rng.randrange(2*n)
                clauses.append((a,b))
            models=all_models(n,clauses);ls={x:literals(x,n) for x in models};R=closure(n,clauses)
            assert 0 in models and meet_closed(set(models))
            terms=[]
            for _ in range(15):
                x=rng.choice(models);s=frozenset(l for l in ls[x] if rng.randrange(3)==0);terms.append(s)
                req=frozenset(rng.sample(range(2*n),rng.randrange(2*n+1)))
                assert ext(R,req)==any(req<=v for v in ls.values());ext_tests+=1
            for s,t in combinations(terms,2):
                U=set().union(*(R[a] for a in s));V=set().union(*(R[a] for a in t))
                M={a for a in U|V if not a%2}|{a for a in U&V if a%2}
                actual={x&y for x in models if s<=ls[x] for y in models if t<=ls[y]}
                predicted={x for x in models if M<=ls[x]}
                assert actual==predicted
                image_tests+=1
                for y in predicted:
                    def overwrite(W):
                        vals=(ls[y]-{a^1 for a in W})|W
                        out=sum(1<<(a//2) for a in vals if a%2)
                        assert out in ls and vals==ls[out]
                        return out
                    assert overwrite(U)&overwrite(V)==y;overwrites+=2
            # Random original terms per domain. Compute a minimum Horn core by
            # the persistent two-term search and compare the entire branch solver.
            terms=list(dict.fromkeys(terms))
            ds=[rng.sample(terms,rng.randrange(min(6,len(terms))+1)) for _ in range(3)]
            T=set().union(*(set(d) for d in ds))
            def rel(d): return {x for x in models if any(s<=ls[x] for s in d)}
            def obstruction(B):
                for D in ds:
                    rem=[s for s in D if s not in B];rr=rel(rem)
                    for s,t in combinations(rem,2):
                        if any((x&y) not in rr for x in models if s<=ls[x] for y in models if t<=ls[y]):
                            return s,t
                return None
            def search(B,budget):
                bad=obstruction(B)
                if bad is None: return B
                if not budget: return None
                for s in bad:
                    z=search(B|{s},budget-1)
                    if z is not None:return z
                return None
            for k in range(len(T)+1):
                B=search(frozenset(),k)
                if B is not None:break
            assert B is not None and all(meet_closed(rel([s for s in D if s not in B])) for D in ds)
            exact=set(models)
            for D in ds:exact &= rel(D)
            accepted=False
            for k in range(len(B)+1):
                for J0 in combinations(B,k):
                    J=set(J0);units=set().union(*J)
                    residual=[rel([s for s in D if s not in B]) for D in ds if not J.intersection(D)]
                    x,_=horn_solve(n,models,residual,units)
                    target={x for x in models if units<=ls[x]}
                    for D in residual:target &= D
                    assert (x is not None)==bool(target)
                    if x is not None:
                        assert x in exact and all(x&y==x for y in target)
                        accepted=True
                    branch_tests+=1
            assert accepted==bool(exact)
    # All pairs of meet-closed relations on three bits, with and without units.
    n=3;models=set(range(8));rels=[]
    for mask in range(256):
        D={x for x in models if (mask>>x)&1}
        if meet_closed(D):rels.append(D)
    pair_tests=0
    for D,E in product(rels,repeat=2):
        for units in [set(),{1},{0,3}]:
            target={x for x in D&E if units<=literals(x,n)}
            x,_=horn_solve(n,models,[D,E],units)
            assert (x is not None)==bool(target)
            if x is not None:assert x in target and all(x&y==x for y in target)
            pair_tests+=1
    assert meet_closed(set(range(7))) and not majority_closed(set(range(7)))
    print('abstract:',image_tests,'meet images;',overwrites,'overwrites;',ext_tests,'extension tests;',branch_tests,'core branches;',pair_tests,'exhaustive Horn-pair/unit tests')


class Graph:
    def __init__(self):self.adj=[];self.edges=[];self.bags=[];self.bag_of=[]
    def bag(self,size,capacity):
        ids=list(range(len(self.adj),len(self.adj)+size));i=len(self.bags);self.bags.append(ids)
        self.adj.extend([] for _ in ids);self.bag_of.extend([i]*size)
        for v in ids[1:]:self.edge(ids[0],v,capacity)
        return ids
    def edge(self,u,v,w):
        assert u!=v
        self.adj[u].append((v,w));self.adj[v].append((u,w));self.edges.append((u,v,w))
    def components(self,H):
        left=set(range(len(self.adj)))-set(H);out=[]
        while left:
            v=left.pop();q=[v];mask=1<<v
            for a in q:
                for b,_ in self.adj[a]:
                    if b in left:left.remove(b);q.append(b);mask|=1<<b
            out.append(mask)
        return out


def build(d,m,L=0):
    r=3*d;G=Graph();info=[];qedges=[];labels=[]
    def add_link(A,B,links,label):
        for u,v,w in links:G.edge(u,v,w)
        a,b=G.bag_of[A[0]],G.bag_of[B[0]]
        qedges.append((a,b,sum(w for _,_,w in links)));labels.append(label)
    for i in range(m):
        B=[G.bag(2*d,r) for j in range(3)]
        if i:
            prev=info[-1]['B'][1]
            add_link(prev,B[0],[(prev[0],B[0][0],2*d)],('bridge',i-1))
        for j in range(3):
            add_link(B[j],B[(j+1)%3],[(B[j][d+t],B[(j+1)%3][t],1) for t in range(d)],('triangle_edge',i,j))
        z,*ps=G.bag(4,r);Z=[z]+ps;pairs=[(0,1),(0,2),(1,2)]
        # t=1..d-1 on each seam avoids all three centers.
        anchors=B[0][d+1:]+B[0][1:d];assert len(anchors)>=3
        add_link(B[0],Z,[(u,v,d-1) for u,v in zip(anchors,ps)],('module',i))
        first=[];tips=[]
        for j in range(3):
            A=G.bag(2*d,r);T=G.bag(2*d,r);first.append(A);tips.append(T)
            ports=[ps[a] for a,p in enumerate(pairs) if j in p]
            add_link(Z,A,[(u,v,d) for u,v in zip(ports,A[1:3])],('branch',i,j))
            add_link(A,T,[(A[0],T[0],2*d)],('tip',i,j))
        info.append(dict(B=B,z=z,ps=ps,first=first,tips=tips))
    base_n=len(G.adj);base_q=len(G.bags);attach=info[0]['B'][0][0]
    leaves=[]
    for _ in range(L):
        v=G.bag(1,r)[0];G.edge(attach,v,1);leaves.append(v)
    # Construct the exact catalogue by removing one crossing event in the quotient.
    def reach(start,removed):
        seen={start};todo=[start]
        for x in todo:
            for ei,(a,b,_) in enumerate(qedges):
                if ei in removed:continue
                if x==a and b not in seen:seen.add(b);todo.append(b)
                if x==b and a not in seen:seen.add(a);todo.append(a)
        return seen
    base=[]
    for ei,(a,b,w) in enumerate(qedges):
        typ=labels[ei]
        if typ[0]=='triangle_edge':continue
        base.append((typ,reach(b,{ei}),w))
    for i,I in enumerate(info):
        for j,B in enumerate(I['B']):
            q=G.bag_of[B[0]];removed={ei for ei,(a,b,w) in enumerate(qedges) if (a==q or b==q) and labels[ei][0]=='triangle_edge'}
            base.append((('core',i,j),reach(q,removed),2*d))
    assert len(base)==11*m-1
    base.append((('empty',),set(),0))
    # fixed polarity is right/singleton/peripheral/empty; each variant follows it.
    allmask=(1<<len(G.adj))-1;cuts=[];base_masks=[]
    for label,qs,cost in base:
        mask=sum(1<<v for q in qs for v in G.bags[q]);base_masks.append(mask)
        default=mask| (sum(1<<v for v in leaves) if mask>>attach&1 else 0)
        for k in range(min(L,r-1-cost)+1):
            for flipped in combinations(leaves,k):
                S=default^sum(1<<v for v in flipped)
                cuts.append((label,S,allmask^S))
    assert len({min(S,T) for _,S,T in cuts})==len(cuts)
    def sign(label,i,J):
        typ=label[0]
        if typ=='bridge':return i>label[1]
        if typ=='core':
            a,j=label[1:];return (j==0 and i<a) or (j==1 and i>a)
        if typ=='branch':return i==label[1] and bool(J>>label[2]&1)
        return False
    models={}
    for i in range(m):
        for J in range(8):
            bits=sum(1<<j for j,(label,_,_) in enumerate(cuts) if sign(label,i,J))
            assert bits not in models
            models[bits]=(i,J)
    return G,info,qedges,base_q,base,cuts,models,leaves


def quotient_exhaust(qedges,q,base,r):
    # Enumerate unordered quotient cuts exactly via Gray code, holding bag 0 out.
    adj=[[] for _ in range(q)]
    for a,b,w in qedges:adj[a].append((b,w));adj[b].append((a,w))
    expected={min(sum(1<<x for x in S),((1<<q)-1)^sum(1<<x for x in S)) for _,S,_ in base}
    found={0};old=0;cost=0;allq=(1<<q)-1
    for i in range(1,1<<(q-1)):
        mask=(i^(i>>1))<<1;v=(mask^old).bit_length()-1
        cost+=sum(w if ((mask>>v)&1)!=((mask>>u)&1) else -w for u,w in adj[v])
        if cost<r:found.add(min(mask,allq^mask))
        old=mask
    assert found==expected
    return 1<<(q-1)


def graph_checks():
    rng=random.Random(12102026);qtests=deletions=meets=bad_types=0
    for d,m,L in [(3,1,0),(3,2,0),(3,3,0),(3,8,0),(4,2,0),(3,1,8),(3,2,7)]:
        r=3*d;G,info,qe,q,base,cuts,models,leaves=build(d,m,L);n=len(G.adj)
        if m<=2 and not L:qtests+=quotient_exhaust(qe,q,base,r)
        # Verify all generated literal cut costs and initial forced signs.
        for _,S,T in cuts:
            assert sum(w for a,b,w in G.edges if bool(S>>a&1)!=bool(S>>b&1))<r
            assert S.bit_count()>=r or T.bit_count()>=r
        positive={x:[S if x>>j&1 else T for j,(_,S,T) in enumerate(cuts)] for x in models}
        for x,P in positive.items():assert all(S.bit_count()>=r for S in P)
        rev={v:k for k,v in models.items()};Q=rev[(0,1)]
        assert all((Q^((a^Q)&(b^Q))) in models for a,b in product(models,repeat=2))
        forced=[T if S.bit_count()<r else S for _,S,T in cuts if min(S.bit_count(),T.bit_count())<r]
        unforced=[(S,T) for _,S,T in cuts if min(S.bit_count(),T.bit_count())>=r]
        def sig(C):return frozenset((j,1 if C&S==C else 0) for j,(S,T) in enumerate(unforced) if C&S==C or C&T==C)
        def domain(H):
            Cs=G.components(H)
            live=[C for C in Cs if all(C&S for S in forced)]
            witness={x:[C for C in live if all(C&S for S in P)] for x,P in positive.items()}
            D={x for x,W in witness.items() if W}
            for i in range(m):assert rev[i,0] in D
            for a,b in product(D,repeat=2):assert Q^((a^Q)&(b^Q)) in D
            return D,witness,live,len(D)**2
        local_types=set();Hs=[set(),*({v} for v in range(n))]
        for i,I in enumerate(info):
            H={B[0] for B in I['B']}|{I['z']}|{B[0] for B in I['first']};assert len(H)==7<r
            D,W,live,p=domain(H);deletions+=1;meets+=p
            types=[]
            for J in range(8):assert (rev[i,J] in D)==(J.bit_count()<=2)
            for J in (3,5,6):
                C,=W[rev[i,J]];t=sig(C)
                assert all(not sig(A)<=t for A in live if A!=C)
                assert t not in local_types;types.append(t);local_types.add(t)
            assert ((rev[i,3]&rev[i,5])|(rev[i,3]&rev[i,6])|(rev[i,5]&rev[i,6]))==rev[i,7]
        bad_types+=len(local_types);assert len(local_types)==3*m
        H={info[0]['ps'][0],info[0]['ps'][1]};D,W,live,p=domain(H);deletions+=1;meets+=p
        assert Q not in D
        diff=Q^rev[0,0];assert diff and all((x^Q)&diff==diff for x in D)
        # The default first-sink orientation is a witness; this deletion forces
        # exactly the flipped base coordinate (all its literal leaf variants).
        for _ in range(80):Hs.append(set(rng.sample(range(n),rng.randrange(r))))
        for H in Hs:
            D,W,live,p=domain(H);deletions+=1;meets+=p
        print('graph',d,m,L,'vertices',n,'cheap splits',len(cuts)-1,'bad types',len(local_types),'flipped variants',diff.bit_count())
    print('graphs:',qtests,'exact quotient cuts;',deletions,'deletion instances;',meets,'domain meet checks;',bad_types,'distinct persistent bad types (within families)')


if __name__=='__main__':
    abstract_checks();graph_checks();print('PASS')

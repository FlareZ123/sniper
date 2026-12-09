#!/usr/bin/env python3
"""Noncanonical joint tight-clique exchanges with the fixed missing matching.

A19's single-shore exchange is generalized to simultaneous disjoint marked
cliques on the two shores, with exact omitted endpoint-mask matching counts.
All rows are necessary for arbitrary decompositions, not only minimum-code
or maximum-cross choices. The residual ledger is a mathematical dependency.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations, product

# Globally excluded types, not canonical-only exclusions. Ledger: 31/45.
RESIDUAL={5:(63,127,187,191,221,223,254,255,495,511),4:(13,15,31,63)}
EMAX={5:{63:32,127:33,187:32,191:34,221:32,223:33,254:33,255:34,495:34,511:35},
      4:{13:41,15:43,31:44,63:46}}
EMIN={5:{e:14 if e==221 else 9 for e in RESIDUAL[5]},
      4:{e:14 if e in (13,15) else 9 for e in RESIDUAL[4]}}

@lru_cache(None)
def canonical_table(t):
    E=tuple(combinations(range(t),2));ix={p:i for i,p in enumerate(E)}
    maps=tuple(tuple(ix[tuple(sorted((p[i],p[j])))] for i,j in E)
               for p in permutations(range(t)))
    return tuple(min(sum(1<<j for i,j in enumerate(m) if e>>i&1) for m in maps)
                 for e in range(1<<len(E)))

@lru_cache(None)
def mark_maps(t,e):
    E=tuple(combinations(range(t),2));edges={p for i,p in enumerate(E) if e>>i&1}
    return tuple(tuple(sum(1<<p[i] for i in range(t) if A>>i&1) for A in range(1<<t))
                 for p in permutations(range(t))
                 if {tuple(sorted((p[i],p[j]))) for i,j in edges}==edges)

def submasks(A):return tuple(x for x in range(A+1) if x&A==x)

def members(A):return tuple(i for i in range(A.bit_length()) if A>>i&1)

@lru_cache(None)
def base_code(t,e,C,a,b,U,V):
    """New mark graph, first a K vertices, then b Q vertices, then old C.

    U,V are tuples of adjacency masks into C. Cross K-Q edges not yet set.
    """
    E=tuple(combinations(range(t),2));ix={p:i for i,p in enumerate(E)}
    old=members(C);assert len(U)==a and len(V)==b and a+b+len(old)==t
    code=sum(1<<ix[i,j] for i,j in combinations(range(a),2))
    code+=sum(1<<ix[i,j] for i,j in combinations(range(a,a+b),2))
    code+=sum(1<<ix[a+b+i,a+b+j] for i,j in combinations(range(len(old)),2)
              if e>>ix[old[i],old[j]]&1)
    code+=sum(1<<ix[i,a+b+j] for i,M in enumerate(U+V) for j,v in enumerate(old) if M>>v&1)
    return code

@lru_cache(None)
def single_patterns(t,e,A,allowed):
    C=((1<<t)-1)^A;a=A.bit_count();can=canonical_table(t)
    return tuple(U for U in combinations_with_replacement(submasks(C),a)
                 if can[base_code(t,e,C,a,0,U,())] in allowed)

@lru_cache(None)
def partial_matchings(a,b):
    """All partial bipartite matchings, represented by edge-index tuples."""
    out=[]
    for k in range(min(a,b)+1):
        for I in combinations(range(a),k):
            for J in permutations(range(b),k):
                out.append(tuple(i*b+j for i,j in zip(I,J)))
    return tuple(out)

@lru_cache(None)
def compatible_matching_data(t,e,C,U,V,allowed):
    """Histograms of missing matching edges for which some remainder survives.

    The unknown cross graph on U,V is exhausted. A retained matching must
    be contained in its nonedges. Projection loses labels only within equal
    C-neighborhood categories. No requirement of completing the full fixed
    matching is imposed here (a safe relaxation).
    """
    a,b=len(U),len(V);ix={p:i for i,p in enumerate(combinations(range(t),2))}
    base=base_code(t,e,C,a,b,U,V);can=canonical_table(t)
    edgepos=tuple(ix[i,a+j] for i in range(a) for j in range(b))
    out=defaultdict(set)
    for P in range(1<<(a*b)):
        code=base+sum(1<<ep for k,ep in enumerate(edgepos) if P>>k&1)
        if can[code] not in allowed:continue
        for M in partial_matchings(a,b):
            if any(P>>k&1 for k in M):continue
            hist=Counter((U[k//b],V[k%b]) for k in M)
            out[tuple(sorted(hist.items()))].add(can[code])
    return tuple((M,tuple(sorted(codes))) for M,codes in sorted(out.items()))

def compatible_matching_histograms(t,e,C,U,V,allowed):
    return tuple(M for M,codes in compatible_matching_data(t,e,C,U,V,allowed))

@lru_cache(None)
def joint_patterns(t,e,A,B,allowed):
    assert A and B and not A&B
    C=((1<<t)-1)^(A|B)
    UP=sorted({tuple(sorted(x&C for x in p)) for p in single_patterns(t,e,A,allowed)})
    VP=sorted({tuple(sorted(x&C for x in p)) for p in single_patterns(t,e,B,allowed)})
    return tuple((U,V,M) for U in UP for V in VP
                 for M in compatible_matching_histograms(t,e,C,U,V,allowed))

def add_exchange_rows(S,lin,r,q,e,orb,omega,shape_lam=None,*,test_config=None):
    """Extend the existing exact fixed-matching orbit system, no canonical rule."""
    from check_golden_switch_cover_agent51 import states
    t=22-r-q if test_config is None else test_config[0];N=1<<t
    allowed=RESIDUAL[t] if test_config is None else test_config[1]
    emax=EMAX[t] if test_config is None else test_config[2]
    emin=EMIN[t] if test_config is None else test_config[3]
    assert e in allowed and canonical_table(t)[e]==e
    maps=mark_maps(t,e);assert all(orb[A]==min(m[A] for m in maps) for A in range(N))
    before=len(S.rows);nv=len(S.indices)
    groups=defaultdict(list);pairgroups=defaultdict(list)
    P={};W={}
    for A in range(N):
        groups[orb[A]].append(A)
        for B in range(N):pairgroups[min((m[A],m[B]) for m in maps)].append((A,B))
    for (a,b),ls in sorted(pairgroups.items()):
        old={S.index['fixed-matching-type',a,b]:1}
        if len(ls)==1:P[ls[0]]=old;continue
        for A,B in ls:
            x=S.var(('joint-exchange-pair',A,B));S.add(x,q);P[A,B]=x
        S.eq(lin((1,old),*[(-1,P[x]) for x in ls]))
    for a,ls in sorted(groups.items()):
        old={S.index['fixed-unmatched-type',a]:1}
        if len(ls)==1:W[ls[0]]=old;continue
        for A in ls:
            x=S.var(('joint-exchange-unmatched',A));S.add(x,r-q);W[A]=x
        S.eq(lin((1,old),*[(-1,W[x]) for x in ls]))
    counts={}
    for tag,n in [('K',r),('Q',q)]:
        for A in range(N):
            x=S.var(('joint-exchange-mask',tag,A));S.add(x,n);counts[tag,A]=x
            z=[P[A,B] if tag=='K' else P[B,A] for B in range(N)]
            if tag=='K':z.append(W[A])
            S.eq(lin((1,x),*[(-1,y) for y in z]))
    # Literal shore-specific marked-neighbor counts and present-edge degrees.
    # The latter are exact marginals; their intersection is the inherited
    # marked cross-edge moment. No product of population variables is used.
    deg={};ed={};common={};edgecommon={}
    for tag,n in [('K',r),('Q',q)]:
        for A in range(N):
            x=S.var(('joint-exchange-edge-mask',tag,A));S.add(x,r*q);ed[tag,A]=x
            if tag=='K':
                matched=lin(*[(1,P[A,B]) for B in range(N)])
                S.add(lin((1,x),(1,matched),(-q,counts[tag,A])))
            else:S.add(lin((1,x),(-(r-1),counts[tag,A])))
        for A in range(N):
            common[tag,A]=lin(*[(1,counts[tag,B]) for B in range(N) if B&A==A])
            edgecommon[tag,A]=lin(*[(1,ed[tag,B]) for B in range(N) if B&A==A])
            S.add(common[tag,A],n-omega[A])
    E=lin(*[(k,{S.index['U',1,k]:1}) for k in range(1,r)])
    for tag in ('K','Q'):S.eq(lin((1,edgecommon[tag,0]),(-1,E)))
    for A,ls in sorted(groups.items()):
        if not A:continue
        w=omega[A];F=lin(*[(k,{S.index['M'+str(A),1,k]:1}) for k in range(1,r-w)])
        X=lin(*[(1,edgecommon['K',B]) for B in ls]);Y=lin(*[(1,edgecommon['Q',B]) for B in ls])
        S.add(lin((1,F),(-1,X)));S.add(lin((1,F),(-1,Y)))
        S.add(lin((1,X),(1,Y),(-1,F),(-len(ls),E)))
    cliques=tuple(A for A in range(1,N) if omega[A]==A.bit_count())
    tight={};single={};onevars=jointvars=jointcount=0
    for A in cliques:
        a=A.bit_count();C=(N-1)^A;pats=single_patterns(t,e,A,allowed)
        for tag,n in [('K',r),('Q',q)]:
            z=S.var(('joint-exchange-tight',tag,A));S.add(z,1);tight[tag,A]=z
            d=common[tag,A]
            S.add(lin((1,d),(-1,z)),n-a-1)
            S.add(lin((-1,d),(n-a,z)))
            sel=[]
            for i,pat in enumerate(pats):
                x=S.var(('joint-exchange-single',tag,A,i));S.add(x,1);sel.append((pat,x));onevars+=1
            single[tag,A]=sel
            S.eq(lin((-1,z),*[(1,x) for pat,x in sel]))
            other='Q' if tag=='K' else 'K'
            newE=lin((1,edgecommon[tag,A]),*[(1,common[other,1<<m]) for m in members(A)])
            codes=[canonical_table(t)[base_code(t,e,C,a,0,pat,())] for pat,x in sel]
            S.add(lin((1,newE),*[( -emax[c],x) for c,(pat,x) in zip(codes,sel)],(r*q,z)),r*q)
            S.add(lin((-1,newE),*[(emin[c],x) for c,(pat,x) in zip(codes,sel)]))
            for M in submasks(C):
                d=lin(*[(1,counts[tag,X]) for X in range(N) if X&A!=A and X&C==M])
                S.add(lin((-1,d),*[(pat.count(M),x) for pat,x in sel if M in pat]))
    # The exact tight counts in each mark orbit agree with inherited state rows.
    for A,ls in sorted(groups.items()):
        a=A.bit_count()
        if not A or omega[A]!=a:continue
        data=[(u,v,{S.index['fixed-overlap',A,u,v,p]:1})
              for u in range(r-a+1) for v in range(q-a+1) for p in states(r,q,u,v)]
        for tag,n,ix in [('K',r,0),('Q',q,1)]:
            S.eq(lin(*[(1,tight[tag,B]) for B in ls],
                     *[(-1,x) for u,v,x in data if (u,v)[ix]==n-a]))
    for A in cliques:
        for B in cliques:
            if A&B:continue
            a,b=A.bit_count(),B.bit_count();C=(N-1)^(A|B)
            za,zb=tight['K',A],tight['Q',B]
            pats=joint_patterns(t,e,A,B,allowed)
            if not pats:
                S.add(lin((1,za),(1,zb)),1);continue
            z=S.var(('joint-exchange-both',A,B));S.add(z,1)
            S.add(lin((1,z),(-1,za)));S.add(lin((1,z),(-1,zb)))
            S.add(lin((1,za),(1,zb),(-1,z)),1)
            # A projected pair of one-shore patterns chooses a transport atom.
            # Missing matching histograms are downward closed and have total
            # size <= min(a,b)<=2. Singleton, pair and total support cuts
            # are necessary (not sufficient in general when two edges can
            # share a category). No completeness of this relaxation is used.
            transport=defaultdict(list)
            for U,V,M in pats:transport[U,V].append(dict(M))
            sel=[];jointcount+=1
            for i,((U,V),hist) in enumerate(sorted(transport.items())):
                x=S.var(('joint-exchange-pattern',A,B,i));S.add(x,1)
                data=compatible_matching_data(t,e,C,U,V,allowed)
                codes={c for M,cs in data for c in cs}
                sel.append((U,V,hist,max(emax[c] for c in codes),min(emin[c] for c in codes),x));jointvars+=1
            S.eq(lin((-1,z),*[(1,row[-1]) for row in sel]))
            for tag,A0,ix in [('K',A,0),('Q',B,1)]:
                groups0=defaultdict(list)
                for pat,x in single[tag,A0]:groups0[tuple(sorted(m&C for m in pat))].append(x)
                for pat,xs in sorted(groups0.items()):
                    S.add(lin(*[(1,row[-1]) for row in sel if row[ix]==pat],*[(-1,x) for x in xs]))
            cats=tuple(product(submasks(C),repeat=2))
            d={}
            for U,V in cats:
                d[U,V]=lin(*[(1,P[X,Y]) for X in range(N) if X&A!=A and X&C==U
                            for Y in range(N) if Y&B!=B and Y&C==V])
            cuts={(uv,) for uv in cats};cuts.add(cats)
            if min(a,b)==2:cuts.update(combinations(cats,2))
            assert min(a,b)<=2
            for J in sorted(cuts):
                lhs=lin(*[(1,d[uv]) for uv in J])
                ex=lin(*[(max(sum(M.get(uv,0) for uv in J) for M in hist),x)
                         for U,V,hist,hi,lo,x in sel])
                # Off the tight pair, the actual omitted shore sizes bound
                # every matching count; on it they are exactly a and b.
                S.add(lin((1,lhs),(-1,ex),(1,common['K',A]),(a,z)),r)
                S.add(lin((1,lhs),(-1,ex),(1,common['Q',B]),(b,z)),q)
            # New cross edges involving swapped marks are exact. The kept
            # K_A-Q_B intersection is bounded by the two edge marginals.
            es={p for i,p in enumerate(combinations(range(t),2)) if e>>i&1}
            ab=sum(tuple(sorted((i,j))) in es for i in members(A) for j in members(B))
            cross=lin((1,{-1:ab}),*[(1,common['K',A|(1<<m)]) for m in members(B)],
                      *[(1,common['Q',B|(1<<m)]) for m in members(A)])
            hi=lin(*[(h,x) for U,V,M,h,l,x in sel]);lo=lin(*[(l,x) for U,V,M,h,l,x in sel])
            S.add(lin((1,cross),(1,edgecommon['K',A]),(1,edgecommon['Q',B]),(-1,E),(-1,hi),(r*q,z)),r*q)
            S.add(lin((1,cross),(-1,hi),(r*q,z)),r*q)
            for tag,X in [('K',A),('Q',B)]:
                S.add(lin((-1,cross),(-1,edgecommon[tag,X]),(1,lo)))
    print('JOINT EXCHANGE',r,q,e,'single patterns',onevars,'joint pairs',jointcount,
          'joint patterns',jointvars,'new vars',len(S.indices)-nv,'new rows',len(S.rows)-before,flush=True)

if __name__=='__main__':
    for t,allowed in sorted(RESIDUAL.items()):
        for e in allowed:
            edges={p for i,p in enumerate(combinations(range(t),2)) if e>>i&1}
            cs=[A for A in range(1,1<<t) if all(p in edges for p in combinations(members(A),2))]
            total=zero=forbid=matchcuts=0;single=0;strict=None
            for A in cs:
                single+=len(single_patterns(t,e,A,allowed))
                for B in cs:
                    if A&B:continue
                    C=((1<<t)-1)^(A|B)
                    u={tuple(sorted(x&C for x in p)) for p in single_patterns(t,e,A,allowed)}
                    v={tuple(sorted(x&C for x in p)) for p in single_patterns(t,e,B,allowed)}
                    p=joint_patterns(t,e,A,B,allowed);total+=len(p);zero+=not p
                    bad=len(u)*len(v)-len({(U,V) for U,V,M in p});forbid+=bad
                    for U,V in product(sorted(u),sorted(v)):
                        got={M for U0,V0,M in p if U0==U and V0==V}
                        possible={tuple(sorted(Counter((U[k//len(V)],V[k%len(V)]) for k in m).items())) for m in partial_matchings(len(U),len(V))}
                        matchcuts+=len(possible-got)
                        if strict is None and got and possible-got:strict=(A,B,U,V,min(possible-got),len(got),len(possible))
            print('LEDGER',t,e,'single',single,'joint',total,'no joint',zero,'forbidden projections',forbid,'forbidden match hist',matchcuts,'strict example',strict,flush=True)

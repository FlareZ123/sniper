"""Finite diagnostics for the low-cut interface theorem (standard Python 3).
No claim of exhaustive obstruction enumeration."""
from collections import defaultdict
from itertools import combinations
from random import Random

def cut(edges,S):
    return sum(((S>>u)^(S>>v))&1 for u,v,r in edges)

def components(n,edges,S):
    todo=S; ans=[]
    while todo:
        C=todo&-todo
        while True:
            nxt=C
            for u,v,r in edges:
                if ((C>>u)&1) and ((S>>v)&1): nxt|=1<<v
                if ((C>>v)&1) and ((S>>u)&1): nxt|=1<<u
            if nxt==C: break
            C=nxt
        ans.append(C); todo^=C
    return ans

def connected(n,edges,S):
    return S!=0 and len(components(n,edges,S))==1

def submasks(S):
    x=S
    while True:
        yield x
        if not x: break
        x=(x-1)&S

def graph_data(n,edges,L):
    allv=(1<<n)-1; R=allv^L
    el=[e for e in edges if (L>>e[0])&1 and (L>>e[1])&1]
    er=[e for e in edges if (R>>e[0])&1 and (R>>e[1])&1]
    cross=[e if (L>>e[0])&1 else (e[1],e[0],e[2]) for e in edges
           if ((L>>e[0])^(L>>e[1]))&1]
    lp=[u for u,v,r in cross]; rp=[v for u,v,r in cross]
    def side(S,E,ports):
        low=[a for a in submasks(S) if cut(E,a)<=2]
        names=sorted({w for u,v,r in E if r and any(((a>>u)^(a>>v))&1 for a in low) for w in (u,v)})
        def typ(P):
            comps=components(n,E,P)
            pm=tuple((P>>w)&1 for w in ports)
            part=tuple(sorted(tuple(i for i,w in enumerate(ports) if (C>>w)&1)
                              for C in comps))
            return (bool(P),len(comps),pm,part,
                    tuple((bool(P&a),bool(P&(S^a))) for a in low),
                    tuple((P>>w)&1 for w in names))
        return low,names,typ
    return R,el,er,cross,side(L,el,lp),side(R,er,rp)

def red_between(edges,A,B):
    return sum(r and (((A>>u)&1 and (B>>v)&1) or ((A>>v)&1 and (B>>u)&1))
               for u,v,r in edges)

def sep(A,B,S,T):
    return not (A&~S) and not (B&~T)

def main():
    rng=Random(381204); stats=defaultdict(int)
    # Test the structural same-mask lemma on arbitrary subsets with b<=6.
    for _ in range(1200):
        n=rng.randrange(4,10)
        edges=[(u,v,False) for u,v in combinations(range(n),2)
               for j in range(rng.randrange(3))]
        V=(1<<n)-1
        if min(cut(edges,a) for a in range(1,V) if a&1)>=3:
            S=rng.randrange(1,V); E=[e for e in edges if all((S>>w)&1 for w in e[:2])]
            ports=[u if (S>>u)&1 else v for u,v,r in edges if ((S>>u)^(S>>v))&1]
            if len(ports)>6: continue
            masks=defaultdict(list)
            for a in submasks(S):
                if a in (0,S) or not a&(S&-S): continue
                c=cut(E,a)
                if c<=2:
                    mask=tuple((a>>w)&1 for w in ports)
                    assert any(mask) and not all(mask)
                    masks[c,mask].append(a)
            for (c,mask),xs in masks.items():
                for a,b in combinations(xs,2):
                    assert a&b in (a,b)
                    d=a^b
                    assert c==2 and cut(edges,d)==4
                    assert not any(((a>>u)^(a>>v))&1 and ((b>>u)^(b>>v))&1 for u,v,r in E)
                    stats["nested_pairs"]+=1
                if len(xs)>2:
                    xs.sort(key=int.bit_count)
                    beads=[a^b for a,b in zip(xs,xs[1:])]
                    beads.append(V^sum(beads))
                    assert all(connected(n,edges,z) for z in beads)
                    for i,A in enumerate(beads):
                        for j,B in enumerate(beads[:i]):
                            e=sum(((A>>u)&1 and (B>>v)&1) or ((A>>v)&1 and (B>>u)&1)
                                  for u,v,r in edges)
                            assert e==(2 if (i-j in (1,len(beads)-1)) else 0)
                    stats["rings"]+=1
            stats["3ec_regions"]+=1
    # Deliberately plant long two-cut mask chains.
    for k in range(3,25):
        n=k+1; V=(1<<n)-1
        edges=[(i,(i+1)%n,False) for i in range(n) for _ in range(2)]
        S=V^1
        E=[e for e in edges if 0 not in e[:2]]
        cuts=[(1<<(i+1))-2 for i in range(1,k)]
        assert all(cut(E,a)==2 for a in cuts)
        assert all(cut(edges,a^b)==4 for a,b in combinations(cuts,2))
        stats["planted_nested_pairs"]+=len(cuts)*(len(cuts)-1)//2
    # Exact colored product-factorization checks. Graphs need not be 3EC.
    for _ in range(350):
        n=rng.randrange(5,10); split=rng.randrange(2,n-1)
        V=(1<<n)-1; L=(1<<split)-1
        edges=[]
        for a,b in [(0,split),(split,n)]:
            for i in range(a,b-1): edges.append((i,i+1,rng.randrange(3)==0))
            for u,v in combinations(range(a,b),2):
                if rng.randrange(3)==0: edges.append((u,v,rng.randrange(2)==0))
        for _b in range(rng.choice((3,4))):
            edges.append((rng.randrange(split),rng.randrange(split,n),rng.randrange(2)==0))
        R,el,er,cross,sl,sr=graph_data(n,edges,L)
        ll,ln,lt=sl; rl,rn,rt=sr
        allcuts=[(a,cut(edges,a)) for a in range(1,V) if cut(edges,a)<5]
        eggs=[a for a in range(1,V+1) if connected(n,edges,a)]
        def bad(A,B):
            if A&B: return False
            r=red_between(edges,A,B)
            return any(c+r<5 and sep(A,B,a,V^a) for a,c in allcuts)
        rng.shuffle(eggs); family=[]
        for a in eggs:
            if all(not bad(a,b) for b in family) and rng.randrange(3): family.append(a)
        # Also arbitrary families; compare the global deficit test with the
        # two local tests that only see partner low cuts and partner type bits.
        for F in (family,rng.sample(eggs,min(20,len(eggs)))):
            groups=defaultdict(lambda:[set(),set()])
            for A in F:
                t=(lt(A&L),rt(A&R))
                groups[t][0].add(A&L); groups[t][1].add(A&R)
            prod={a|b for X,Y in groups.values() for a in X for b in Y}
            assert all(connected(n,edges,a) for a in prod)
            if F is family:
                assert all(not bad(a,b) for a,b in combinations(prod,2))
            stats["extra_product_eggs"]+=len(prod)-len(F)
            # Verify partner projections give exactly its red-between count
            # for opposite whole pieces under each recorded low cut.
            for S,E,low,names,typ,j in ((L,el,ll,ln,lt,0),(R,er,rl,rn,rt,1)):
                where={v:i for i,v in enumerate(names)}
                for A,B in combinations(prod,2):
                    P,Q=A&S,B&S
                    for a in low:
                        if not sep(P,Q,a,S^a): continue
                        x,y=typ(P)[-1],typ(Q)[-1]
                        rr=sum(r and (((a>>u)^(a>>v))&1) and
                               ((x[where[u]] and y[where[v]]) or
                                (x[where[v]] and y[where[u]]))
                               for u,v,r in E)
                        assert rr==red_between(E,P,Q)
                        stats["partner_red_counts"]+=1
            # Exhaustive deficit reconstruction on every actual cheap cut.
            for a,c in allcuts:
                al,ar=a&L,a&R
                assert al in ll or ar in rl
                for A,B in combinations(prod,2):
                    if not sep(A,B,a,V^a): continue
                    red=red_between(el,A&L,B&L)+red_between(er,A&R,B&R)+red_between(cross,A,B)
                    assert red==red_between(edges,A,B)
                    stats["local_cut_checks"]+=1
                    if cut(el,al)==1 and cut(er,ar)==3 or cut(el,al)==3 and cut(er,ar)==1:
                        stats["bridge_three_cases"]+=1
            stats["product_families"]+=1
    print(dict(stats))
if __name__=="__main__": main()

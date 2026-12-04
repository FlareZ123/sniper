#!/usr/bin/env python3
"""Exact compressed deletion-profile certificate for the Agent26 port obstruction.
No external dependencies. All deletions of relevant vertices are represented by
center masks and pair types with all d matched strands cut. See proof for equivalence.
"""
from itertools import combinations, product
from functools import lru_cache

@lru_cache(None)
def profiles(m):
    pairs=tuple(combinations(range(m),2)); out=[]
    for C in range(1<<m):
        for A in range(1<<len(pairs)):
            G=[0]*m
            for i,(u,v) in enumerate(pairs):
                if A>>i&1:G[u]|=1<<v;G[v]|=1<<u
            todo=((1<<m)-1)^C; B=0
            while todo:
                x=todo&-todo;todo^=x;K=x;F=x
                while F:
                    j=F&-F;F^=j;n=G[j.bit_length()-1]&todo;F|=n;K|=n;todo^=n
                S=K
                for u in range(m):
                    if K>>u&1:S|=G[u]&C
                if S.bit_count()>=2:B|=1<<S
            for i,(u,v) in enumerate(pairs):
                if A>>i&1 and C>>u&1 and C>>v&1:B|=1<<((1<<u)|(1<<v))
            out.append((C,A,B))
    return pairs,out

def cost_table(m,w):
    pairs,P=profiles(m);cost={}
    for C,A,B in P:
        v=C.bit_count()+sum(w[i] for i in range(len(pairs)) if not A>>i&1)
        cost[B]=min(cost.get(B,10**18),v)
    return cost

def min_hit(m,table,positive):
    allow=sum(1<<s for s in range(1<<m) if s.bit_count()>=2 and all(s&a for a in positive))
    return min(v for B,v in table.items() if not B&allow)

def check(m,d):
    h=2*d*(m-2)+1;V=(1<<m)-1;pairs,P=profiles(m)
    T=cost_table(m,[d]*len(pairs))
    small=[1<<i for i in range(m)]+[(1<<i)|(1<<j) for i,j in pairs]
    if m==4:
        cuts=[s for s in range(1,V,2)]
        orientations=[]
        for a in range(1<<len(cuts)):
            pos=[s if a>>i&1 else V^s for i,s in enumerate(cuts)]
            if all(s.bit_count()>1 for s in pos):orientations.append(pos)
    else:
        orientations=[[V^s for s in small]]+[[s if s==x else V^s for s in small] for x in small[m:]]
    possets=set(tuple(sorted((a,b))) for pos in orientations for a,b in product(pos+[V],repeat=2))
    low=min(min_hit(m,T,x) for x in possets)
    exact=[min_hit(m,T,pos) for pos in orientations]
    assert low>=h,(m,d,low,h)
    if m>4 or d>=3:assert max(exact)<h
    print(dict(m=m,d=d,h=h,profiles=len(P),distinct_profiles=len(T),models=len(orientations),pair_checks=len(possets),min_pair_hitting=low,orientation_hittings=sorted(set(exact))),flush=True)

def weighted_K4_census():
    pairs,P=profiles(4);V=15
    cuts=[s for s in range(1,V,2)]
    # Only three balanced variables remain after forced single-bag negatives.
    orient=[]
    for a in range(1<<len(cuts)):
        pos=[s if a>>i&1 else V^s for i,s in enumerate(cuts)]
        if all(s.bit_count()>1 for s in pos):orient.append(pos)
    # Each nontrivial profile is a disjunction of its surviving pair literals.
    # If a >=3-bag component survives, every orientation is automatically hit.
    # If both complementary pair supports survive, the clause is tautological.
    pat=[]
    for C,A,B in P:
        S=[s for s in range(16) if B>>s&1]
        if any(s.bit_count()>=3 for s in S) or any((V^s) in S for s in S):continue
        pat.append((C.bit_count(),tuple(i for i in range(6) if not A>>i&1),frozenset(S)))
    # Full binary unit closure for this three-variable exact CNF, using all 8 models.
    tested=0;false_positive=[]
    for w in product(range(1,5),repeat=6):
        cc=[sum(w[i] for i,(u,v) in enumerate(pairs) if bool(s>>u&1)!=bool(s>>v&1)) for s in cuts]
        deg=[sum(w[i] for i,p in enumerate(pairs) if j in p) for j in range(4)]
        low=max(max(cc)+1,max(deg)+2)
        if low>13:continue
        costs={}
        for c,off,S in pat:
            v=c+sum(w[i] for i in off);costs[S]=min(costs.get(S,10**18),v)
        for h in range(low,14):
            clauses=[S for S,v in costs.items() if v<h];tested+=1
            truth=[frozenset(s for s in pos if s.bit_count()==2) for pos in orient]
            exact=any(all(t&S for S in clauses) for t in truth)
            F=set();fixed=False
            while True:
                cs=[S-F for S in clauses if not any((V^x) in F for x in S)]
                if any(not S for S in cs):break
                models=[t for t in truth if not t&F and all(t&S for S in cs if len(S)<=2)]
                if not models:break
                all_pairs={s for t in truth for s in t}
                nf=all_pairs-set().union(*models)
                if nf==F:fixed=True;break
                F=nf
            if fixed and not exact:false_positive.append((h,w))
    assert false_positive==[(13,(3,3,3,3,3,3))],false_positive
    print(dict(weighted_K4_threshold_cases=tested,nontrivial_profiles=len(pat),full_binary_false_positives=false_positive),flush=True)

if __name__=='__main__':
    for d in range(1,7):check(4,d)
    for d in (2,3,4):check(5,d)
    weighted_K4_census()

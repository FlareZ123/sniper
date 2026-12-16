#!/usr/bin/env python3
"""Finite diagnostics of component-uniform fresh-palette dominating-layer extension."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod, perm
from leaf_extension_agent81 import graph, emb, copies, complete_blowup


def role_data(S,F):
    n=len(S[0]); fc,fe,ori=F
    assert set(S[0]).isdisjoint(fc[n:])
    out=[]
    for z in range(n,len(fc)):
        req={}
        for (u,v),label in fe.items():
            if z not in (u,v): continue
            p=v if u==z else u
            if p>=n: continue
            sig=(label, (p==u) if ori else False)
            col=fc[p]
            assert col not in req or req[col]==sig,'incompatible requirements'
            req[col]=sig
        assert req,'unattached outside'
        out.append((fc[z],tuple(sorted(req.items()))))
    inside={(u-n,v-n):l for (u,v),l in fe.items() if u>=n and v>=n}
    return out,inside,ori


def coefficients(roles,inside,ori,d):
    elig=[[j for j,(c,r) in enumerate(roles) if c==a and set(q)<=set(r)]
          for a,q in roles]
    C=0; Q=Counter()
    for f in product(*elig):
        if any(inside.get((f[u],f[v]) if ori else tuple(sorted((f[u],f[v]))))!=l
               for (u,v),l in inside.items()):continue
        counts=Counter(f); weight=prod(perm(d,r) if r<=d else 0 for r in counts.values())
        C+=weight
        for j,r in counts.items(): Q[j]+=r*weight
    assert C
    return C,[Fraction(Q[j],C*d) for j in range(len(roles))]


def build(S,F,components,d):
    roles,inside,ori=role_data(S,F); C,p=coefficients(roles,inside,ori,d)
    cs=[]; es=[]; comp_id=[]; Ts=[]; D=Counter()
    for i,G in enumerate(components):
        X=copies(S,G); Ts.append(len(X)); offset=len(cs);cs.extend(G[0]);comp_id.extend([i]*len(G[0]))
        es.extend((a+offset,b+offset,l) for (a,b),l in G[1].items())
        for x,_ in X:
            for v in x: D[offset+v]+=1
    nold=len(cs); m=len(components); all_i=set(range(m)); new=[]
    assert d==2 and m>=3
    for j,(col,req) in enumerate(roles):
        # Two distinct bipartitions; no separation requirement for this exact-count test.
        for A in ({j%m},{(j+1)%m}):
            for B in (A,all_i-A):
                z=len(cs); cs.append(col);new.append((z,j,B))
                for v in range(nold):
                    if comp_id[v] not in B: continue
                    for c,(label,parent_out) in req:
                        if cs[v]==c: es.append((v,z,label) if parent_out or not ori else (z,v,label))
    for u,i,_ in new:
        for v,j,_ in new:
            if not ori and u>v:continue
            key=(i,j) if ori else tuple(sorted((i,j)))
            if key in inside:es.append((u,v,inside[key]))
    H=graph(cs,es,ori); X=copies(F,H); TF=len(X); TS=sum(Ts); DF=Counter(v for x,_ in X for v in x)
    AS=sum(1 for _ in emb(S,S)); AF=sum(1 for _ in emb(F,F))
    assert TF*AF==C*AS*TS
    assert all(DF[v]*TS==D[v]*TF for v in range(nold))
    assert all(DF[z]*TS==p[j]*sum(Ts[i] for i in B)*TF for z,j,B in new)
    assert sum(DF.values())==len(F[0])*TF
    return len(H[0]),TF,TS,len(roles)


def choose_pairs(T,p,d):
    m=len(T); allmask=(1<<m)-1; total=sum(T)
    sums=[sum(T[i] for i in range(m) if mask>>i&1) for mask in range(1,allmask)]
    assert len(set(sums))==len(sums)
    used=set(); out=[]
    for q in p:
        pairs=[]
        for mask,s in enumerate(sums,1):
            if mask>(allmask^mask): continue
            a,b=q*s,q*(total-s)
            if a==b or a in used or b in used: continue
            pairs.append(mask);used.update((a,b))
            if len(pairs)==d: break
        assert len(pairs)==d;out.append(pairs)
    return out,used


def check():
    cases=[]
    S=graph('aaa',[(0,1,'x'),(1,2,'y')]); F=graph('aaabbb',[(0,1,'x'),(1,2,'y'),(0,3,'f'),(2,3,'f'),(1,4,'f'),(2,5,'g')]);cases.append((S,F))
    S=graph('aba',[(0,1,'e'),(1,2,'e')]);F=graph('abacc',[(0,1,'e'),(1,2,'e'),(0,3,'f'),(2,3,'f'),(1,3,'g'),(2,4,'f')]);cases.append((S,F))
    S=graph('aaa',[(0,1,'e'),(1,2,'e'),(2,0,'e')],True);F=graph('aaabbb',[(0,1,'e'),(1,2,'e'),(2,0,'e'),(0,3,'f'),(1,3,'f'),(4,1,'f'),(2,5,'f')],True);cases.append((S,F))
    S=graph('aab',[(0,1,'e'),(1,2,'x'),(0,2,'x')]);F=graph('aabcc',[(0,1,'e'),(1,2,'x'),(0,2,'x'),(0,3,'f'),(1,3,'f'),(2,3,'g'),(1,4,'f'),(3,4,'h')]);cases.append((S,F))
    S=graph('aba',[(0,1,'e'),(1,2,'e')]);F=graph('abaccc',[(0,1,'e'),(1,2,'e'),(0,3,'f'),(2,4,'f'),(0,5,'f'),(3,4,'h'),(4,5,'h')]);cases.append((S,F))
    S=graph('aaa',[(0,1,'e'),(1,2,'e'),(2,0,'e')],True);F=graph('aaabb',[(0,1,'e'),(1,2,'e'),(2,0,'e'),(0,3,'f'),(4,2,'g'),(3,4,'h')],True);cases.append((S,F))
    total=[0]*4
    for S,F in cases:
        for ns in [([1,1,1],[2,1,2],[1,2,1]),([2,1,1],[1,1,2],[1,2,2])]:
            comps=[complete_blowup(S,n)[0] for n in ns]
            a=build(S,F,comps,2);total=[x+y for x,y in zip(total,a)]
    S=graph('aaa',[(0,1,'x'),(1,2,'y')]);F=graph('aaab',[(0,1,'x'),(1,2,'y'),(0,3,'f'),(2,3,'g')]);
    try: role_data(S,F)
    except AssertionError as e: assert str(e)=='incompatible requirements'
    else: raise AssertionError('missing conflict negative control')
    count=0; selected=0
    for d in (4,8,16,32,64,100):
        for ps in ((Fraction(1,d),Fraction(2,d)),(Fraction(1,3*d),Fraction(2,5*d),Fraction(7,4*d))):
            m=3
            while (1<<(m-1))-1<=2*len(ps)*d:m+=1
            A=4*d*max(q.denominator for q in ps);T=[A]
            for i in range(1,m):T.append(A*sum(T)+1)
            pairs,vals=choose_pairs(T,ps,d); assert len(vals)==2*len(ps)*d
            # A synthetic old degree spectrum with each D_j < min(p)T_j and
            # each D_j > max(p) sum_{i<j}T_i.
            ds=[max(1,int(min(ps)*t/2)) for t in T]
            assert not set(ds)&vals
            assert all(ds[i]>max(ps)*sum(T[:i]) for i in range(1,m))
            count+=1;selected+=len(vals)
    print('PASS 12 literal host tests;',total,'[vertices,extended copies,seed copies,role counts];',count,'superincreasing systems;',selected,'distinct selected weights; one compatibility negative control')

if __name__=='__main__':check()

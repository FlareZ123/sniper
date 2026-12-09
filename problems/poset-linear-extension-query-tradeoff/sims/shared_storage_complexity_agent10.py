"""Exact local diagnostics for the neutralized shared-storage complexity gadget.
No external dependencies. The hardness reduction is analytic; these checks only
exercise the explicit extension construction, full relation and tightness.
"""
from itertools import combinations
from random import Random

def gadget(m,r,old,rels,K):
    J=set(range(4,r+2));E=set(range(r+2,m));I=set(range(m));A=set(range(4));C={frozenset((i,j)) for i in (0,1) for j in (2,3)};F=sorted(C|{frozenset((j,)) for j in J}, key=lambda s:tuple(sorted(s)))
    a=lambda i:('a',i);b=lambda i:('b',i);y=lambda S:('y',S);p=lambda z:('p',z)
    Q=list(old)+[a(i) for i in I]+[b(i) for i in I]+[y(S) for S in F]+([p(z) for z in old] if J else [])
    R=set(rels)|{(a(i),b(j)) for i in I for j in I if i!=j}|{(x,b(i)) for x in old for i in I}|{(a(i),y(S)) for i in I for S in F if i not in S}|{(y(S),b(i)) for i in I for S in F if i in S}
    if J:R|={(x,p(z)) for x in old for z in old if x==z or (x,z) in rels}|{(a(j),p(z)) for j in J for z in old}|{(p(z),b(i)) for i in I-J for z in old}
    for u,v in R:
        for w in Q:
            if (v,w) in R: assert (u,w) in R
    if m==5:pi=[4,0,1,2,3]
    else:pi=[1,2,3,0]+(list(range(5,m))+[4] if m>=6 else [])
    L=[]
    for i in I:
        extra=[b(j) for j in sorted(E) if j!=pi[i]] if i<4 else []
        early=[y(S) for S in F if i in S];lateC=[y(S) for S in F if i not in S and len(S)==2];lateJ=[y(S) for S in F if i not in S and len(S)==1]
        special=[b(3)] if i==0 and J else []
        if J and i not in J:oldblock=[v for z in K[i] for v in (z,p(z))]
        else:oldblock=list(K[i])
        plusblock=[p(z) for z in reversed(K[i])] if i in J else []
        prefix=[a(j) for j in sorted(I-{i})]+early+oldblock+[b(i),a(i)]+plusblock+extra+lateC+special+lateJ
        remain=[b(j) for j in sorted(I) if b(j) not in prefix and j!=pi[i]]+[b(pi[i])]
        l=prefix+remain
        assert len(l)==len(Q)==len(set(l)) and set(l)==set(Q)
        idx={z:k for k,z in enumerate(l)};assert all(idx[u]<idx[v] for u,v in R)
        L.append(idx)
    U={z:{z}|{v for u,v in R if u==z} for z in Q}
    def tight(z,T):return {w for w in Q if all(L[i][z]<=L[i][w] for i in T)}==U[z]
    for i in I:assert tight(a(i),{i});assert tight(b(pi[i]),{i})
    for S in F:
        T=J|(A-S) if len(S)==2 else (J-S)|{0,1,2}
        assert len(T)<=r and tight(y(S),T),(m,r,S,T)
    for x in old:
        for pair in ({0,1},{2,3}):
            good={w for w in old if all(K[i].index(x)<=K[i].index(w) for i in pair)}==U[x]&set(old)
            if good:
                assert tight(x,J|pair)
                if J:assert tight(p(x),J|pair),(m,r,x,pair)
        for j in J:
            assert all(L[j][x]<L[j][p(z)] for z in old)
        for T0 in range(1,r+1):
            for T in combinations(I,T0):
                if not tight(x,T):continue
                assert set(T) in (J|{0,1},J|{2,3})
                pair=set(T)-J
                assert {w for w in old if all(K[i].index(x)<=K[i].index(w) for i in pair)}==U[x]&set(old)
    for t in range(1,r+1):
        for T in combinations(I,t):
            assert all(set(T)&S for S in F)==(set(T)==J|{0,1} or set(T)==J|{2,3})
    real_old={(u,v) for u in old for v in old if u!=v and all(K[i].index(u)<K[i].index(v) for i in A)}
    if real_old==set(rels):assert {(u,v) for u in Q for v in Q if u!=v and all(L[i][u]<L[i][v] for i in I)}==R
    return len(Q),len(R)

def random_case(m,r,rng):
    n=rng.randrange(1,8);old=[('x',j) for j in range(n)];K=[]
    for i in range(4):
        k=old[:];rng.shuffle(k);K.append(k)
    rels={(u,v) for u in old for v in old if u!=v and all(k.index(u)<k.index(v) for k in K)}
    for i in range(4,m):K.append(list(rng.choice(K[:4])))
    return gadget(m,r,old,rels,K)

if __name__=='__main__':
    rng=Random(20261202);count=verts=edges=0
    for m in range(4,11):
        for r in range(2,m-1):
            for _ in range(20):
                v,e=random_case(m,r,rng);count+=1;verts+=v;edges+=e
    print('PASS',count,'instances',verts,'vertices',edges,'strict relations')

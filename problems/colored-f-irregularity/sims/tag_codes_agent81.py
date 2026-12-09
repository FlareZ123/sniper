#!/usr/bin/env python3
"""Finite diagnostics of the tag-code construction's exact counting identities.
Uses independent literal embedding enumeration from the preceding block theorem.
Asymptotic exponent estimates and existence of codes are proved analytically.
"""
from collections import Counter
from itertools import combinations, product, permutations
from math import prod
import random
from block_localization_agent81 import pattern, edge_label, literal


def fall(n,k):
    if n<k or n<0:return 0
    return prod(range(n-k+1,n+1))


def adj(P,x,y):return edge_label(P,x,y) is not None or edge_label(P,y,x) is not None


def maps(P,R):
    C,E,_=P; D,_,_=R
    return [f for f in product(*[[j for j,c in enumerate(D) if c==a] for a in C]) if all(edge_label(R,f[x],f[y])==a for (x,y),a in E.items())]


def single_count(P,R,n,d,j,root=None,exclude=0):
    """One fixed tag of role j, optionally fixed bulk root of role i;
    if exclude=1, omit another same-role bulk vertex not adjacent to tag."""
    k=len(P[0]); m=len(R[0]); aut=sum(len(set(f))==k for f in maps(P,P)); total=0
    for f in maps(P,R):
        for x in range(k):
            if f[x]!=j:continue
            ys=[None] if root is None else [y for y in range(k) if f[y]==root and adj(P,x,y)]
            for y in ys:
                a=Counter(f[z] for z in range(k) if z not in (x,y) and adj(P,x,z))
                b=Counter(f[z] for z in range(k) if z not in (x,y) and not adj(P,x,z))
                total+=prod(fall(d[l]-(root==l),a[l])*fall(n[l]-(1+exclude)*(root==l)-a[l],b[l]) for l in range(m))
    assert total%aut==0
    return total//aut


def make_host(R,n,codes):
    # codes[i][v][g] is the tag index; every template role has all tag
    # indices (even if some currently have zero neighbors).
    C,_,D=R; m=len(C); B=[]; T=[]
    q=len(codes[0][0]); L=[max(c[g] for row in codes for c in row)+1 for g in range(q)]
    for i in range(m):B.extend((i,v) for v in range(n[i]))
    for j in range(m):
        for g in range(q):T.extend((j,g,l) for l in range(L[g]))
    V=B+T; E={}; tag_ids={t:len(B)+a for a,t in enumerate(T)}
    for x,y in product(range(len(V)),repeat=2):
        if x==y or (not D and x>y) or (x>=len(B) and y>=len(B)):continue
        a,b=V[x],V[y]; lab=edge_label(R,a[0],b[0])
        if lab is None:continue
        if len(a)==2 and len(b)==3 and codes[a[0]][a[1]][b[1]]!=b[2]:continue
        if len(a)==3 and len(b)==2 and codes[b[0]][b[1]][a[1]]!=a[2]:continue
        E[x,y]=lab
    return (tuple(C[v[0]] for v in V),E,D),B,T,tag_ids


def check_fixture(P,R,n,codes):
    H,B,T,tag_ids=make_host(R,n,codes); copies=literal(P,H); N=len(B); m=len(R[0]); deg=Counter(); S=Counter(); pair=Counter()
    for vs,es in copies:
        tags=[x for x in vs if x>=N]
        for v in vs:deg[v]+=1
        if len(tags)!=1:continue
        t=tags[0]; S[t]+=1
        for x,y in es:
            if x==t:pair[y,t]+=1
            if y==t:pair[x,t]+=1
    exact=0
    for j,g,l in T:
        t=tag_ids[j,g,l]; d=[sum(c[g]==l for c in codes[i]) if adj(R,i,j) else 0 for i in range(m)]
        assert S[t]==single_count(P,R,n,d,j), (T[t-N],S[t],single_count(P,R,n,d,j))
        exact+=1
        for u,(i,v) in enumerate(B):
            if not adj(R,i,j) or codes[i][v][g]!=l:continue
            assert pair[u,t]==single_count(P,R,n,d,j,i), (u,t,pair[u,t],single_count(P,R,n,d,j,i))
            exact+=1
            for w,(ip,vp) in enumerate(B):
                if ip!=i or codes[i][vp][g]==l:continue
                count=sum(t in vs and u in vs and w not in vs and sum(x>=N for x in vs)==1 and ((u,t) in es or (t,u) in es) for vs,es in copies)
                assert count==single_count(P,R,n,d,j,i,1)
                exact+=1;break
    # Literal single-tag differences, including cancellation of both-root copies and
    # common-tag/nonincident edges. Compare against direct asymmetric-tag formula.
    for u,v in combinations(range(N),2):
        i,a=B[u]; j,b=B[v]
        if i!=j:continue
        lhs=sum(((u in vs)-(v in vs)) for vs,es in copies if sum(x>=N for x in vs)==1)
        rhs=0
        for role,g,l in T:
            if not adj(R,i,role):continue
            sign=(codes[i][a][g]==l)-(codes[i][b][g]==l)
            if not sign:continue
            d=[sum(c[g]==l for c in codes[z]) if adj(R,z,role) else 0 for z in range(m)]
            rhs+=sign*single_count(P,R,n,d,role,i,1)
        assert lhs==rhs,(lhs,rhs);exact+=1
    return len(H[0]),len(copies),exact


def test_forcing():
    # Enumerate S_5: forcing two fixed domain images by swaps is exactly uniform
    # on the conditional sample space and preserves all disjoint canonical events.
    ps=list(permutations(range(5))); counts=Counter(); tested=0
    for p in ps:
        x=list(p)
        for a,b in [(0,1),(2,3)]:
            r=x.index(b);x[a],x[r]=x[r],x[a]
        assert x[0]==1 and x[2]==3; counts[tuple(x)]+=1
        for u in (1,3,4):
            for v in (0,2,4):
                if p[u]==v:assert x[u]==v;tested+=1
    assert len(counts)==6 and set(counts.values())=={20}
    return len(ps),tested


def main():
    rng=random.Random(813)
    p4=pattern(4,[((i,j),0) for i,j in combinations(range(4),2)])
    # Edge-colored directed K4, genuine asymmetric coloring/direction.
    d4=pattern(4,[((i,j) if (i+j)%2 else (j,i),(i+j)%2) for i,j in combinations(range(4),2)], [0,0,1,1],True)
    # A noncore F=K_{2,3}, useful negative/minimum-degree-two test of exact formulas.
    b5=pattern(5,[((i,j),0) for i in range(2) for j in range(2,5)])
    verts=counts=checks=0
    for P in [p4,d4,b5]:
        m=len(P[0]); R=P
        for _ in range(4):
            n=[rng.randint(2,4) for i in range(m)]
            codes=[]
            for ni in n:
                c=list(product(range(2),repeat=2));rng.shuffle(c);codes.append(c[:ni])
            a,b,c=check_fixture(P,R,n,codes);verts+=a;counts+=b;checks+=c
    a,b=test_forcing()
    print(f'PASS 12 tag hosts, {verts} vertices, {counts} literal copies, {checks} exact single-tag/difference identities; forcing coupling: {a} permutations, {b} disjoint-event preservation checks')

if __name__=='__main__':main()

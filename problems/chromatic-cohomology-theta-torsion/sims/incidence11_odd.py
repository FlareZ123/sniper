#!/usr/bin/env python3
"""Exact incidence-eleven odd-primary obstruction certificate.
Only Python standard library. The enumeration is local; no global size cap.
See the accompanying manuscript for completeness of every pruning step.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from fractions import Fraction

def enumerate_closed(maxf):
    visited, found = set(), set()
    def rec(T):
        key=tuple(sorted(T))
        if key in visited:return
        visited.add(key)
        n=max(max(t) for t in T)+1
        E=Counter(e for t in T for e in combinations(t,2))
        bad=next((e for e,c in sorted(E.items()) if c==1),None)
        if bad is None: found.add(key)
        if len(T)==maxf:return
        dv=Counter(v for t in T for v in t)
        if sum(max(0,3-dv[v]) for v in range(n))>3*(maxf-len(T)):return
        if bad is not None:
            a,b=bad
            choices=(tuple(sorted((a,b,c))) for c in range(n+1) if c not in (a,b))
        else:
            choices=(t for t in combinations(range(n+3),3) if [v for v in t if v>=n]==list(range(n,n+sum(v>=n for v in t))))
        for t in choices:
            if t not in T and max(t)<maxf:rec(T|{t})
    rec({(0,1,2)})
    return found,len(visited)

def canon(T):
    d=Counter(v for t in T for v in t)
    groups=defaultdict(list)
    for v,k in d.items():groups[k].append(v)
    groups=[groups[k] for k in sorted(groups)]
    def key(gs):
        p={v:i for i,v in enumerate(v for g in gs for v in g)}
        return tuple(sorted(tuple(sorted(p[v] for v in t)) for t in T))
    return min(map(key,product(*(permutations(g) for g in groups))))

def rank(mat):
    if not mat: return 0
    A=[list(map(Fraction,row)) for row in mat];r=0
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];v=A[r][j];A[r]=[x/v for x in A[r]]
        for k in range(r+1,len(A)):
            if A[k][j]:v=A[k][j];A[k]=[x-v*y for x,y in zip(A[k],A[r])]
        r+=1
        if r==len(A):break
    return r

def feasible(T,D):
    T=set(T);n=max(max(t) for t in T)+1;t=[sum(v in x for x in T) for v in range(n)]
    Q=[q for q in combinations(range(n),4) if 2<=sum(s in T for s in combinations(q,3))<=3]
    outside=sorted(set(s for q in Q for s in combinations(q,3) if s not in T))
    columns=[[(-1)**q.index(next(v for v in q if v not in s)) if set(s)<=set(q) else 0 for s in outside] for q in Q]
    good=[];cnt=0;bad=0;minsize=100
    cover=[{s for s in combinations(q,3) if s in T} for q in Q]
    for mask in range(1<<len(Q)):
        I=[j for j in range(len(Q)) if mask>>j&1]
        rem=T-set.union(set(),*(cover[j] for j in I))
        if any(t[v]+sum(v in Q[j] for j in I)+sum(v in s for s in rem)>D for v in range(n)):continue
        cnt+=1
        if rank([[columns[j][i] for j in I] for i in range(len(outside))])<len(I):bad+=1;continue
        good.append(I);minsize=min(minsize,len(I))
    return len(Q),cnt,bad,minsize,good,Q

from functools import lru_cache

@lru_cache(maxsize=400000)
def signature(T):
    E=Counter(e for t in T for e in combinations(t,2))
    d=Counter(v for t in T for v in t)
    prof=[]
    for v in d:
        prof.append((d[v],tuple(sorted(k for e,k in E.items() if v in e)),tuple(sorted(d[w] for e in E if v in e for w in e if w!=v))))
    return len(T),len(d),tuple(sorted(E.values())),tuple(sorted(prof))

def graph(T,v):
    G=defaultdict(set)
    for t in T:
        if v in t:
            a,b=[x for x in t if x!=v];G[a].add(b);G[b].add(a)
    return dict(G)

def gsig(G):
    return len(G),sum(map(len,G.values()))//2,tuple(sorted(map(len,G.values())))

def isomorphisms(H,G):
    # All bijections respecting adjacency. Degree-first ordering is only pruning.
    order=sorted(H,key=lambda v:(-len(H[v]),v))
    def rec(k,M,used):
        if k==len(order):yield dict(M);return
        x=order[k]
        for y in sorted(set(G)-used):
            if len(H[x])!=len(G[y]):continue
            if any((z in H[x])!=(M[z] in G[y]) for z in M):continue
            M[x]=y;yield from rec(k+1,M,used|{y});del M[x]
    yield from rec(0,{},set())

def normalize(T):
    V=sorted(set(v for t in T for v in t));D={v:i for i,v in enumerate(V)}
    return tuple(sorted(tuple(sorted(D[v] for v in t)) for t in T))

def rank_mod(A,p=1000003):
    M=[list(map(lambda x:x%p,r)) for r in A];r=0
    for j in range(len(M[0])):
        k=next((k for k in range(r,len(M)) if M[k][j]),None)
        if k is None:continue
        M[r],M[k]=M[k],M[r];a=pow(M[r][j],-1,p);M[r]=[a*x%p for x in M[r]]
        for k in range(r+1,len(M)):
            if M[k][j]:a=M[k][j];M[k]=[(x-a*y)%p for x,y in zip(M[k],M[r])]
        r+=1
        if r==len(M):break
    return r

def tetboundary(T,F=None):
    if F is None:F=sorted({f for t in T for f in combinations(t,3)})
    return [[(-1)**next(i for i,v in enumerate(t) if v not in f) if set(f)<set(t) else 0 for t in T] for f in F]

def independent(T):
    A=tetboundary(T)
    return rank_mod(A)==len(T) or rank(A)==len(T)

def candidate_maps(extra,pool,start,M):
    if not extra:yield M;return
    x,*rest=extra
    for a in pool:yield from candidate_maps(rest,[b for b in pool if b!=a],start,M|{x:a})
    yield from candidate_maps(rest,pool,start+1,M|{x:start})

def prepare(R):
    P=set();roots=defaultdict(list)
    for i,T in R.items():
        for k in range(1,len(T)+1):
            for S in combinations(T,k):P.add(signature(normalize(S)))
        for u in sorted({v for t in T for v in t}):
            G=graph(T,u);roots[gsig(G)].append((i,u,G))
    return P,roots

def extend(C,done,u,R,P,roots):
    V={v for t in C for v in t};U={t for t in C if u in t}
    L=tuple(tuple(v for v in t if v!=u) for t in U)
    v=max((v for v in done if any(v in t for t in U)),key=lambda v:(sum(v in t for t in U),-v))
    G=graph(L,v);pool=sorted(V-{u,v}-set(G));seen=set()
    for j,w,H in roots[gsig(G)]:
        T=R[j];extra=sorted(set(x for t in T for x in t)-{w}-set(H))
        for iso in isomorphisms(H,G):
            M=iso|{w:v}
            for M1 in candidate_maps(extra,pool,max(V)+1,M):
                B={tuple(sorted((u,)+tuple(M1[x] for x in t))) for t in T};F=frozenset(B)
                if F in seen:continue
                seen.add(F)
                if not U<=B or any(set(t)&done and t not in C for t in B):continue
                D=C|B;cnt=Counter(x for t in D for x in t)
                if max(cnt.values())>11:continue
                if any(signature(normalize(tuple(tuple(x for x in t if x!=y) for t in D if y in t))) not in P for y in cnt):continue
                if not independent(tuple(sorted(D))):continue
                yield D,j

def rootstar(T):
    root=max(max(t) for t in T)+1
    return root,{tuple(sorted((root,)+t)) for t in T}

def two_star(R):
    P,roots=prepare(R);bad=[]
    for i,T in R.items():
        root,C=rootstar(T)
        for u in range(root):
            if next(extend(C,{root},u,R,P,roots),None) is None:
                bad.append(i);break
    return bad

def branch_info(C,done,root,apices=False):
    F=Counter(f for t in C for f in combinations(t,3));B={f for f,d in F.items() if d==3 and set(f)&done}
    V={root}
    while True:
        V1=V|{v for f in B if set(f)&V for v in f}
        if V1==V:break
        V=V1
    D={f for f,d in F.items() if d==4 and set(f)&done and set(f)&V}
    required=V|{v for f in D for v in f}
    if apices:required|={v for f in D for t in C if set(f)<=set(t) for v in t}
    return V,required

def signed_odd_injective(C,done):
    T=tuple(sorted(C));F=sorted({f for t in T for f in combinations(t,3) if set(f)&done})
    A=tetboundary(T,F);E=[[] for _ in T]
    for row in A:
        I=[i for i,x in enumerate(row) if x]
        if len(I)==2:
            i,j=I;s=-row[i]*row[j];E[i].append((j,s));E[j].append((i,s))
    # Opposite orientation constraints along a spanning tree and an
    # inconsistent signed cycle force all coordinates zero over odd fields.
    S={0:1};Q=[0];bad=False
    while Q:
        i=Q.pop()
        for j,s in E[i]:
            x=S[i]*s
            if j in S:bad|=S[j]!=x
            else:S[j]=x;Q.append(j)
    return len(S)==len(T) and bad

def branch_exhaust(R,i,apices=False):
    P,roots=prepare(R);root,C=rootstar(R[i]);nodes=0;terminals=Counter()
    def rec(C,done):
        nonlocal nodes
        nodes+=1
        V,req=branch_info(C,done,root,apices)
        if len(V)>12:return
        if req<=done:
            # In the degree-four-apex phase the only completed clusters
            # are odd-injective. Earlier targeted exclusions have no terminal.
            assert apices and signed_odd_injective(C,done),(i,C,done)
            terminals[(len(C),len(done))]+=1;return
        u=max(req-done,key=lambda u:(sum(u in t for t in C),sum(any(v in t for t in C if u in t) for v in done),-u))
        for D,j in extend(C,done,u,R,P,roots):rec(D,done|{u})
    rec(C,{root});print('complete-star exclusion',i,'nodes',nodes,'terminals',dict(terminals),flush=True)

def sectors(T):
    E=defaultdict(list)
    for i,t in enumerate(T):
        for e in combinations(t,2):E[e].append(i)
    A=[set() for _ in T]
    for e,I in E.items():
        if len(I)==2:
            a,b=I;A[a].add(b);A[b].add(a)
    seen=set();S=[]
    for i in range(len(T)):
        if i in seen:continue
        C={i};q=[i];seen.add(i)
        while q:
            for j in A[q.pop()]-C:C.add(j);seen.add(j);q.append(j)
        S.append([T[j] for j in C])
    return S

def connected(edges):
    V={v for e in edges for v in e}
    if not V:return False
    R={next(iter(V))}
    while True:
        N=R|{v for e in edges if set(e)&R for v in e}
        if N==R:return N==V
        R=N

def surface(F,chi,boundary):
    E=Counter(e for t in F for e in combinations(t,2));V={v for t in F for v in t}
    assert set(E.values())<={1,2} and len(V)-len(E)+len(F)==chi
    bd={e for e,c in E.items() if c==1};assert bd==set(boundary)
    if bd:assert connected(bd) and set(Counter(v for e in bd for v in e).values())=={2}
    for v in V:
        L=[tuple(x for x in t if x!=v) for t in F if v in t];d=Counter(x for e in L for x in e)
        assert connected(L)
        if any(v in e for e in bd):assert sorted(d.values()).count(1)==2 and set(d.values())<={1,2}
        else:assert set(d.values())=={2}

def final_check(R):
    categories=Counter()
    for i,T in R.items():
        E=Counter(e for t in T for e in combinations(t,2));B={e for e,d in E.items() if d!=2}
        S=sectors(T)
        if not B:
            for F in S:surface(F,2,[])
            categories['sphere sectors']+=1
        else:
            assert set(E[e] for e in B)=={3} and len(B) in (3,4)
            assert connected(B) and set(Counter(v for e in B for v in e).values())=={2}
            disks=[];spheres=[];V={v for e in B for v in e}
            for F in S:
                D=Counter(e for t in F for e in combinations(t,2));bd={e for e,d in D.items() if d==1}
                if bd:
                    surface(F,1,B);assert len(F)+len(B)<=10;disks.append(F)
                else:surface(F,2,[]);spheres.append(F)
            assert len(disks)==3
            interiors=[{v for t in F for v in t}-V for F in disks]
            assert all(not (a&b) for a,b in combinations(interiors,2))
            for F in spheres:assert not ({v for t in F for v in t}&{v for t in T if t not in F for v in t})
            categories['branch disks']+=1
    assert len(R)==24 and categories=={'sphere sectors':12,'branch disks':12}
    print('final types',sorted(R),'categories',dict(categories),flush=True)

def main():
    S,n=enumerate_closed(11)
    assert n==183428 and Counter(map(len,S))=={4:1,6:3,7:5,8:34,9:66,10:481,11:1747}
    C=sorted(set(canon(T) for T in S),key=lambda T:(len(T),max(max(t) for t in T),T));assert len(C)==58
    R={i:T for i,T in enumerate(C) if feasible(T,11)[4]};assert len(R)==45
    # The unique RP2 link has no odd-field top cycle.
    assert R[13]==tuple(tuple(map(int,t)) for t in '012 013 024 035 045 125 134 145 234 235'.split())
    surface(R[13],1,[]);del R[13]
    bad=two_star(R);assert bad==[18,23,25,36,39,40,42,43,48,51,52,53],bad
    for i in bad:del R[i]
    assert not two_star(R)
    print('two-star exclusions',bad,flush=True)
    for T in R.values():
        E=Counter(e for t in T for e in combinations(t,2))
        B={e for e,d in E.items() if d==3}
        if B:
            assert len(B) in (3,4,5) and connected(B)
            assert set(Counter(v for e in B for v in e).values())=={2}
    bad=[35,38,33,34,37,20]
    for i in bad:branch_exhaust(R,i)
    for i in bad:del R[i]
    for i in [5,16]:branch_exhaust(R,i,True)
    for i in [5,16]:del R[i]
    final_check(R)

if __name__=='__main__':main()

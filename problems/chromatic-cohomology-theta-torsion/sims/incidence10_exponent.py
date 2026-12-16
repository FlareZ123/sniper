#!/usr/bin/env python3
"""Exact local certificate for cap-ten tetrahedral torsion.
Only Python standard library. Run with python3 incidence10.py.
The manuscript proves local-to-global completeness; this is not a census of
complexes with a bounded global number of vertices.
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
        F=[T[j] for j in C];d=Counter(e for t in F for e in combinations(t,2));V=set(v for t in F for v in t)
        S.append((F,len(V)-len(d)+len(F),[(e,k) for e,k in d.items() if k!=2]))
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
    E=Counter(e for t in F for e in combinations(t,2))
    V={v for t in F for v in t}
    assert set(E.values())<={1,2}
    assert len(V)-len(E)+len(F)==chi
    bd={e for e,c in E.items() if c==1}
    assert bd==set(boundary)
    if bd:
        assert connected(bd) and set(Counter(v for e in bd for v in e).values())=={2}
    for v in V:
        L=[tuple(x for x in t if x!=v) for t in F if v in t]
        d=Counter(x for e in L for x in e)
        assert connected(L)
        if any(v in e for e in bd):assert sorted(d.values()).count(1)==2 and set(d.values())<={1,2}
        else:assert set(d.values())=={2}

def check_links():
    S,n=enumerate_closed(10)
    assert n==31054 and Counter(map(len,S))=={4:1,6:3,7:5,8:34,9:66,10:481}
    C=sorted(set(canon(T) for T in S),key=lambda T:(len(T),max(max(t) for t in T),T))
    assert len(C)==33
    categories=Counter();four=set()
    for T in C:
        q,c,b,m,g,Q=feasible(T,10)
        if not g:
            categories['excluded']+=1;continue
        D=Counter(e for t in T for e in combinations(t,2))
        E={e for e,k in D.items() if k!=2}
        if not E:
            R=sectors(T)
            if any(chi==1 for F,chi,bd in R):
                assert len(R)==1 and len(T)==10
                surface(T,1,[]);categories['RP2']+=1
            else:
                for F,chi,bd in R:surface(F,2,[])
                categories['sphere sectors']+=1
        elif all(D[e]==3 for e in E):
            assert len(E) in (3,4) and connected(E)
            assert set(Counter(v for e in E for v in e).values())=={2}
            R=sectors(T);assert len(R)==3
            B={v for e in E for v in e}
            interiors=[{v for t in F for v in t}-B for F,_,_ in R]
            assert all(not (a&b) for a,b in combinations(interiors,2))
            for F,chi,bd in R:
                surface(F,1,E)
                assert len(F)<= (5 if len(E)==3 else 6)
                B={v for e in E for v in e}
                dv=Counter(v for t in F for v in t)
                heavy=[v for v,d in dv.items() if v not in B and d>=5]
                assert len(heavy)<=1
                for v in heavy:
                    assert len(E)==4 and dv[v]==5
                    assert all(any(v in t and w in t for t in F) for w in B)
            categories['three disks']+=1
        else:
            assert all(D[e]==4 for e in E)
            four.add(' '.join(''.join(map(str,t)) for t in T));categories['degree four']+=1
    assert four=={
        '014 015 045 145 234 235 245 345',
        '023 024 035 045 123 125 134 145 245 345',
        '034 035 045 123 124 135 145 235 245 345'}
    assert categories=={'excluded':9,'sphere sectors':12,'RP2':1,'three disks':8,'degree four':3},categories
    print('Local link classes:',categories)

check_links()

def canonical(T):return [tuple(sorted(t)) for t in T]
def matrix(T):
    F=sorted({f for t in T for f in combinations(t,3)})
    return [[(-1)**next(i for i,v in enumerate(t) if v not in f) if set(f)<set(t) else 0 for t in T] for f in F]
def dependent(T):return rank(matrix(canonical(T)))<len(T)
def profile(T):
    T=canonical(T);D=Counter(f for t in T for f in combinations(t,3));d=Counter(v for t in T for v in t)
    return sorted(d.values()),dict(sorted(Counter(D.values()).items()))
def atom(T):
    T=canonical(T);A=matrix(T);edges=[[] for _ in T];has=False
    for row in A:
        I=[i for i,v in enumerate(row) if v]
        if len(I)==2:
            i,j=I;s=-row[i]*row[j];edges[i].append((j,s));edges[j].append((i,s))
        elif len(I)!=4:raise AssertionError(('not closed degree 2/4',T,row))
    S={0:1};Q=[0]
    while Q:
        i=Q.pop()
        for j,s in edges[i]:
            v=S[i]*s
            if j in S:has|=(S[j]!=v)
            else:S[j]=v;Q.append(j)
    assert len(S)==len(T) and has,(len(S),len(T),has)
    return True

def disk(v,d):
    U=set('wxyz')-set(d)
    return [v+d+x for x in sorted(U)]
P0=('wz','xy');P1=('wy','xz');P2=('wx','yz')
base=['abcd','abcx','abdx','abcy','abdy','abcz','abdz','acdx','acyz','adyz','bcdy','bcxz','bdxz']
for extras in [('cdxz','cdyz'),('cdxy','cxyz','dxyz')]:
    T=base+list(extras); assert dependent(T); print('paired degree-four triangles',len(T),profile(T))
base=['abc'+v for v in 'wxyz']+['ab'+e for e in P0]+['ac'+e for e in P0]+['bc'+e for e in P1]
for d,e in product(P2,repeat=2):
    T=base+disk('b',d)+disk('c',e)
    if d==e:
        assert dependent(T);print('two equal, same diagonal',d,len(T),profile(T))
    else:
        V=Counter(v for t in T for v in t);assert all(V[x]==7 for x in 'wxyz')
        free={f for f,k in Counter(f for t in canonical(T) for f in combinations(t,3)).items() if k==1}
        assert free==set(combinations('wxyz',3)),free
        assert dependent(T+['wxyz'])
        assert dependent(T+['q'+''.join(f) for f in sorted(free)])
        print('two equal, opposite diagonal',d,e,'both closures dependent')
base=['abc'+v for v in 'wxyz']+['ab'+e for e in P0]+['ac'+e for e in P1]+['bc'+e for e in P2]
for da,db,dc in product(P2,P1,P0):
    T=base+disk('a',da)+disk('b',db)+disk('c',dc)
    D=Counter(f for t in canonical(T) for f in combinations(t,3));V=Counter(v for t in T for v in t)
    free=[f for f,k in D.items() if k==1]
    if free:
        assert len(free)==3 and all(set(f)<=set('wxyz') for f in free)
        high=[v for v in V if V[v]==9 and sum(v in f for f in free)==2]
        assert high and any(len(set.union(*(set(f) for f in free if v in f)))==4 for v in high)
        T+=['wxyz']
    v,d=profile(T);assert atom(T)
    assert v in [[8,8,8,10,10,10,10],[8,10,10,10,10,10,10]],v
    print('three distinct',da,db,dc,len(T),v,d)

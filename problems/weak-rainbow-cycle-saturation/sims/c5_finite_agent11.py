"""Exact weak-rainbow C5 finite certificates. Python 3, standard library.
Run from sims directory; imports earlier independently reviewed checkers.
Usage: python c5_finite_agent11.py [small|rank3|cactus|upper|all]
"""
from itertools import combinations, combinations_with_replacement, permutations
from functools import lru_cache
from c6_local_agent11 import block, graph_reps
from upper_agent11 import pair, cycle, valid
import sys

# Connected bridgeless multigraph kernels, loops contribute two to degree.
def connected(b,E,skip=-1):
    S={0}
    while True:
        T=set(S)
        for i,(u,v) in enumerate(E):
            if i!=skip and (u in S or v in S):T.update((u,v))
        if T==S:return len(S)==b
        S=T

def kernels(rank):
    for b in range(1,2*rank-1):
        pairs=[(u,v) for u in range(b) for v in range(u,b)]
        seen=set()
        for E in combinations_with_replacement(pairs,b+rank-1):
            if E in seen:continue
            d=[0]*b
            for u,v in E:d[u]+=1;d[v]+=1
            if min(d)<3 or not connected(b,E) or any(not connected(b,E,i) for i in range(len(E))):continue
            aut=[]
            for p in permutations(range(b)):
                F=tuple(sorted(pair(p[u],p[v]) for u,v in E));seen.add(F)
                if F==E:aut.append(p)
            yield b,E,aut

def expand(b,E,L):
    F=[];v=b
    for (x,y),length in zip(E,L):
        P=[x]+list(range(v,v+length-1))+[y];v+=length-1
        F.extend(pair(a,z) for a,z in zip(P,P[1:]))
    assert len(set(F))==sum(L)
    return v,F

def subdivisions(n,ker):
    b,E,aut=ker;m=n+len(E)-b
    ecount=len(E);bounds=[3 if u==v else 1 for u,v in E];tail=[sum(bounds[i:]) for i in range(ecount+1)]
    pairs=tuple(sorted(set(E)));groups={e:tuple(i for i,f in enumerate(E) if f==e) for e in pairs}
    action=[tuple(pairs.index(pair(p[u],p[v])) for u,v in pairs) for p in aut]
    def go(i,rem,L):
        if i==ecount:
            if rem:return
            X=tuple(tuple(L[j] for j in groups[e]) for e in pairs)
            if any(tuple(X[j] for j in a)<X for a in action):return
            v,F=expand(b,E,L);assert v==n
            yield tuple(L),F
            return
        lower=bounds[i]
        if i and E[i]==E[i-1]:lower=max(lower,L[-1],2 if E[i][0]!=E[i][1] else 3)
        for l in range(lower,rem-tail[i+1]+1):yield from go(i+1,rem-l,L+[l])
    yield from go(0,m,[])

# Enumerate all simple 4-paths between missing pairs.
def all_paths(n,E,A):
    adj=[[] for _ in range(n)];G=E|A
    for u,v in G:adj[u].append(v);adj[v].append(u)
    P={}
    for x in range(n):
        def go(v,V,es):
            if len(es)==4:
                if v>x and (x,v) not in G:P.setdefault((x,v),[]).append(frozenset(es))
                return
            for u in adj[v]:
                if u not in V:go(u,V+[u],es+[pair(v,u)])
        go(x,[x],[])
    return P

def local_close(n,E,limit):
    E=set(E);A=set();M=set(combinations(range(n),2))-E
    while True:
        P=all_paths(n,E,A);ready=[];maxs=cases=0
        for e,ps in P.items():
            b=block(ps,E&set().union(*ps),A,e,limit)
            if b is None:ready.append(e)
            else:s,c=b;maxs=max(s,maxs);cases+=c
        if not ready:return len(M),A,maxs,cases
        A.update(ready);M.difference_update(ready)
        if not M:return 0,A,0,0

# Conditional blocker uses only a partially specified original palette I.
# Other original edges are NOT added edges and cannot supply blocking colors.
def matching(P,E,I,e):
    F=[]
    for p in P:
        C=[I[f] for f in p if f in I]
        if len(set(C))<len(C):continue
        F.append(frozenset((c,j) for c in C for j in (p-E)|{e}))
    @lru_cache(None)
    def go(cs):
        if not cs:return ()
        for c,j in sorted(min(cs,key=len)):
            rest=tuple(sorted(set(frozenset((a,b) for a,b in C if a!=c and b!=j) for C in cs if (c,j) not in C),key=lambda s:tuple(sorted(s))))
            z=go(rest)
            if z is not None:return ((c,j),)+z
        return None
    return go(tuple(sorted(set(F),key=lambda s:tuple(sorted(s)))))

def close_partial(n,E,I,targets):
    A=set()
    while True:
        P=all_paths(n,E,A);bad={};ready=[]
        for x in sorted(targets-A):
            z=matching(P.get(x,[]),E,I,x)
            if z is None:ready.append(x)
            else:bad[x]=z
        if not ready:return A,bad
        A.update(ready)

def coupled(n,E,A0,e,S):
    S=sorted(S);P=all_paths(n,E,A0)[e];todo=[tuple(range(len(S)))];seen=set();nodes=0;enabled=0
    while todo:
        C=todo.pop()
        if C in seen:continue
        seen.add(C);nodes+=1
        I=dict(zip(S,C));z=matching(P,E,I,e)
        if z is None:
            enabled+=1
            A,B=close_partial(n,E,I,A0|{e})
            assert e not in A,('conditional escape',I,A)
            pairs=set()
            for w in B.values():pairs.update(combinations(sorted(c for c,j in w),2))
        else:pairs=set(combinations(sorted(c for c,j in z),2))
        for a,b in sorted(pairs):
            D=tuple(a if c==b else c for c in C)
            if D not in seen:todo.append(D)
    return nodes,enabled

def exact_close(n,E):
    I={f:i for i,f in enumerate(E)};A=set();M=set(combinations(range(n),2))-set(I)
    while M:
        good=[e for e in sorted(M) if valid(n,I,A,e,4)]
        if not good:break
        A.update(good);M.difference_update(good)
    return len(M),A

def small():
    for n in range(5,9):
        rem,A,s,c=local_close(n,cycle(list(range(n))),5);assert rem
        print('rank1',n,rem,len(A),s,c,flush=True)
    for n in range(5,16):
        count=passes=survive=maxs=cases=0
        for ker in kernels(2):
            for L,E in subdivisions(n,ker):
                count+=1
                if local_close(n,E,1)[0]:continue
                passes+=1;rem,A,s,c=local_close(n,E,5)
                if not rem:
                    survive+=1;assert n==11 and L==(4,4,4) and not exact_close(n,E)[0]
                else:maxs=max(maxs,s);cases+=c
        assert survive==(n==11)
        print('rank2',n,count,passes,survive,maxs,cases,flush=True)
    count=0
    for E in graph_reps(5,7):
        count+=1;assert local_close(5,E,1)[0]
    print('n5 rank3',count,flush=True)

def rank3():
    for n in range(19,22):
        for j,ker in enumerate(kernels(3)):
            count=first=hard=0;maxs=cases=0
            for L,F in subdivisions(n,ker):
                count+=1;E=set(F);P=all_paths(n,E,set())
                if not any(not set.intersection(*(set(p) for p in ps)) for ps in P.values()):continue
                first+=1;rem,A,s,c=local_close(n,E,5)
                if rem:maxs=max(maxs,s);cases+=c;continue
                hard+=1;assert n==19
                if L==(1,7,2,6,5):
                    rem,A,s,c=local_close(n,E,6);assert rem
                    print('hard local6',n,j,L,rem,s,c,flush=True);continue
                # The exact all-distinct closure is a proposed closed superset;
                # every omitted pair but one has a local universal blocker.
                rem,A=exact_close(n,F);assert rem
                P=all_paths(n,E,A);open_pairs=[]
                for e,ps in P.items():
                    if block(ps,E&set().union(*ps),A,e,5) is None:open_pairs.append(e)
                assert len(open_pairs)==1,(n,j,L,open_pairs)
                e=open_pairs[0];S=E&set().union(*P[e]);z=coupled(n,E,A,e,S)
                print('hard coupled',n,j,L,e,len(S),z,flush=True)
            print('rank3',n,j,count,first,hard,maxs,cases,flush=True)

# Canonical rooted block-incidence tree code for cacti of eight-cycles.
def canonical(cycles):
    n=max(max(c) for c in cycles)+1;inc=[[] for _ in range(n)]
    for i,c in enumerate(cycles):
        for v in c:inc[v].append(i)
    def V(v,par):return '('+''.join(sorted(B(i,v) for i in inc[v] if i!=par))+')'
    def B(i,v):
        c=cycles[i];j=c.index(v);w=c[j+1:]+c[:j];x=[V(u,i) for u in w]
        return '['+min(''.join(x),''.join(reversed(x)))+']'
    return min(V(v,-1) for v in range(n))

def cacti(r):
    c=[(tuple(range(8)),)]
    for _ in range(1,r):
        seen={}
        for C in c:
            n=max(max(x) for x in C)+1
            for hub in range(n):
                D=C+((hub,)+tuple(range(n,n+7)),);seen.setdefault(canonical(D),D)
        c=list(seen.values())
    return c

def cactus():
    for r in range(1,5):
        maxs=cases=0;H={};C=cacti(r);n=1+7*r
        for cs in C:
            E={e for c in cs for e in cycle(list(c))};A={pair(c[i],c[i+4]) for c in cs for i in range(4)}
            while True:
                P=all_paths(n,set(),A);ready=set(P)-E
                if not ready:break
                A.update(ready)
            assert len(E|A)<n*(n-1)//2
            P=all_paths(n,E,A)
            for e in set(combinations(range(n),2))-E-A:
                ps=P.get(e,[]);b=block(ps,E&set().union(*ps) if ps else set(),A,e,5);assert b is not None,(r,cs,e)
                s,c=b;maxs=max(maxs,s);cases+=c;H[s]=H.get(s,0)+1
        print('cactus',r,len(C),maxs,cases,H,flush=True)

# All-distinct original upper witnesses, encoded by kernel lengths.
K={6:(3,(2,2,2,2)),7:(1,(3,1,2,3)),8:(1,(3,1,2,4)),9:(0,(3,3,5)),10:(0,(4,4,4)),12:(1,(3,2,3,6)),13:(1,(3,4,4,4)),14:(1,(4,4,4,4)),15:(1,(5,4,4,4)),16:(3,(4,4,4,6)),17:(5,(1,7,4,4,3)),18:(1,(8,4,4,4))}
def seed(n):
    if n==5:return [(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
    if n==11:return expand(2,((0,1),)*3,(4,4,4))[1]
    j,L=K[n];b,E,aut=list(kernels(3))[j];v,F=expand(b,E,L);assert v==n
    return F

def upper():
    for n in range(5,19):
        E=seed(n);assert not exact_close(n,E)[0]
        if n>=6:
            F=E+cycle([0]+list(range(n,n+7)));assert not exact_close(n+7,F)[0]
            assert any(pair(a,b) not in E and pair(b,c) not in E for b in range(1,n) for a,c in combinations(range(1,n),2) if b not in (a,c))
        print('upper seed',n,len(E),'petal verified' if n>=6 else '',flush=True)
    # Chain of four C8 blocks, plus an ear of r+1 edges along first block.
    E=[];n=1;h=0
    for i in range(4):
        E+=cycle([h]+list(range(n,n+7)));h=n+3;n+=7
    for r in (4,5,6):
        P=[0]+list(range(n,n+r))+[7-r];F=E+[pair(x,y) for x,y in zip(P,P[1:])]
        assert not exact_close(n+r,F)[0]
        print('upper ear',n+r,len(F),flush=True)

if __name__=='__main__':
    mode=sys.argv[1] if len(sys.argv)>1 else 'all'
    for name in ('small','rank3','cactus','upper'):
        if mode in ('all',name):globals()[name]()

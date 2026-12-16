#!/usr/bin/env python3
"""Literal full-column replay for the two-sided linear strip theorem.
No external libraries. Finite tests, not the proof of the unbounded theorem.
Rows are 0-based here. A state is a sorted tuple of unordered row pairs.
"""
from itertools import combinations
from functools import lru_cache


def stubs(P):
    return sorted(x for e in P for x in e)


def norm(P):
    return tuple(sorted(tuple(sorted(e)) for e in P))


def adjacent(S):
    assert len(S) % 2 == 0
    return norm(zip(S[::2], S[1::2]))


def step(m, P, intervals):
    # Each interval is (inclusive left row, inclusive right row, type).
    # S=singleton; L=through from first to last; R=reverse; C=cap; U=cup.
    I, O, covered = [], [], []
    parent = list(range(m))
    def root(i):
        while i != parent[i]:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i
    def join(a, b):
        a, b = root(a), root(b)
        parent[a] = b
    for a, b, t in intervals:
        assert 0 <= a <= b < m
        covered.extend(range(a, b + 1))
        for i in range(a, b):
            join(i, i + 1)
        if t == 'S':
            assert a == b
            I.append(a); O.append(a)
        else:
            assert a < b and t in 'LRCU'
            if t == 'L': I.append(a); O.append(b)
            if t == 'R': I.append(b); O.append(a)
            if t == 'C': I.extend([a, b])
            if t == 'U': O.extend([a, b])
    assert sorted(covered) == list(range(m))
    assert sorted(I) == stubs(P)
    for a, b in P:
        join(a, b)
    groups = {root(i): [] for i in range(m)}
    for i in O:
        groups[root(i)].append(i)
    assert all(len(v) == 2 for v in groups.values()), (m, P, intervals, groups)
    return norm(groups.values())


def signs(H):
    return sum(1 if i % 2 == 0 else -1 for i in H)


def holes(m, P):
    return sorted(set(range(m)) - set(stubs(P)))


def singletons(m, intervals):
    covered = {i for a,b,_ in intervals for i in range(a,b+1)}
    return sorted(intervals + [(i,i,'S') for i in range(m) if i not in covered])


def swaps(m, P, moves):
    H = set(holes(m, P))
    # Move hole x to neighboring occupied row y by a through interval.
    used = set()
    ints = []
    for x, y in moves:
        assert x in H and y not in H and abs(x-y)==1
        assert not ({x,y} & used)
        used.update((x,y))
        ints.append((min(x,y),max(x,y),'L' if y<x else 'R'))
    result=step(m,P,singletons(m,ints))
    assert holes(m,result)==sorted((H-{x for x,_ in moves})|{y for _,y in moves})
    return result


def phase_moves(m, H, parity):
    if not H or H[0]%2 == parity: return []
    assert all(x%2 == H[0]%2 for x in H)
    if m%2==0:
        return [(x,x+1 if x%2==0 else x-1) for x in H]
    if H[0]%2==1:
        return [(x,x-1) for x in H]
    vacant=next(x for x in range(0,m,2) if x not in H)
    return [(x,x+1 if x<vacant else x-1) for x in H]


def densify(m, P):
    H=holes(m,P); h=abs(signs(H))
    stack=[]; mate={}
    for x in H:
        if stack and (x-stack[-1])%2:
            y=stack.pop(); mate[x]=y; mate[y]=x
        else: stack.append(x)
    U=stack
    assert len(U)==h
    if U:
        # choose a fixed, disjoint oscillation site for each unmatched hole
        target=1-U[0]%2
        sites=dict(phase_moves(m,U,target))
    else: sites={}
    pos={x:x for x in H}; t=0
    while any(x in mate for x in pos):
        t+=1
        assert t<=m//2
        vel={x:(1 if x<mate[x] else -1) if x in mate else
             (sites[x]-x if pos[x]==x else x-sites[x]) for x in pos}
        at={p:x for x,p in pos.items()}
        ordered=sorted(at)
        gone=set(); ints=[]
        # Split actual maximal hole runs into velocity blocks.
        runs=[]
        for p in ordered:
            if not runs or runs[-1][-1]+1!=p: runs.append([])
            runs[-1].append(p)
        for run in runs:
            a,b=run[0],run[-1]
            i=a
            if vel[at[i]]<0:
                while i<=b and vel[at[i]]<0:i+=1
                ints.append((a-1,i-1,'L'))
            while i<=b:
                j=i
                while j<=b and vel[at[j]]>0:j+=1
                assert j>i
                if j>b:
                    ints.append((i,b+1,'R')); break
                k=j
                while k<=b and vel[at[k]]<0:k+=1
                x,y=at[j-1],at[j]
                assert mate.get(x)==y and mate.get(y)==x
                gone.update((x,y)); ints.append((i,k-1,'U')); i=k
        P=step(m,P,singletons(m,ints))
        pos={x:p+vel[x] for x,p in pos.items() if x not in gone}
        assert sorted(pos.values())==holes(m,P)
    assert len(holes(m,P))==h
    return P,t


def to_phase(m,P):
    H=holes(m,P); canonical=0 if m%2==0 else 1
    moves=phase_moves(m,H,canonical)
    return (swaps(m,P,moves),1) if moves else (P,0)


def offsets(m,P):
    return tuple(x//2-i for i,x in enumerate(holes(m,P)))


def toward(m,P,target):
    phase=0 if m%2==0 else 1
    t=0
    while offsets(m,P)!=target:
        H=holes(m,P); a=offsets(m,P)
        moving={x for x,j,k in zip(H,a,target) if j<k}
        assert moving and all(j<=k for j,k in zip(a,target))
        if phase==0:
            P=swaps(m,P,[(x,x+1) for x in H]); t+=1
            P=swaps(m,P,[(x+1,x+2 if x in moving else x) for x in H]);t+=1
        else:
            mid=[x+1 if x in moving else x-1 for x in H]
            P=swaps(m,P,list(zip(H,mid)));t+=1
            P=swaps(m,P,[(x,x+1) for x in mid]);t+=1
    return P,t


def reconnect(m,P,j):
    S=stubs(P); a,b=S[j:j+2]
    assert (a,b) not in P
    H=holes(m,P)
    assert S[0]==0 and S[-1]==m-1 and all(y-x>1 for x,y in zip(H,H[1:]))
    ints=[(a,b,'C')]
    for x in H:
        if x<a: ints.append((x-1,x,'L'))
        if x>b: ints.append((x,x+1,'R'))
    first=singletons(m,ints)
    second=[(x,y,{'C':'U','L':'R','R':'L','S':'S'}[t]) for x,y,t in first]
    P1=step(m,P,first)
    P2=step(m,P1,second)
    assert stubs(P2)==S
    return P2


def components(P,Q):
    adj={i:[] for i in stubs(P)}
    for a,b in P+Q:
        adj[a].append(b);adj[b].append(a)
    C={}; k=0
    for x in adj:
        if x in C:continue
        k+=1;todo=[x];C[x]=k
        while todo:
            for y in adj[todo.pop()]:
                if y not in C:C[y]=k;todo.append(y)
    return C,k


def merge(m,P,Q):
    assert stubs(P)==stubs(Q)
    steps=0
    while True:
        C,k=components(P,Q)
        if k==1:return P,steps
        S=stubs(P)
        j=next(j for j,(a,b) in enumerate(zip(S,S[1:])) if C[a]!=C[b])
        P=reconnect(m,P,j);steps+=2
        assert components(P,Q)[1]==k-1


@lru_cache(None)
def matchings(S):
    if not S:return ((),)
    return tuple(norm(((S[0],S[j]),)+P+Q) for j in range(1,len(S),2)
                 for P in matchings(S[1:j]) for Q in matchings(S[j+1:]))


def verify():
    nocc=nroute=nmerge=0
    for m in range(3,15):
        if m%4==0:continue
        r=m//2
        phases={}
        for k in range(2,m+1,2):
            for S in combinations(range(m),k):
                P=adjacent(S);h=abs(signs(holes(m,P)))
                if h>(r if m%2 else r-1):continue
                P1,t=densify(m,P);P2,u=to_phase(m,P1)
                assert t<=r and len(holes(m,P2))==h
                nocc+=1
                phases.setdefault(h,{})[offsets(m,P2)]=P2
        # All dense occupancy pairs for widths through 12, and all phase pairs
        # at higher widths (still modest size); use the exact common-target bound.
        for h,ps in phases.items():
            if h==0:continue
            for a,P in ps.items():
                for b,Q in ps.items():
                    c=tuple(max(x,y,0 if m%2 else 1) for x,y in zip(a,b))
                    # Route replay all pairs <=10; at larger widths verify scalar
                    # inequality exhaustively and replay the extremal pairs.
                    d=sum(max((z-x for x,z in zip(v,c)),default=0) for v in (a,b))
                    assert d<=r-h+(m%2==0)
                    if m<=10 or d==r-h+(m%2==0):
                        P3,t=toward(m,P,c);Q3,u=toward(m,Q,c)
                        assert stubs(P3)==stubs(Q3) and t+u==2*d
                        assert stubs(P3)[0]==0 and stubs(P3)[-1]==m-1
                    nroute+=1
        # All noncrossing pairings on representative dense occupancy per h.
        if m<=10:
            for h,ps in phases.items():
                a=tuple([r-h]*h);P=ps[a];S=tuple(stubs(P))
                assert S[0]==0 and S[-1]==m-1
                for P in matchings(S):
                    for Q in matchings(S):
                        R,t=merge(m,P,Q);assert t<=len(S)-2
                        nmerge+=1
        for h in phases:
            if h==0:
                D=4*r+4
            else:
                s=(m-h)//2
                D=2*r+2+2*(r-h+(m%2==0))+2*(s-1)+4
            assert D<=3*m-(m%2)
    print(f'PASS {nocc} occupancies, {nroute} common-target pairs, {nmerge} literal pairing mergers')

if __name__=='__main__':verify()

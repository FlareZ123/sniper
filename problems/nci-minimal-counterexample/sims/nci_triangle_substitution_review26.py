#!/usr/bin/env python3
"""Independent exact check of Agent70's 98-element witness and Director's finite tail.
The structural substitution-closure bound in the accompanying proof is analytic.
"""
from itertools import combinations

V=frozenset(range(18))
groups=[frozenset(range(6*i,6*i+6)) for i in range(3)]
blocks=[];marks={}
for i in range(3):
    g=sorted(groups[i]);h=sorted(groups[(i+1)%3]);a,b,*R=h
    for u,T in zip(g,combinations(R,2)):
        for M in ({a,*T},{b,*set(R).difference(T)}):
            X=frozenset({u,*M});assert X not in marks
            marks[X]=(u,frozenset(M));blocks.append(X)
pairs={frozenset(e) for C in groups for e in combinations(sorted(C),2) if e!=tuple(sorted(C)[:2])}
F={frozenset(),V,*map(lambda x:frozenset((x,)),V),*pairs,*blocks}
assert len(F)==98
assert all(A&B in F for A in F for B in F)
mu={}
for A in sorted(F,key=lambda X:(len(X),tuple(sorted(X)))):
    mu[A]=1 if not A else -sum(v for C,v in mu.items() if C<A)
assert {A for A in F if mu[A]==0}==set(blocks) and mu[V]==-25
proper=F-{frozenset(),V}
leaf={A:frozenset(C for C in proper if A<=C) for A in F if A and mu[A]}
for X,(u,M) in marks.items():
    assert {e for e in pairs if e<=X}=={frozenset(e) for e in combinations(M,2)}
    def inv(S):
        return sum(frozenset((x,)) in S for x in M)-(frozenset((u,)) in S)-sum(e in S for e in pairs if e<=M)+(X in S)
    assert all(inv(S)==0 for S in leaf.values())
    assert all(sum(1 for Y in blocks if {u,x}<=Y)==1 for x in M)
ops=0
def change(S,L,sgn):
    global ops
    ops+=1
    if sgn==1:
        assert S.isdisjoint(L);return S|L
    assert L<=S;return S-L

def evalword(g,word):
    S=frozenset()
    for sign,inds in word:
        A=frozenset(g[i] for i in inds)
        S=change(S,leaf[A],sign)
    return S

parts=[]
for C in groups:
    g=sorted(C)
    U=evalword(g,[(1,[0]),(-1,[0,2]),(1,[2,3]),(-1,[0,3])])
    W=evalword(g,[(1,[1]),(-1,[1,2]),(1,[2,4]),(-1,[1,4]),(1,[2,5]),(1,[3,4])])
    S=change(U,W,1)
    for s,inds in [(-1,[0,4]),(-1,[1,3]),(1,[3,5]),(1,[4,5]),(-1,[0,5]),(-1,[1,5])]:
        S=change(S,leaf[frozenset(g[i] for i in inds)],s)
    for i in range(2,6):
        R=evalword(g,[(1,[i])]+[(-1,[i,j]) for j in range(2,6) if j!=i]);S=change(S,R,1)
    expected={frozenset((x,)) for x in C}|{e for e in pairs if e<=C}|{X for X,(u,M) in marks.items() if u in C}
    assert S==expected;parts.append(S)
S=frozenset()
for R in parts:S=change(S,R,1)
assert S==proper
assert leaf[V]==frozenset()
P={tuple(sorted((tuple(T),tuple(sorted(set(range(6))-set(T)))))) for T in combinations(range(6),3)}
assert len(P)==10
sep={e:{p for p in P if not any(set(e)<=set(T) for T in p)} for e in combinations(range(6),2)}
assert all(len(a)==6 for a in sep.values())
assert max(len(sep[e]&sep[f]) for e,f in combinations(sep,2))==4

def partitions(n,lo=3):
    if n==0:yield ()
    for k in range(lo,n+1):
        for p in partitions(n-k,k):yield (k,*p)
S={m:min(sum(k*(k-2) for k in p) for p in partitions(m) if len(p)>=2) for m in range(6,12)}
E={m:(6*S[m]+m-3)//(m-2) for m in S};E[6]=14
assert S=={6:6,7:11,8:16,9:9,10:14,11:19}
assert E=={6:14,7:14,8:16,9:8,10:11,11:13}
finite={n:min(sum(E[x] for x in (a,b,c)) for a in E for b in E for c in E if a+b+c==n) for n in range(18,24)}
assert list(finite.values())==[42,42,42,36,36,36]
D={(u,x) for u,M in marks.values() for x in M}
owner={(u,x):M for u,M in marks.values() for x in M}
H={(u,x,v) for u,x in D for v in V if (x,v) in D and (v,u) in D}
assert H and all((u,y,v) in H for u,x,v in H for y in owner[u,x])
print('PASS: 98 vertices, exact Mobius recurrence,',ops,'guarded bottom-suppressed operations,',len(H)//3,'directed triangles; Director finite bounds',finite)

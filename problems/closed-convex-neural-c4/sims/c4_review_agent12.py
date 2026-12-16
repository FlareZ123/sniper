"""Independent Agent12 audit: Liu 6.1 author proof afc19628... .
Uses set-based labels, queue closure, and direct link homology/collapse."""
from itertools import combinations
from collections import deque, Counter
W = lambda s: frozenset(map(int,s))
B = frozenset(map(W,['2345','123','134','145','13','14','23','34','45','3','4','']))
O = tuple(map(W,['1','2','12','24','234','5','15','25','35','235','245','345']))
S = frozenset(range(1,6))
def power(s):
    s=sorted(s)
    return [frozenset(c) for k in range(len(s)+1) for c in combinations(s,k)]
maxima=[w for w in B if not any(w<v for v in B)]
faces=frozenset(w for v in maxima for w in power(v))
assert faces==B|set(O)
def collapse(K):
    K=set(K)
    while len(K)>2:
        facets=[s for s in K if not any(s<t for t in K)]
        found=False
        for f in facets:
            for i in f:
                r=f-{i}
                if r and sum(r<=t for t in facets)==1:
                    K.remove(r); K.remove(f); found=True; break
            if found: break
        if not found: return False
    return len(K)==2 and frozenset() in K
def rank(cols):
    piv={}
    for col in cols:
        while col:
            h=col.bit_length()-1
            if h in piv: col ^= piv[h]
            else: piv[h]=col; break
    return len(piv)
def betti(K):
    levels=[[s for s in K if len(s)==d] for d in range(7)]
    boundary=[0]
    for d in range(1,7):
        ind={s:i for i,s in enumerate(levels[d-1])}
        boundary.append(rank([sum(1<<ind[s-{x}] for x in s) for s in levels[d]]))
    return tuple(len(levels[d])-boundary[d]-boundary[d+1] for d in range(6))
for w in faces-{W('')}:
    link={v-w for v in faces if w<=v}
    if w in O: assert collapse(link),(w,link)
    else: assert any(betti(link)),(w,link)
def refl(C):
    perm={1:1,2:5,3:4,4:3,5:2}
    return frozenset(frozenset(perm[i] for i in w) for w in C)
def left(C):
    a=lambda s: W(s) in C
    return not a('2') and ((a('24') and a('25') and not a('235') and not a('245')) or
      (a('24') and a('235') and not a('245')) or
      (a('12') and a('24') and not a('245')) or
      (a('12') and a('25') and not a('235') and not a('245')))
def negative(C):
    a=lambda s: W(s) in C
    if any(a(s) for s in ('1','234','345')): return False
    return ((a('25') and not any(a(s) for s in ('2','5','235','245'))) or left(C) or left(refl(C)))
def maskcode(m):
    return B|frozenset(w for j,w in enumerate(O) if m&(1<<j))
seeds=[(0,[(0,0),(0,1),(1,1),(2,0)],(0,4),0),
 (4,[(0,1),(0,2),(2,1),(3,0)],(0,6),4),
 (8,[(0,-1),(0,1),(1,7),(2,0)],(0,4),0),
 (68,[(0,1),(0,2),(2,2),(3,1)],(0,7),68),
 (72,[(0,-1),(0,1),(1,7),(2,1)],(0,5),64),
 (130,[(8,8),(0,1),(1,1),(2,-1)],(0,4),0),
 (134,[(8,8),(0,1),(1,1),(2,-1)],(21,4),0),
 (264,[(1,-1),(0,2),(2,7),(0,-1)],(1,16),0)]
def support(shape,k):
    start,n=shape
    angle=(k-2*start)%32
    return angle in (0,16) if n==-1 else angle<=2*n
initial=set()
for m,shapes,(start,end),lift in seeds:
    arc_length=(end-start)%32
    assert 0<arc_length<16
    labels={k:frozenset(i for i,shape in zip(range(2,6),shapes) if support(shape,k)) for k in range(32)}
    arc=[k for k in range(32) if (k-start)%32<=arc_length]
    C=frozenset([W(''),W('2345')]+list(labels.values())+[labels[k]|{1} for k in arc])
    for j,maxw in [(2,W('123')),(6,W('145'))]:
        if lift&(1<<j):
            assert any(k%2 and labels[k]|{1}==maxw for k in arc)
            C=C|{O[j]}
    assert C==maskcode(m),(m,C^maskcode(m))
    initial.update([C,refl(C)])
resfaces=faces-{W(s) for s in ('1','234','345','235','245')}
seen=set(initial); queue=deque(initial)
while queue:
    C=queue.popleft()
    for a in power(S):
        P=C|frozenset(w&a for w in C)
        candidates=[P]
        if a in faces: candidates.append(P|{a})
        for D in candidates:
            if D<=resfaces and D not in seen:
                seen.add(D);queue.append(D)
counts=Counter(); expected=set()
for m in range(4096):
    C=maskcode(m)
    family=('easy' if any(W(s) in C for s in ('1','234','345')) else
            'cross' if any(W(s) in C for s in ('235','245')) else 'residual')
    bad=negative(C)
    counts[family,bad]+=1
    if family=='residual' and not bad: expected.add(C)
    if family=='cross':
        a=lambda s: W(s) in C
        assert bad==((a('24') and not a('245') and not a('2')) or
                     (a('35') and not a('235') and not a('5')))
assert seen==expected,(len(seen),len(expected),len(seen^expected))
assert counts==Counter({('easy',False):3584,('cross',False):320,('cross',True):64,('residual',False):73,('residual',True):55})
print('PASS: all nonempty links; 8 angular seeds; independent BFS; all 4096 masks')
print(sorted(counts.items()))
print('Total:',sum(n for (f,b),n in counts.items() if not b),'closed convex,',sum(n for (f,b),n in counts.items() if b),'nonclosed')

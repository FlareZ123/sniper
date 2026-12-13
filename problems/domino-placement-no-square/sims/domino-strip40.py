"""Finite transition certificate for the unbounded strip lemma (original rules).
No square-bound or path-length cutoff is used in the closure computation.
The cap is justified by the period-insertion argument in the proof.
"""
from collections import deque, Counter
from functools import lru_cache

D = {'D':(1,0), 'U':(-1,0), 'R':(0,1), 'L':(0,-1)}
INV = {v:k for k,v in D.items()}
A = ('DL','LD','RD','DR')
B = ('DL','LD','LU','UL')
C = ('UR','RU','RD','DR')
CYCLE = {'B':B,'C':C,'A':()}
CAP, TAIL = 12, 8

def add(p,q): return (p[0]+q[0],p[1]+q[1])
def step(p,d): return add(p,D[d])
def neighbors(p): return [add(p,d) for d in D.values()]
def direction(x,y): return INV[(y[0]-x[0],y[1]-x[1])]
def corners(x): return [(x[0]+i,x[1]+j) for i in (-1,0) for j in (-1,0)]
def cells(p): return {add(p,(i,j)) for i in (0,1) for j in (0,1)}

def completed(S,x,y):
    # x,y are distinct unoccupied adjacent cells; hence any such full block is new.
    return frozenset(p for p in corners(x)+corners(y) if cells(p)<=S|{x,y})

def legal_moves(S,h,P,hor):
    raw=[]
    for x in neighbors(h):
        if x in S: continue
        for y in neighbors(x):
            if y in S: continue
            N=completed(S,x,y)
            if P and any(not any(p[0]!=q[0] and p[1]!=q[1] for q in P) for p in N): continue
            newhor=(x[0]==y[0])
            if not N and newhor==hor: continue
            raw.append((x,y,N,newhor))
    return [m for m in raw if m[2]] or raw

def local_good(S,h):
    # In the infinite residual graph (all unoccupied cells, plus h), every
    # unoccupied vertex of degree <=1 must neighbor S. Count all such cells.
    leaf=0
    for v in {v for u in S for v in neighbors(u) if v not in S}:
        deg=sum(w not in S or w==h for w in neighbors(v))
        if deg==0: return False
        if deg==1:
            if (v[0]+v[1]-h[0]-h[1])%2: return False
            leaf+=1
            if leaf>1: return False
    return True

def raw_state(word):
    S={(0,0),(0,1)}; h=(0,1); P=frozenset(); hor=True
    for pair in word:
        x=step(h,pair[0]);y=step(x,pair[1]);
        assert x not in S and y not in S and x!=y, ('repeat',word)
        N=completed(S,x,y);S.update((x,y));h=y;P=N or P;hor=x[0]==y[0]
    return S,h,P,hor

def factor(word):
    a=b=0
    while word[:4]==A: a+=1;word=word[4:]
    typ='A'
    for name in ('B','C'):
        cycle=CYCLE[name]
        if word[:4]==cycle:
            typ=name
            while word[:4]==cycle: b+=1;word=word[4:]
            break
    return a,typ,b,word

def capped(word):
    a,typ,b,tail=factor(word)
    assert len(tail)<=TAIL, ('tail too long',a,typ,b,tail)
    return min(a,CAP),typ,min(b,CAP),tail

def expand(state):
    a,typ,b,tail=state
    return A*a+CYCLE[typ]*b+tail

def box(S):
    return (max(r for r,c in S)-min(r for r,c in S)+1,max(c for r,c in S)-min(c for r,c in S)+1)

# Verify no low-degree cells in the doubly infinite periodic portions.
PATS = [({0,1},{-1,0,1},{-1,0},{0}),
        ({0,1},{1},{1,2},{0,1,2}),
        ({0,-1},{-1},{-1,-2},{0,-1,-2})]
for pat in PATS:
    def occupied(u,v):return v in pat[u%4]
    for u in range(4):
        for v in range(-3,4):
            if not occupied(u,v):
                assert sum(not occupied(x,y) for x,y in neighbors((u,v)))>=2

# Explore the abstract finite transition graph. Each representative has a
# concrete integer-lattice state, not a board-truncated approximation.
start=capped(('DL',)); seen={start}; todo=deque([start]); edges=0
while todo:
    node=todo.popleft();word=expand(node)
    assert capped(word)==node
    S,h,P,hor=raw_state(word)
    assert local_good(S,h), node
    for x,y,N,newhor in legal_moves(S,h,P,hor):
        if not local_good(S|{x,y},y):continue
        pair=direction(h,x)+direction(x,y)
        nxt=capped(word+(pair,));edges+=1
        if nxt not in seen:seen.add(nxt);todo.append(nxt)
print('CLOSED',len(seen),'states',edges,'edges','max tail',max(len(s[3]) for s in seen))
print('types',dict(sorted(Counter(s[1] for s in seen).items())))
# A 4x4 can use no complete cycle in either direction (each spans 5 cells).
# With t=8 its normalized word has seven pairs. All such words are uncapped.
small=[s for s in seen if s[0]==s[2]==0 and len(s[3])==7]
assert small
for s in sorted(small):
    S,*_=raw_state(expand(s)); dims=box(S)
    print('side4 case',' '.join(s[3]),dims)
    assert dims!=(4,4)
print('No exact 4x4; all larger even sides excluded by the strip bound.')

#!/usr/bin/env python3
"""Independent exact check for Liu 6.1 (Agent26). Standard library only.
Uses face-link homology/collapse and integer oriented determinants rather than
an angular-cell membership table. No author or first-reviewer code imported.
"""
from collections import Counter, deque
from functools import lru_cache


def word(s):
    return sum(1 << (int(x)-1) for x in s)


def subs(x):
    y=x
    while True:
        yield y
        if y == 0: break
        y=(y-1)&x


MAX=tuple(map(word,('2345','123','134','145')))
BASE=frozenset(map(word,('2345','123','134','145','13','14','23','34','45','3','4','')))
OPTION=tuple(map(word,('1','2','12','24','234','5','15','25','35','235','245','345')))
DELTA=frozenset(x for f in MAX for x in subs(f))
assert DELTA==BASE|set(OPTION) and len(DELTA)==24


def rank2(cols):
    pivots={}
    for col in cols:
        while col:
            j=col.bit_length()-1
            if j in pivots: col^=pivots[j]
            else: pivots[j]=col;break
    return len(pivots)


def reduced_betti(K):
    # Augmented chain complex, including the empty face in degree -1.
    chain={d:sorted(s for s in K if s.bit_count()==d+1) for d in range(-1,5)}
    ranks={-1:0,5:0}
    for d in range(5):
        prev={s:j for j,s in enumerate(chain[d-1])}
        cols=[sum(1<<prev[s^(1<<i)] for i in range(5) if s>>i&1) for s in chain[d]]
        ranks[d]=rank2(cols)
    return tuple(len(chain[d])-ranks[d]-ranks[d+1] for d in range(-1,5))


@lru_cache(None)
def collapses(K):
    if len(K)==2 and 0 in K: return True
    facets=[s for s in K if not any(s!=t and s&t==s for t in K)]
    for s in K-{0}:
        over=[t for t in facets if t&s==s]
        if len(over)==1 and (over[0]^s).bit_count()==1:
            if collapses(K-{s,over[0]}): return True
    return False


def reflect(w):
    # 1 fixed; 2<->5; 3<->4.
    return sum(1<<j for i,j in enumerate((0,4,3,2,1)) if w>>i&1)


def negative(C):
    if any(word(w) in C for w in ('1','234','345')): return False
    p=lambda w: word(w) in C
    if p('25') and not any(p(w) for w in ('2','5','235','245')):return True
    def left(D):
        q=lambda w:word(w) in D
        return not q('2') and (
            (q('24') and q('25') and not q('235') and not q('245')) or
            (q('24') and q('235') and not q('245')) or
            (q('12') and q('24') and not q('245')) or
            (q('12') and q('25') and not q('235') and not q('245')))
    return left(C) or left(frozenset(map(reflect,C)))


def code(mask):
    return BASE|frozenset(w for j,w in enumerate(OPTION) if mask>>j&1)


def mask(C):
    assert BASE<=C<=DELTA
    return sum(1<<j for j,w in enumerate(OPTION) if w in C)


# Eight strictly ordered rational directions and their exact antipodes.
rays=((1,0),(2,1),(1,1),(1,2),(0,1),(-1,2),(-1,1),(-2,1))
rays=rays+tuple((-x,-y) for x,y in rays)
cells=tuple(v for j,u in enumerate(rays) for v in (u,(u[0]+rays[(j+1)%16][0],u[1]+rays[(j+1)%16][1])))

def cross(u,v):return u[0]*v[1]-u[1]*v[0]
def dot(u,v):return u[0]*v[0]+u[1]*v[1]

def sector(a,b,p):
    if cross(a,b)==0 and dot(a,b)>0:
        return cross(a,p)==0 and dot(a,p)>0
    return cross(a,p)>=0 and cross(p,b)>=0

def inside(shape,p):
    s,l=shape
    return cross(rays[s],p)==0 if l==-1 else sector(rays[s],rays[(s+l)%16],p)

# Data transcribed from the eight displayed constructions, not the checker.
SEEDS=(
 (0,((0,0),(0,1),(1,1),(2,0)),(0,4),()),
 (4,((0,1),(0,2),(2,1),(3,0)),(0,6),('12',)),
 (8,((0,-1),(0,1),(1,7),(2,0)),(0,4),()),
 (68,((0,1),(0,2),(2,2),(3,1)),(0,7),('12','15')),
 (72,((0,-1),(0,1),(1,7),(2,1)),(0,5),('15',)),
 (130,((8,8),(0,1),(1,1),(2,-1)),(0,4),()),
 (134,((8,8),(0,1),(1,1),(2,-1)),(21,4),()),
 (264,((1,-1),(0,2),(2,7),(0,-1)),(1,16),()),
)


def seed(row):
    expected,shapes,(s,e),lifts=row
    assert (e-s)%32<16
    labels=[sum(1<<(j+1) for j,a in enumerate(shapes) if inside(a,p)) for p in cells]
    arc=[i for i,p in enumerate(cells) if sector(cells[s],cells[e],p)]
    C=frozenset([0,word('2345'),*labels,*(labels[i]|1 for i in arc)])
    for w in lifts:
        w=word(w)
        top=word('123') if w==word('12') else word('145')
        assert any(i%2==1 and labels[i]|1==top for i in arc)
        C=C|{w}
    assert mask(C)==expected,(expected,mask(C))
    return C


def main():
    mand={0}; opt=set(); certs=[]
    for s in sorted(DELTA-{0}):
        K=frozenset(t for t in DELTA if not t&s and (t|s) in DELTA)
        b=reduced_betti(K)
        if any(b):mand.add(s);certs.append((s,b))
        else:
            assert collapses(K),(s,K,b)
            opt.add(s)
    assert mand==BASE and opt==set(OPTION)
    print('Local links:',len(mand)-1,'mandatory nonempty,',len(opt),'collapsible optional')
    residual=frozenset(code(m) for m in range(4096) if not m&((1<<0)|(1<<4)|(1<<11)|(1<<9)|(1<<10)))
    starts=set()
    for row in SEEDS:
        C=seed(row);starts.add(C);starts.add(frozenset(map(reflect,C)))
    assert starts<=residual
    seen=set(starts);Q=deque(starts);edges=0
    while Q:
        C=Q.popleft()
        for A in range(32):
            P=C|frozenset(w&A for w in C)
            successors=[P]
            if A in DELTA:successors.append(P|{A})
            for S in successors:
                edges+=1
                if S in residual and S not in seen:seen.add(S);Q.append(S)
    neg=frozenset(C for C in residual if negative(C))
    assert seen.isdisjoint(neg) and seen|neg==residual
    assert len(seen)==73 and len(neg)==55
    categories=Counter()
    for m in range(4096):
        C=code(m)
        category='easy' if any(word(w) in C for w in ('1','234','345')) else 'cross' if any(word(w) in C for w in ('235','245')) else 'angular'
        if category=='cross':
            p=lambda w:word(w) in C
            assert negative(C)==((p('24') and not p('245') and not p('2')) or (p('35') and not p('235') and not p('5')))
        categories[category,negative(C)]+=1
    assert categories=={('easy',False):3584,('cross',False):320,('cross',True):64,('angular',False):73,('angular',True):55}
    print('Angular seeds/reflections:',len(starts),'BFS transition checks:',edges)
    print('Counts:',sorted(categories.items()))
    print('PASS: 3977 closed, 119 obstructed; independent exact finite check')

if __name__=='__main__':main()

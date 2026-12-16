#!/usr/bin/env python3
"""Exact anchored length-two Mahonian census and positive-length certificates.

No numerical solver, external package, or floating point. Pattern masks have
bit 0 = left anchor, bit k = right anchor, and bit j = required adjacency
between selected positions j and j+1 (1 <= j < k). Ranks are zero-based.
Run with --full to replay all 1,664,388 positive-expression equalities through
length eight. The written proof and mixed-deletion theorem justify all n.
"""
from collections import Counter
from itertools import combinations, permutations, product
import argparse

NORMAL = [
    (-2,-1,0,-1,-1,1,1), (-2,-1,0,1,-1,1,1), (-2,-1,2,1,-1,1,1),
    (-1,-2,0,-1,-1,1,1), (-1,-2,0,-1,1,1,1), (-1,-2,2,-1,1,1,1),
    (-1,-1,-1,-1,-1,1,1), (-1,-1,-1,-1,1,1,1), (-1,-1,-1,1,-1,1,1),
    (-1,0,2,-1,1,1,1), (-1,1,-1,-1,1,1,1), (-1,1,1,-1,1,1,1),
    (-1,1,1,1,1,1,1), (0,-1,2,1,-1,1,1), (1,-1,-1,1,-1,1,1),
    (1,-1,1,1,-1,1,1), (1,-1,1,1,1,1,1), (1,1,1,1,1,1,1)]
LOWER_TYPES = (0,1,2,3,4,5,6,7,8,9,13)


def pair_type(n,i,j):
    if i == 0:
        return 2 if j+1 == n else 0 if j == 1 else 3
    if j+1 == n:
        return 1 if i+2 == n else 4
    return 5 if j == i+1 else 6


def features(p,k=7):
    r=[0]*k
    for i,j in combinations(range(len(p)),2):
        r[pair_type(len(p),i,j)] += 1 if p[i]>p[j] else -1
    return tuple(r)


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def value(p,w,t):
    n=len(p)
    if n<=1: return 0
    if n==2: return t if p[0]>p[1] else 1-t
    z=n*(n-1)//2+dot(features(p),w)
    assert z%2==0
    return z//2


def interp3(a,b,c):
    g=b-a; h=c-a
    return (g,h,3-2*a-g-h)


def interp4(w,a,b,c):
    g,h,j=w; B=b-a; E=c-a-g; F=6-2*a-g-h-j-E-B
    return w+(E,F,B)


def interp5(w,a):
    g,h,j,e,f,b=w
    return w+(10-2*a-g-h-j-2*(e+f+b),)


def census():
    def data(n,k):
        r=[features(p,k) for p in permutations(range(n))]
        return r,Counter(map(sum,r))
    r3,h3=data(3,3);r4,h4=data(4,6);r5,h5=data(5,7)
    def test(w,r,h):
        z=Counter()
        for row in r:
            y=dot(row,w);z[y]+=1
            if z[y]>h[y]:return False
        return z==h
    p3=[w for abc in product(range(4),repeat=3) if test(w:=interp3(*abc),r3,h3)]
    p4=[w for v in p3 for abc in product(range(7),repeat=3) if test(w:=interp4(v,*abc),r4,h4)]
    p5=[w for v in p4 for a in range(11) if test(w:=interp5(v,a),r5,h5)]
    assert (len(p3),len(p4),len(p5))==(24,158,36)
    assert set(p5)==set(NORMAL)|{tuple(-x for x in w) for w in NORMAL}
    print('census: 64 -> 24; 8232 -> 158; 1738 -> 36; all distinct',flush=True)


def std(v):
    return tuple(sum(b<a for b in v) for a in v)


def actual_mask(pos,n):
    k=len(pos)
    return int(pos[0]==0)+(int(pos[-1]==n-1)<<k)+sum(
        1<<j for j in range(1,k) if pos[j]==pos[j-1]+1)


def pattern_count(p,pat):
    r,m=pat;n=len(p)
    return sum((actual_mask(pos,n)&m)==m and std(tuple(p[i] for i in pos))==r
               for pos in combinations(range(n),len(r)))


def group(k,mask,i,j,sign):
    """Sum all length-k ranks whose i,j comparison has the given sign."""
    return Counter({(r,mask):1 for r in permutations(range(k))
                    if (r[i]>r[j])==(sign==1)})


def mirror_weights(w):
    g,h,j,e,f,b,a=w
    return (h,g,j,f,e,b,a)


def mirror_expr(expr):
    out=Counter()
    for (r,m),c in expr.items():
        k=len(r);rr=tuple(k-1-x for x in reversed(r))
        mm=sum(((m>>i)&1)<<(k-i) for i in range(k+1))
        out[rr,mm]+=c
    return out


def exact_two(t):
    return Counter({(((1,0) if t else (0,1)),7):1})


def positive4(w,t):
    g,h,j,e,f,b,a=w
    assert a==b==1 and e in (-1,1) and f in (-1,1)
    if h!=f:
        assert g==e
        return mirror_expr(positive4(mirror_weights(w),t))
    # Interior i,j: select predecessor of i, i, j, successor of j.
    out=group(4,(1<<1)|(1<<3),1,2,1)
    # First vs j>=3 and j<n: select first, second, j, successor of j.
    out+=group(4,1|(1<<1)|(1<<3),0,2,e)
    # i>=3 vs last: select two predecessors, i, last.
    out+=group(4,(1<<1)|(1<<2)|(1<<4),2,3,f)
    # Local triple (first,second,last), exactly one for every n>=3.
    for r in permutations(range(3)):
        c=value(r,w,t)
        if c:out[r,1|(1<<1)|(1<<3)]+=c
        assert c>=0
    return out+exact_two(t)


def positive3(w,t):
    # Normalize by reversal-complement to a first-endpoint modification.
    g,h,j,e,f,b,a=w
    assert a==b==1 and h==f==1 or a==b==1 and g==e==1
    if h!=1 or f!=1:
        return mirror_expr(positive3(mirror_weights(w),t))
    # Neither first: choose one predecessor of i.
    out=group(3,1<<1,1,2,1)
    if e==-1 and j==1:
        # Move first immediately before last: j<n, then endpoint pair.
        assert g==-1
        out+=group(3,1|(1<<2),0,1,-1)
        out+=group(3,1|(1<<1)|(1<<3),0,2,1)
    else:
        # First against positions >=3, and first against second.
        assert e==j
        out+=group(3,1|(1<<1),0,2,e)
        out+=group(3,1|(1<<1)|(1<<2),0,1,g)
    return out+exact_two(t)


def certificates():
    cs=[]
    for i,w in enumerate(NORMAL):
        for t in (0,1):
            if i==17 and t==1:
                expr=Counter({((1,0),0):1})
            elif i not in LOWER_TYPES:expr=positive3(w,t)
            else:expr=positive4(w,t)
            assert all(c>0 and isinstance(c,int) for c in expr.values())
            assert all(len(r)<4 or m for r,m in expr)
            cs.append((w,t,expr))
    print('maximum lengths among 36 normalized functions:',
          dict(sorted(Counter(max(len(r) for r,m in e) for _,_,e in cs).items())),flush=True)
    return cs


# Small exact separating functionals for length-three positive expressions.
# Words are zero-based; all have length >=3, so independent of t.
ZERO = {
  0: ((2,1,0),(3,1,2,0),(4,1,2,3,0)),
  1: ((2,1,0),(2,1,3,0),(2,1,3,4,0)),
  2: ((1,0,2),(1,0,3,2),(1,0,3,4,2)),
  3: ((2,1,0),(3,1,2,0),(4,1,2,3,0)),
  4: ((2,1,0),(3,0,2,1),(4,0,1,3,2)),
  5: ((0,2,1),(1,0,3,2),(2,0,1,4,3)),
  6: ((2,1,0),(3,1,2,0),(4,1,2,3,0)),
  7: ((2,1,0),(3,0,2,1),(4,0,1,3,2)),
  8: ((2,1,0),(2,1,3,0),(2,1,3,4,0)),
  9: ((1,0,2),(2,0,1,3),(3,0,1,2,4)),
  13: ((0,2,1),(0,2,3,1),(0,2,3,4,1))}
TERMS={i:(( -1,(3,2,1,0)),) for i in (0,1,3,4,6,7,8)}
TERMS.update({
  2: ((1,(1,0,2,3,4)),(-1,(1,0,3,2,4))),
  5: ((1,(0,1,2,4,3)),(-1,(0,2,1,4,3))),
  9: ((1,(0,2,1)),(-1,(3,0,1,2)),(-1,(1,0,4,2,3)),(1,(2,1,0,3,4)),
      (1,(2,1,0,4,3)),(-2,(3,0,2,1,4)),(-1,(3,2,0,1,4)),(1,(4,0,3,1,2))),
  13: ((1,(1,0,2)),(-1,(2,1,3,0)),(-2,(0,3,2,4,1)),(-1,(0,3,4,2,1)),
       (2,(1,0,4,3,2)),(-1,(2,1,0,4,3)),(1,(3,2,1,4,0)))})


def lower_checks():
    pats=[(r,m) for k in (2,3) for r in permutations(range(k)) for m in range(1<<(k+1))]
    assert len(pats)==112
    for i in LOWER_TYPES:
        w=NORMAL[i];z=ZERO[i];ts=TERMS[i]
        assert all(value(p,w,0)==0 for p in z)
        assert sum(c*value(p,w,0) for c,p in ts)<0
        for pat in pats:
            assert any(pattern_count(p,pat)>0 for p in z) or sum(
                c*pattern_count(p,pat) for c,p in ts)>=0,(i,pat)
    print('lower bounds:',len(LOWER_TYPES)*len(pats),'exact pattern/functional checks; all masks included',flush=True)


def full_equalities(cs):
    # Literal occurrence counts, independent of the position-partition proof.
    vocab=sorted({pat for _,_,e in cs for pat in e})
    index={p:i for i,p in enumerate(vocab)}
    certs=[[(index[p],c) for p,c in e.items()] for _,_,e in cs]
    # Precompute which required masks are met by each exact realized mask.
    lookup={}
    for k in (2,3,4):
        for r in permutations(range(k)):
            for m in range(1<<(k+1)):
                lookup[r,m]=[index[r,s] for s in range(1<<(k+1)) if (s&m)==s and (r,s) in index]
    total=0
    for n in range(1,9):
        pos=[(p,actual_mask(p,n)) for k in (2,3,4) for p in combinations(range(n),k)]
        N=n*(n-1)//2
        for p in permutations(range(n)):
            counts=[0]*len(vocab)
            for ix,m in pos:
                r=std(tuple(p[i] for i in ix))
                for j in lookup[r,m]:counts[j]+=1
            fs=features(p) if n>=3 else None
            for (w,t,_),cert in zip(cs,certs):
                lhs=(N+dot(fs,w))//2 if n>=3 else (0 if n<2 else t if p[0]>p[1] else 1-t)
                rhs=sum(c*counts[j] for j,c in cert)
                assert lhs==rhs,(n,p,w,t,lhs,rhs)
            total+=1
        print('positive equalities through n =',n,':',total*len(cs),flush=True)
    assert total==46233 and total*len(cs)==1664388


def local_bijection_check():
    # Two modified endpoints; special triple in order (last, second, first).
    for x,y,z in permutations(range(3)):
        want=(x>y)+2*(y>z)
        if min(x,y)<z<max(x,y):x,y=y,x
        assert want==(x>y)+(x>z)+(y>z)
    # Every special triple used in the block argument is itself Mahonian.
    target=Counter(sum(p[i]>p[j] for i,j in combinations(range(3),2)) for p in permutations(range(3)))
    for w in NORMAL:
        assert Counter(value(p,w,0) for p in permutations(range(3)))==target
    print('local all-length bijection cases checked',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--full',action='store_true')
    args=parser.parse_args()
    census();local_bijection_check();cs=certificates();lower_checks()
    if args.full:full_equalities(cs)

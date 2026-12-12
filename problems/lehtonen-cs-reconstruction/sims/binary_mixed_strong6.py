"""Finite certificates for the exact binary (3,2)-deck strong threshold.
No dependencies outside Python's standard library. Coordinates are zero-based.
"""
from itertools import permutations
from functools import reduce
from operator import or_, and_

P = ((0,1,2),(3,4))
SMALL7 = [((4,5,6),(0,1)),((0,2,3),(5,6)),((0,2,5),(3,4)),
          ((0,2,5),(3,6)),((1,5,6),(0,2)),((0,2,5),(1,4)),
          ((1,4,5),(2,3)),((0,1,3),(2,6)),((1,3,4),(0,2)),
          ((1,4,6),(0,5)),((3,4,5),(0,1))]
TYPES = [(1,0),(0,2),(2,1),(1,2),(2,0),(2,3)]
Q8 = [[((0,1,2),(5,6)),((3,4,5),(6,7))],
      [((3,4,6),(0,1)),((0,1,2),(6,7)),((5,6,7),(0,3))],
      [((5,6,7),(0,3)),((0,3,6),(5,7)),((3,4,5),(0,1)),((3,4,6),(0,1)),((0,1,6),(5,7))],
      [((3,4,6),(0,1)),((0,1,2),(6,7))],
      [((0,1,2),(5,6)),((0,1,2),(6,7))],
      [((0,1,2),(5,7)),((5,6,7),(0,1)),((3,4,7),(0,1))]]
Q9 = [[((0,1,2),(5,6))],
      [((0,1,2),(5,6)),((3,4,6),(0,1))],
      [((3,4,6),(0,1))],
      [((3,4,6),(0,1)),((0,1,2),(6,7))],
      [((0,1,2),(5,6)),((0,1,2),(6,7)),((6,7,8),(0,1))],
      [((0,1,2),(5,7)),((0,1,2),(6,7))]]
Q10 = [[((0,1,2),(5,6))], [((0,1,2),(6,7))], [((3,4,6),(0,1))],
       [((3,4,6),(0,1)),((0,1,2),(6,7))],
       [((0,1,2),(6,7))], [((5,6,7),(0,1))]]

def blocks(n,p):
    T,R = p
    assert len(set(T)) == 3 and len(set(R)) == 2 and not set(T)&set(R)
    assert all(0 <= i < n for i in T+R)
    return [T,R]+[(i,) for i in range(n) if i not in T and i not in R]

def card(n,p):
    B = blocks(n,p)
    masks = [sum(1<<i for i in b) for b in B]
    words = [sum(x for i,x in enumerate(masks) if s>>i&1) for s in range(1<<len(B))]
    d = sum(1<<w for w in words)
    counts = [[s.bit_count()+2*(s>>a&1)+(s>>b&1) for s in range(len(words))]
              for a,b in permutations(range(len(B)),2)]
    return d, [tuple(sum(1<<w for w,c in zip(words,cs) if c==k) for k in range(n+1)) for cs in counts]

def options(code, masks):
    return {reduce(or_,(m for k,m in enumerate(ms) if code>>k&1),0) for ms in masks}

def check7():
    cards=[card(7,p) for p in [P]+SMALL7]
    cases=0; max_sweeps=0
    for f in range(0,1<<8,2):
        ds=[(d,options(f,ms)) for d,ms in cards]
        d0,ms0=cards[0]
        correct=next(iter(options(f,ms0[:1])))
        for x in ds[0][1]-{correct}:
            cases+=1
            one,zero=x,d0^x
            rounds=0
            while True:
                rounds+=1
                old=(one,zero); bad=False
                for d,os in ds[1:]:
                    valid=[o for o in os if not(o&zero or (d^o)&one)]
                    if not valid:
                        bad=True;break
                    one|=reduce(and_,valid,d)
                    zero|=reduce(and_,(d^o for o in valid),d)
                if bad: break
                assert (one,zero)!=old, (f,x,'unresolved')
            max_sweeps=max(max_sweeps,rounds)
    assert cases==1228
    print('arity 7:',cases,'discrepant initial cards excluded by',len(SMALL7),'additional cards; max sweeps',max_sweeps)

def profile(n,m,q):
    a,b=blocks(n,P),blocks(n,q)
    parent=list(range(n))
    def root(i):
        while parent[i]!=i:i=parent[i]
        return i
    for block in a+b:
        for i in block[1:]:parent[root(i)]=root(block[0])
    groups={root(i):[0,0] for i in range(n)}
    for i,block in enumerate(a):groups[root(block[0])][0]+=1+2*(i==m[0])+(i==m[1])
    for block in b:groups[root(block[0])][1]+=1
    return tuple(sorted(map(tuple,groups.values())))

def possible_pairs(base):
    for i in range(len(base)):
        for j in range(len(base)):
            if i==j and base[i][1]<2:continue
            yield [(a,b+2*(l==i)+(l==j)) for l,(a,b) in enumerate(base)]

def subset_pairs(pairs):
    out={(0,0)}
    for a,b in pairs:out|={(x+a,y+b) for x,y in out}
    return out

def eqs(n,pairs):
    N=1<<n; universe=(1<<N)-1
    ones=[0]+[universe//((1<<(1<<i))+1)*(1<<i) for i in range(n)]
    return reduce(and_,(universe^(ones[x]^ones[y]) for x,y in subset_pairs(pairs)),universe)

def check_star(n,qs):
    universe=(1<<(1<<n))-1
    for m,ql in zip(TYPES,qs):
        p=[(len(block),1+2*(i==m[0])+(i==m[1])) for i,block in enumerate(blocks(n,P))]
        remain=universe^eqs(n,p)
        for q in ql:
            base=profile(n,m,q)
            if n==10:assert base.count((1,1))>=2, (m,q,base)
            allowed=reduce(or_,(eqs(n,p) for p in possible_pairs(base)),0)
            remain&=allowed
        assert not remain,(n,m,remain.bit_count())
    print('arity',n,': six mark types excluded;',sum(map(len,qs)),'overlap certificates')

if __name__=='__main__':
    check7()
    for n,qs in [(8,Q8),(9,Q9),(10,Q10)]:check_star(n,qs)

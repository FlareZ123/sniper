"""Seeded finite tests of the first-gap structure. Not an exhaustive proof."""
import itertools, random

def ud(C):
    C=set(C)
    q={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    seen=set()
    while q:
        x=q.pop()
        if not x:return False
        if x in seen:continue
        seen.add(x)
        for c in C:
            if c.startswith(x):q.add(c[len(x):])
            if x.startswith(c):q.add(x[len(c):])
    return True

def factor(C, s):
    P={w[:i] for w in C for i in range(len(w))}
    Q=P.copy()
    for c in s:
        nxt=set()
        for x in Q:
            y=x+c
            if y in P:nxt.add(y)
            if y in C:nxt.add('')
        Q=nxt
        if not Q:return False
    return bool(Q)

def check(C,d):
    D={w for w in C if w.count('b')==1}
    h=0
    while sum(w.count('a')==h for w in D)==1:h+=1
    assert h>=1 and not any(w.count('a')==h for w in D)
    L={i for i in range(h) if 'a'*i+'b' in D}
    R={i for i in range(h) if 'b'+'a'*i in D}
    pairs=[(l,r) for l in L for r in R if l+r==h]
    assert len(pairs)<=1
    T=[w for w in C if w not in D or w.count('a')>=h]
    assert all(w.count('a')>=h for w in T)
    boundary=[w for w in T if w.count('a')==h]
    assert len(boundary)<=1
    if pairs:
        l,r=pairs[0]
        expected='a'*l+'b'+'a'*r
        gaps=[l,r]
    else:
        expected='a'*h
        gaps=[h]
    if boundary:assert boundary[0].strip('b')==expected
    else:
        gaps=[0]*(d+1)+gaps+[0]*(d+1)
        pattern='b'+''.join('a'*x+'b' for x in gaps)
        assert not factor(C,pattern), (C,h,pattern)
    return h,len(boundary),bool(pairs)

def main():
    rng=random.Random(591203)
    totals=[0,0,0,0]
    for d in (2,3,4):
        pool=[''.join(w) for k in range(1,9) for w in itertools.product('ab',repeat=k) if w.count('b')<=d and w!=('b',)]
        for t in range(4000):
            C={'b'}
            rng.shuffle(pool)
            if t%2==0:
                for i in range(1,rng.randint(1,5)):
                    w='a'*i+'b' if rng.randrange(2) else 'b'+'a'*i
                    if ud(C|{w}):C.add(w)
            for w in pool[:rng.randint(5,35)]:
                if ud(C|{w}):C.add(w)
            h,z,r=check(C,d)
            totals[0]+=1;totals[1]+=z;totals[2]+=r;totals[3]=max(totals[3],h)
    print('PASS: UD samples, occupied boundary, represented gap, max h =',totals)
if __name__=='__main__':main()

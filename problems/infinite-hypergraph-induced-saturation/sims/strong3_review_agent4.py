#!/usr/bin/env python3
"""Independent exact review: classify residual targets structurally and search
label assignments directly (not gadget multisets or target permutation orbits).
"""
from itertools import combinations, product

ROWS = {
    5: [(0x7,1,'023',898,'012',66), (0x1f,0,'123',1023,'012',0),
        (0x57,0,'023',0,'012',0)],
    6: [(0x7f,0,'123',262143,'012',0), (0xff,0,'123',0,'012',0),
        (0x47f,0,'345',0,'012',0), (0x4ff,0,'124',0,'012',0),
        (0x67f,0,'034',0,'012',0), (0x6af,0,'124',0,'012',0),
        (0x6bf,0,'124',0,'012',0), (0xc7f,0,'345',0,'012',0),
        (0xcff,0,'125',0,'012',0), (0xd7f,0,'034',0,'012',0),
        (0xd9f,0,'135',0,'012',0), (0xdbf,0,'135',0,'012',0),
        (0xfb6,0,'012',0,'013',0), (0xfb7,0,'125',0,'012',0),
        (0x1c7f,0,'034',229688,'012',0), (0x1ccf,0,'035',0,'012',0),
        (0x1cdf,0,'035',0,'012',0), (0x2df3,0,'014',0,'012',0),
        (0x3cf9,0,'035',0,'012',0)]}


def triples(n):
    return list(combinations(range(n),3))


def signature(n,h):
    T=triples(n); E={t for i,t in enumerate(T) if h>>i&1}
    V=set(range(n)); Z=set(); U=set()
    for p in combinations(range(n),2):
        link=[t in E for t in T if set(p)<=set(t)]
        if not any(link): Z.update(p)
        if all(link): U.update(p)
    assert not Z&U and n-min(len(Z),len(U))<4
    def defect(A,B,c):
        rows=[]
        for p in combinations(sorted(A),2):
            W={v for v in B if (tuple(sorted((*p,v))) in E)!=c}
            if W: rows.append((set(p),W))
        assert len(rows)<=1
        return rows[0] if rows else (set(),set())
    if n==5:
        if len(Z)==len(U)==2: return ('balanced',)
        P,W=defect(Z,U,False) if len(Z)==3 else defect(U,Z,True)
        return ('one-side',len(W))
    P,W=defect(Z,U,False); Q,X=defect(U,Z,True)
    if not W or not X: return ('one-side',max(len(W),len(X)))
    return ('two-side',*sorted(((len(P&X),len(X-P)),(len(Q&W),len(W-Q)))))


def check_gadget(n,h,c,r,repeat,t):
    T=triples(n); H={s:(h>>i)&1 for i,s in enumerate(T)}
    R=set(map(int,r)); D=set(range(n))-R; dindex={d:i for i,d in enumerate(sorted(D))}
    assert len(R)==3 and H[tuple(sorted(R))]==t and 0<=repeat<1<<(n*len(D))
    def g(s):
        a,b,d=sorted(s)
        if a<b<d: return H[a,b,d]^int({a,b,d}==R)
        p,w=(a,d) if a==b else (b,a)
        return (repeat>>(n*dindex[p]+w))&1
    # Precompute local constraints on a triple of class labels. -1 denotes
    # any old-exclusive vertex; no constraint solely on the old side.
    domain=range(-1,n); table={}
    for s in product(domain,repeat=3):
        if any(s.count(r)>1 for r in R): continue
        if -1 not in s: table[s]=g(s)
        elif any(v in D for v in s): table[s]=c
        else: table[s]=None
    nodes=0
    def rec(f,used):
        nonlocal nodes
        nodes+=1
        i=len(f)
        if i==n:
            # A full assignment is an obstruction iff it lies wholly in the
            # gadget or has both exclusive sides. Old-only copies are assumed
            # absent from the preexisting H-free host.
            assert -1 in f and not any(v in D for v in f), (n,hex(h),r,f)
            return
        for x in domain:
            if x in used: continue
            good=True
            for a,b in combinations(range(i),2):
                v=table[(f[a],f[b],x)]
                if v is not None and v!=H[a,b,i]: good=False; break
            if good: rec(f+[x],used|({x} if x in R else set()))
    rec([],set())
    return nodes


def ordered_paw():
    T=triples(5)
    def paw(E):
        # Cone vertex common to all four edges; on deleting it the four
        # link edges form a paw (degree multiset 1,2,2,3).
        if len(E)!=4: return False
        for v in set.intersection(*(set(e) for e in E)):
            deg=sorted(sum(w in e for e in E) for w in range(5) if w!=v)
            if deg==[1,2,2,3]: return True
        return False
    patterns=set()
    for w in product(range(2),repeat=5):
        E={s for s in T if w[s[0]]^w[s[1]]}
        assert len(E)!=4
        for s in T:
            if paw(E^{s}): patterns.add(tuple(w[i] for i in s))
    assert len(patterns)==8
    return len(patterns)


def main():
    B=[(a,b) for a in range(3) for b in range(2) if a+b]
    signatures={5:{('balanced',)}|{('one-side',a) for a in range(3)},
                6:{('one-side',a) for a in range(4)}|
                {('two-side',*sorted((a,b))) for a in B for b in B}}
    for n,rows in ROWS.items():
        got=[signature(n,row[0]) for row in rows]+([signature(5,0xf)] if n==5 else [])
        assert set(got)==signatures[n] and len(got)==len(set(got))
        nodes=sum(check_gadget(n,h,c,r,m,t) for h,c,r0,m0,r1,m1 in rows
                  for t,(r,m) in enumerate(((r0,m0),(r1,m1))))
        print(f'n={n}: {len(got)} structural signatures; {nodes} direct assignment search nodes; PASS')
    print(f'ordered paw: {ordered_paw()} prescribed binary patterns; PASS')

if __name__=='__main__': main()

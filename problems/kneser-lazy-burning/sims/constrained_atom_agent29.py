#!/usr/bin/env python3
"""Literal induced Kneser partition closure and constructive atom seeds.
No reliance on type arithmetic in the oracle. Python 3 standard library only.
"""
from itertools import combinations
from math import comb
from collections import defaultdict, deque

def subsets(xs, k):
    for c in combinations(xs, k):
        yield sum(1 << x for x in c)

def bits(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]

def intparts(k, lo=1):
    if k == 0:
        yield ()
    for a in range(lo, k+1):
        for p in intparts(k-a, a):
            yield (a,)+p

def compatible(v, atoms):
    return all(v & a in (0, a) for a in atoms)

def graph(r, k, atoms):
    full=(1 << (r*k))-1
    vertices=[v for v in subsets(range(r*k), k) if compatible(v, atoms)]
    bypoint=defaultdict(list)
    for i, v in enumerate(vertices):
        for x in bits(v):
            bypoint[x].append((i,v))
    idx={v:i for i,v in enumerate(vertices)}
    edges=[]
    def rec(rem, chosen):
        if len(chosen)==r-1:
            if rem in idx:
                edges.append(tuple(chosen+[idx[rem]]))
            return
        x=(rem & -rem).bit_length()-1
        for i,v in bypoint[x]:
            if v & rem == v:
                rec(rem^v, chosen+[i])
    rec(full, [])
    inc=[[] for _ in vertices]
    for j,e in enumerate(edges):
        for i in e:
            inc[i].append(j)
    return vertices,idx,edges,inc

def closure(g, seeds):
    vertices,idx,edges,inc=g
    burn={idx[v] for v in seeds}
    q=deque(burn)
    rem=[len(e) for e in edges]
    while q:
        v=q.popleft()
        for e in inc[v]:
            rem[e]-=1
            if rem[e]==1:
                for w in edges[e]:
                    if w not in burn:
                        burn.add(w);q.append(w)
                        break
    return {vertices[i] for i in burn}

def synchronous(g,seeds):
    vertices,idx,edges,inc=g
    burn={idx[v] for v in seeds}
    t=0
    while len(burn)<len(vertices):
        add=set()
        for e in edges:
            missing=[v for v in e if v not in burn]
            if len(missing)==1: add.add(missing[0])
        if not add: return None
        burn.update(add);t+=1
    return t

def a29_seeds(r,k,offset):
    def word(w):return sum(1 << (offset+r*i+a) for i,a in enumerate(w))
    s=[word([a]*k) for a in range(r-1)]
    for j in range(1,k):
        for a in range(r-1):
            w=[a]*k;w[j]=a+1;s.append(word(w))
    for j in range(k-1):
        s.append(sum(1 << (offset+r*i) for i in range(k) if i!=j+1) | (1 << (offset+r*j+1)))
    assert len(set(s))==r*k-1
    return s

def choose(xs,k):
    assert len(xs)>=k
    return sum(1<<x for x in xs[:k])

def seed_plan(r,k,atoms):
    W=(1<<k)-1
    U=list(range(k,r*k))
    if r>=4:
        seeds=[W]+a29_seeds(r-1,k,k)
        blocks=[W]; start=0
    elif len(atoms)==1:
        seeds=[W]+[x for x in subsets(U,k) if x < ((1<<(3*k))-1)^W^x]
        yield [W],seeds
        return
    else:
        A=atoms[0];B=W^A
        a=A.bit_count();b=B.bit_count()
        D=U[:a-1];F=U[a-1:]
        seeds=[B|choose(D,len(D))|(1<<x) for x in F]
        seeds.append(A|choose(F,b))
        for d in D[:]:
            D.remove(d)
            t=a-len(D)
            seeds.append(B|choose(D,len(D))|choose(F,t))
            F.append(d)
        assert len(seeds)==2*k+1
        blocks=[A,B];start=1
    yield blocks[:],seeds[:]
    for A in atoms[start:-1]:
        B=blocks.pop()
        assert A&B==A and A!=B
        blocks.extend([A,B^A])
        seeds.append(A|choose(U,k-A.bit_count()))
        yield blocks[:],seeds[:]
    assert blocks==list(atoms)

def run():
    ncases=nstages=nv=ne=nsplits=0
    for r,k in [(3,k) for k in range(1,6)]+[(r,k) for r in range(4,8) for k in range(1,4) if r*k<=15]:
        for sizes in intparts(k):
            atoms=[];off=0
            for a in sizes:
                atoms.append(((1<<a)-1)<<off);off+=a
            prev=None
            for blocks,seeds in seed_plan(r,k,atoms):
                g=graph(r,k,blocks)
                assert len(seeds)==len(set(seeds))
                expected=(1+comb(2*k,k)//2) if r==3 and len(blocks)==1 else (r-1)*k+len(blocks)-1
                assert len(seeds)==expected,(r,k,sizes,blocks,len(seeds),expected)
                burnt=closure(g,seeds)
                assert len(burnt)==len(g[0]),(r,k,sizes,blocks,len(burnt),len(g[0]))
                # Refined induced family: old entire closure plus only the one new source.
                if prev is not None:
                    assert closure(g,prev|{seeds[-1]})==burnt
                    assert synchronous(g,prev|{seeds[-1]})==3
                    nsplits+=1
                prev=burnt
                nstages+=1;nv+=len(g[0]);ne+=len(g[2])
            ncases+=1
    print(f'PASS {ncases} atom partitions, {nstages} stages, {nv} vertices, {ne} literal partition edges, {nsplits} exact three-round splits')
if __name__=='__main__': run()

#!/usr/bin/env python3
"""Exact finite regressions for the A95 congruence and mirror barriers."""
from itertools import permutations

def verify(rows):
    h = len(rows)
    n = 2*h-2
    assert all(len(r) == n+1 and r[0] == h-1 and r[-1] == 0
               and sorted(b-a for a,b in zip(r,r[1:])) == list(range(1-h,h-1))
               for r in rows)
    assert all(sorted(c) == list(range(h)) for c in list(zip(*rows))[1:-1])
    joints = [j*h-(h-1)+r[j] for r in rows for j in range(1,n)]
    assert sorted(joints) == list(range(1,n*(n+1)//2))
    for d in range(2,h):
        if h%d: continue
        drift = sum(b-a for r in rows for a,b in zip(r[1:-2],r[2:-1]) if (b-a)%d == 0)
        assert drift == h*(h//d-1)

def lifts(rows):
    h=len(rows); n=2*h-2; options=[]
    for r in rows:
        opts=[]
        for t,x in enumerate(r):
            if x==0: z=[v+1 for v in r[:t+1]]+[h,0]+list(r[t+1:])
            elif x==h-1: z=[v+1 for v in r[:t+1]]+[0,h-1]+list(r[t+1:])
            else: continue
            assert len(z)==n+3 and z[0]==h and z[-1]==0
            assert sorted(b-a for a,b in zip(z,z[1:]))==list(range(-h,h))
            mask=sum(1<<(j*(h+1)+v) for j,v in enumerate(z[1:-1]))
            opts.append((mask,tuple(z)))
        options.append(opts)
    order=sorted(range(h),key=lambda i:len(options[i])); chosen=[None]*h
    def dfs(depth,mask):
        if depth==h:
            miss=(h,)+tuple(next(x for x in range(h+1) if not (mask>>(j*(h+1)+x))&1) for j in range(n+1))+(0,)
            if sorted(b-a for a,b in zip(miss,miss[1:]))==list(range(-h,h)):
                result=tuple(sorted(chosen+[miss])); verify(result); yield result
            return
        i=order[depth]
        for m,z in options[i]:
            if not m&mask:
                chosen[i]=z
                yield from dfs(depth+1,mask|m)
    yield from dfs(0,0)

def mirror_matching(m):
    # Both possible L=1 edges at each odd t, after L=0 forces even t.
    adj=[[] for _ in range(m)]
    for j in range(m-1):
        adj[j].append(j)
        adj[(j+1)%m].append((j-1)%m)
    match=[-1]*m
    def visit(a,seen):
        for b in adj[a]:
            if b in seen: continue
            seen.add(b)
            if match[b]<0 or visit(match[b],seen):
                match[b]=a; return True
        return False
    return sum(visit(a,set()) for a in range(m))==m

def main():
    transitions=0
    for h in range(4,9):
        for d in range(2,h):
            if h%d: continue
            m=h//d
            for p in permutations(range(h)):
                stays=[sum(p[x]%d==r for x in range(r,h,d)) for r in range(d)]
                drift=sum(p[x]-x for x in range(h) if p[x]%d==x%d)
                assert drift <= d*sum(k*(m-k) for k in stays)
                assert drift <= d*d*(m*m//4)
                images=[{p[x]%d for x in range(r,h,d)} for r in range(d)]
                if all(len(x)==1 for x in images): assert drift==0
                transitions+=1
    for m in range(2,101):
        assert mirror_matching(m)==(m%2==0)
    level={((1,0,0),(1,1,0))}
    counts=[1]
    verify(next(iter(level)))
    for _ in range(3):
        level={a for rows in level for a in lifts(rows)}
        counts.append(len(level))
    assert counts==[1,2,4,0],counts
    # Positive h=5 affine witness from A107, and a nonlinear h=6 witness is
    # not needed for the unbounded proof. Every accepted lift is literal.
    verify(((4,3,4,1,4,4,2,4,0),(4,4,0,2,1,2,0,3,0),(4,0,1,3,3,0,3,2,0),
            (4,1,2,4,0,3,1,1,0),(4,2,3,0,2,1,4,0,0)))
    print("PASS",transitions,"permutation/modulus checks; m=2..100 mirror matchings; lift counts",counts)
if __name__=="__main__": main()

#!/usr/bin/env python3
"""Literal finite diagnostics for the terminal-edit theorem (not proof premises)."""
from itertools import combinations
from random import Random

def matching_size(rows, C):
    owner={}
    def aug(i,seen):
        for c in rows[i]:
            if c not in C or c in seen: continue
            seen.add(c)
            if c not in owner or aug(owner[c],seen):
                owner[c]=i
                return True
        return False
    return sum(aug(i,set()) for i in rows)

def minimum_seeds(rows, cols):
    masks=[sum(1<<j for j in rr) for rr in rows.values()]
    full=sum(1<<j for j in cols)
    for k in range(len(cols)+1):
        for S in combinations(cols,k):
            blue=sum(1<<j for j in S)
            while True:
                old=blue
                for r in masks:
                    white=r & ~blue
                    if white and white&(white-1)==0: blue|=white
                if blue==full: return k
                if blue==old: break
    raise AssertionError

def instance(w,p,perm,I0,Il,J,E,H):
    C=set(range(w))-Il; R=set(range(w))-J
    cols=set(range(p*w))-I0-{(p-1)*w+i for i in Il}
    rows={t*w+i:{c for c in (t*w+i,t*w+perm[t][i],(t+1)*w+i) if c in cols}
          for t in range(p-1) for i in range(w)}
    for i in R:
        rows[(p-1)*w+i]={(p-1)*w+j for j in H.get(i,set()) if j in C}|({i} if i in E else set())
    H={i:set(H.get(i,set()))&C for i in R}
    D=R-E
    h=matching_size(H,C); hd=matching_size({i:H[i] for i in D},C)
    z=w-len(I0)-len(E)+h-hd
    return rows,cols,z

def subsets(w):
    return [{i for i in range(w) if mask>>i&1} for mask in range(1<<w)]

def main():
    rng=Random(3838); ct=0
    for w,p,ncases in [(2,5,None),(3,9,180),(4,9,50)]:
        perms=[[(i+1)%w for i in range(w)] for t in range(p)]
        if w==2:
            allsub=subsets(w)
            cases=((i0,il,j,e, {r:{c for c in (r,perms[-1][r]) if hmask>>(2*r+(c!=r))&1} for r in range(w)}) for i0 in allsub for il in allsub for j in allsub for e in allsub if e.isdisjoint(i0|j) for hmask in range(1<<(2*w)))
        else:
            def rs(): return {i for i in range(w) if rng.getrandbits(1)}
            cases=[]
            for _ in range(ncases):
                i0,il,j=rs(),rs(),rs(); e=rs()-i0-j
                h={r:{c for c in (r,perms[-1][r]) if rng.getrandbits(1)} for r in range(w)}
                cases.append((i0,il,j,e,h))
        for i0,il,j,e,h in cases:
            rows,cols,z=instance(w,p,perms,i0,il,j,e,h)
            actual=minimum_seeds(rows,cols)
            assert actual==z,(w,i0,il,j,e,h,z,actual)
            ct+=1
    compositions=0
    for b in range(1,5):
        ss=subsets(b); rev={i:b-1-i for i in range(b)}
        for I in ss:
            for J in ss:
                best=max(len(X)+len(Y)-len({rev[i] for i in I}&X)-len({rev[j] for j in J}&Y) for X in ss for Y in ss)
                assert best==2*b-len(I)-len(J)
                compositions+=1
    print(f'PASS {ct} literal terminal seed optima; {compositions} multiport signatures')
if __name__=='__main__': main()

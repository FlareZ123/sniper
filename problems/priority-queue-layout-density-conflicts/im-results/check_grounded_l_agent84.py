#!/usr/bin/env python3
"""Deterministic finite diagnostics for A84's analytic manuscript.
Shape (x,r,h): distinct anchors/heights, right arm r>x, no boundary ties.
"""
from itertools import combinations, permutations, product
from random import Random
from bisect import bisect_left

def adjacent(shapes,u,v):
    x,r,h=shapes[u]; y,s,k=shapes[v]
    return (x<y<r and h<k) or (y<x<s and k<h)

def sweep(shapes,t):
    assert t>=1
    n=len(shapes)
    assert len({p[0] for p in shapes})==len({p[2] for p in shapes})==n
    blocks=[]
    born=splits=boundary=full=exact=0
    for v in sorted(range(n),key=lambda v:-shapes[v][2]):
        x,r,h=shapes[v]
        for members,seed,hits in blocks:
            covered=[u for u in members if x<shapes[u][0]<r]
            exact+=len(covered)
            if covered and len(covered)==len(members) and seed is not None:
                full+=len(covered);hits.append(v)
                if len(hits)==t:
                    assert set(seed).isdisjoint(hits)
                    assert all(adjacent(shapes,a,b) for a in seed for b in hits)
                    return (tuple(seed),tuple(hits)),None
            else:
                boundary+=len(covered)
        if not blocks:blocks.append([[],None,[]])
        j=next((j for j,b in enumerate(blocks) if x<shapes[b[0][-1]][0]),len(blocks)-1) if blocks[0][0] else 0
        members,seed,hits=blocks[j]
        members.insert(bisect_left([shapes[u][0] for u in members],x),v)
        if len(members)==t:
            assert seed is None
            blocks[j][1]=tuple(members);born+=1
        if len(members)==2*t:
            assert seed is not None
            left,right=members[:t],members[t:]
            blocks[j:j+1]=[[left,tuple(left),[]],[right,tuple(right),[]]]
            born+=2;splits+=1
        flat=[u for b in blocks for u in b[0]]
        assert len(flat)==len(set(flat))
        assert flat==sorted(flat,key=lambda u:shapes[u][0])
        assert all(len(b[0])<2*t for b in blocks)
        assert all(len(b[0])>=t for b in blocks) or len(blocks)==1
    assert exact==sum(adjacent(shapes,u,v) for u,v in combinations(range(n),2))
    assert boundary<=(4*t-2)*n
    assert born<=max(0,2*(n//t)-1)
    assert full<=(2*t-1)*(t-1)*born
    assert exact<8*t*n or not n
    return None,(exact,boundary,full,born,splits)

def pq_conflict(a,b):
    l,r,w=a;L,R,W=b
    return (r<R and L<r and w>W) or (R<r and l<R and W>w)

def pq_shapes(edges):
    n=len(edges);M=2*n+3
    arank={v:j+1 for j,v in enumerate(sorted(range(n),key=lambda v:(edges[v][1],edges[v][2],v)))}
    hrank={v:j+1 for j,v in enumerate(sorted(range(n),key=lambda v:(edges[v][2],edges[v][1],v)))}
    return [(-M*r-arank[i],-M*l-n-1,hrank[i]) for i,(l,r,w) in enumerate(edges)]

def theta(m):
    return [(0,4*m+2,1),(4*(m+1),8*m+8,2)]+[
        (4*(m+1-i),4*(m+1+i)+2,2*i+3) for i in range(1,m+1)]+[
        (4*(m+1+i),4*(m+1+i)+1,2*i+4) for i in range(1,m+1)]

def balanced(shapes,t):
    n=len(shapes)
    if t<1:return True
    if 2*t>n:return False
    p=sorted(range(n),key=lambda u:shapes[u][0])
    h=sorted(range(n),key=lambda u:shapes[u][2])
    hr={u:j+1 for j,u in enumerate(h)}
    for a in range(1,n):
      for b in range(a+1,n+1):
        xa,xb=shapes[p[a-1]][0],shapes[p[b-1]][0]
        sums=[]
        for side in range(2):
          z=[[0]*(n+1) for _ in range(n+1)]
          for i,u in enumerate(p,1):
            x,r,_=shapes[u]
            elig=(i<=a and r>xb) if side==0 else (i<=b and (i>a or r>xa))
            if elig:z[i][hr[u]]=1
          for i in range(1,n+1):
            for j in range(1,n+1):z[i][j]+=z[i-1][j]+z[i][j-1]-z[i-1][j-1]
          sums.append(z)
        dp={(0,0):{(0,0)}}
        for i in range(n):
          for j in range(n):
            old=dp.get((i,j),())
            if not old:continue
            for I in range(i+1,n+1):
              for J in range(j+1,n+1):
                out=dp.setdefault((I,J),set())
                for side,z in enumerate(sums):
                  c=z[I][J]-z[i][J]-z[I][j]+z[i][j]
                  for A,B in old:
                    new=(min(t,A+c),B) if side==0 else (A,min(t,B+c))
                    if new==(t,t):return True
                    out.add(new)
    return False

def brute(sh,t):
    n=len(sh)
    for A in combinations(range(n),t):
        if sum(all(adjacent(sh,a,b) for a in A) for b in range(n) if b not in A)>=t:return True
    return False

def main():
    rng=Random(8404042);shapes_checked=witnesses=pq_pairs=0
    for n in range(1,6):
        for heights in permutations(range(1,n+1)):
            for ends in product(*(range(2*i+1,2*n,2) for i in range(n))):
                sh=list(zip(range(0,2*n,2),ends,heights))
                for t in range(1,min(n,4)+1):
                    w,_=sweep(sh,t);witnesses+=bool(w);shapes_checked+=1
    for _ in range(700):
        n=rng.randrange(1,101);heights=list(range(1,n+1));rng.shuffle(heights)
        sh=[(2*i,rng.randrange(i,n)*2+1,heights[i]) for i in range(n)]
        for t in (1,2,3,5,10,20):
            w,_=sweep(sh,t);witnesses+=bool(w);shapes_checked+=1
    for n in (33,100,300):
        sh=[(2*i,2*n+1,i+1) for i in range(n)]
        for t in (1,2,3,5,10,20):
            w,_=sweep(sh,t);witnesses+=bool(w);shapes_checked+=1
            if n*(n-1)//2>8*t*n:assert w is not None
    for _ in range(3000):
        n=rng.randrange(2,12);es=list(combinations(range(n),2));rng.shuffle(es)
        edges=[(l,r,rng.randrange(-3,4)) for l,r in es[:rng.randrange(len(es)+1)]]
        sh=pq_shapes(edges)
        for u,v in combinations(range(len(edges)),2):
            assert adjacent(sh,u,v)==pq_conflict(edges[u],edges[v]);pq_pairs+=1
    for m in range(1,41):
        sh=theta(m)
        expect={tuple(sorted(e)) for i in range(m) for e in ((0,2+i),(2+i,2+m+i),(2+m+i,1))}
        actual={(u,v) for u,v in combinations(range(2*m+2),2) if adjacent(sh,u,v)}
        assert actual==expect
    rng=Random(84);checks=0
    for n in range(2,10):
        for _ in range(100):
            hs=rng.sample(range(1,n+1),n)
            sh=[(2*i,2*rng.randrange(i,n)+1,hs[i]) for i in range(n)]
            for t in range(1,n//2+1):
                assert balanced(sh,t)==brute(sh,t),(sh,t)
                checks+=1
    print(f"PASS {shapes_checked} sweep instances, {witnesses} valid biclique witnesses, {pq_pairs} PQ pair comparisons, 40 theta families, {checks} balanced-biclique comparisons")
if __name__=="__main__":main()

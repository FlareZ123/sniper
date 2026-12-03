#!/usr/bin/env python3
"""Independent exact subset checks for marked-core separator identities."""
from random import Random
from itertools import combinations

def opt(n, edges, present=None, costs=None):
    present=(1<<n)-1 if present is None else present
    costs=[2]*n if costs is None else costs
    rows=[1<<i for i in range(n)]
    for i,j in edges:
        rows[i]|=1<<j; rows[j]|=1<<i
    return opt_rows(n,rows,present,costs)

def opt_rows(n,rows,present,costs):
    from functools import lru_cache
    rows=[r&present for r in rows]
    @lru_cache(None)
    def cover(mask):
        if not mask:return 0
        bit=mask&-mask
        return min([1+cover(mask^bit)]+[a+cover(mask&~r) for r,a in zip(rows,costs) if r&bit])
    best=0; s=present
    while True:
        if s.bit_count()>best and all((s&r).bit_count()<=a for r,a in zip(rows,costs)):
            best=s.bit_count()
        if not s:break
        s=(s-1)&present
    return cover(present),best

def check(core_n,core_edges,branches):
    B=[];D=[];E=[]; global_edges=list(core_edges); next_id=core_n
    for r,trees in enumerate(branches):
        b=d=e=0
        for size,edges in trees:
            bt,lp=opt(size,edges); assert bt==lp
            dt,lp=opt(size,edges,((1<<size)-1)^1);assert dt==lp
            et,lp=opt(size,edges,costs=[1]+[2]*(size-1));assert et==lp
            b+=bt;d+=bt-dt;e+=bt-et
            global_edges.append((r,next_id));global_edges.extend((next_id+i,next_id+j) for i,j in edges);next_id+=size
        B.append(b);D.append(d);E.append(e)
    a=[max(2-d,0) for d in D];Z=sum(1<<r for r in range(core_n) if not E[r]);K=sum(b-max(d-2,0) for b,d in zip(B,D))
    w,l=opt(core_n,core_edges,Z,a);W,L=opt(next_id,global_edges)
    assert (W,L)==(K+w,K+l), (core_n,core_edges,branches,(W,L),(K+w,K+l))
    R={r for r in range(core_n) if D[r]>=2};U=R|{v for i,j in core_edges for u,v in [(i,j),(j,i)] if u in R};Q=set(range(core_n))-U
    rows=[{i} for i in range(core_n)]
    for i,j in core_edges:rows[i].add(j);rows[j].add(i)
    if not R or any(len(rows[u]&Q)>a[u] for u in U):return False
    qmask=sum(1<<i for i in Q);qrows=[sum(1<<i for i in rows[r]&Q) for r in sorted(Q)];qa=[a[r] for r in sorted(Q)]
    wq,lq=opt_rows(core_n,qrows,Z&qmask,qa)
    assert (w,l)==(wq,lq)
    remaining=[]; off=core_n
    for r,trees in enumerate(branches):
        if r in Q:remaining.append(r)
        for size,_ in trees:
            if r in Q:remaining.extend(range(off,off+size))
            off+=size
    remap={r:i for i,r in enumerate(remaining)}
    Wq,Lq=opt(len(remaining),[(remap[i],remap[j]) for i,j in global_edges if i in remap and j in remap])
    C=sum(B[u]-max(D[u]-2,0) for u in U)
    assert (W,L)==(C+Wq,C+Lq),(W,L,C,Wq,Lq)
    return True

def main():
    rng=Random(20261203); sep=0;count=0
    for _ in range(220):
        n=rng.randrange(2,8);edges=[(i,j) for i,j in combinations(range(n),2) if rng.random()<.30]
        branches=[[] for _ in range(n)];budget=16-n
        for _ in range(rng.randrange(0,8)):
            if not budget:break
            r=rng.randrange(n);size=rng.randrange(1,min(4,budget)+1);budget-=size
            branches[r].append((size,[(rng.randrange(i),i) for i in range(1,size)]))
        sep+=check(n,edges,branches);count+=1
    for size in range(2,5):
        n=5;edges=[(0,1),(1,2),(2,0),(0,3),(3,4),(4,0)]
        bs=[[] for _ in range(n)];bs[0]=[(size,[(i,i+1) for i in range(size-1)])]*2
        sep+=check(n,edges,bs);count+=1
    print(f'PASS: {count} exact cover/packing comparisons; {sep} separator identities')
if __name__=='__main__':main()

#!/usr/bin/env python3
"""Exact check of active-branch mark transfer with arbitrary spine-supported extra rows."""
from random import Random
from itertools import combinations
from branch_separator_agent21 import opt, opt_rows

def check(n,edges,branches,extra):
    B=[];D=[];all_edges=list(edges); next_id=n;ids=[]
    for r,trees in enumerate(branches):
        b=d=0; row=[]
        for size,es in trees:
            bt,_=opt(size,es);dt,_=opt(size,es,((1<<size)-1)^1)
            b+=bt;d+=bt-dt
            row.append((list(range(next_id,next_id+size)),bt-dt))
            all_edges.append((r,next_id));all_edges.extend((next_id+i,next_id+j) for i,j in es);next_id+=size
        B.append(b);D.append(d);ids.append(row)
    R={r for r in range(n) if D[r]>=2}
    if not R:return None
    N=[{i} for i in range(n)]
    for i,j in edges:N[i].add(j);N[j].add(i)
    U=set().union(*(N[r] for r in R));J=U-R;Q=set(range(n))-U
    kept=set(Q)
    for q in Q:
        for v,_ in ids[q]:kept.update(v)
    for u in J:
        if D[u]:
            active=[v[0] for v,d in ids[u] if d];assert len(active)==1
            kept.add(active[0])
    C=sum(B[r]-max(D[r]-2,0) for r in R)+sum(B[u]-D[u] for u in J)
    rows=[1<<i for i in range(next_id)]
    for i,j in all_edges:rows[i]|=1<<j;rows[j]|=1<<i
    rows+=list(extra);costs=[2]*len(rows)
    W,L=opt_rows(next_id,rows,(1<<next_id)-1,costs)
    Wr,Lr=opt_rows(next_id,rows,sum(1<<v for v in kept),costs)
    assert (W,L)==(C+Wr,C+Lr),(n,edges,branches,extra,R,J,Q,(W,L),(C+Wr,C+Lr))
    return (any(len(N[u]&Q)>2-D[u] for u in J), any((x&sum(1<<q for q in Q)).bit_count()>2 for x in extra))

def main():
    rng=Random(20261203); valid=excess=high=0
    for _ in range(500):
        n=rng.randrange(3,9);edges=[(i,j) for i,j in combinations(range(n),2) if rng.random()<.30]
        bs=[[] for _ in range(n)];budget=17-n
        for _ in range(rng.randrange(3,10)):
            if not budget:break
            r=rng.randrange(n);size=rng.randrange(1,min(4,budget)+1);budget-=size
            bs[r].append((size,[(rng.randrange(i),i) for i in range(1,size)]))
        extra=[sum(1<<i for i in range(n) if rng.random()<.5) for _ in range(rng.randrange(0,6))]
        out=check(n,edges,bs,extra)
        if out is not None:valid+=1;excess+=out[0];high+=out[1]
    for m in range(3,8):
        n=m+2;edges=[(0,1)]+[(1,i) for i in range(2,n)];bs=[[] for _ in range(n)]
        bs[0]=[(2,[(0,1)]),(2,[(0,1)])];bs[1]=[(1,[])]
        out=check(n,edges,bs,[sum(1<<i for i in range(2,n))]);assert out==(True,True)
        valid+=1;excess+=1;high+=1
    print(f'PASS: {valid} exact marked transfers, {excess} excessive-boundary cases, {high} surviving extra high rows')
if __name__=='__main__':main()

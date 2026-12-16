#!/usr/bin/env python3
"""Certify that a literal grid orientation needs >= k vertex deletions."""
from pathlib import Path
from grid_lrat import write_dimacs, check_lrat
import argparse

def construct(rows,cols,k,arcs):
    n=rows*cols;edges={(u,v) for u in range(n) for v in (u+1,u+cols)
                 if v<n and (v-u==cols or u//cols==v//cols)}
    assert len(arcs)==len(set(arcs))==len(edges)
    assert {tuple(sorted(e)) for e in arcs}==edges
    near=[set() for _ in range(n)];out=[set() for _ in range(n)]
    for u,v in arcs:near[u].add(v);near[v].add(u);out[u].add(v)
    cycles=set()
    def visit(root,path,seen):
        v=path[-1]
        for u in sorted(out[v]-seen):
            if u<=root:continue
            touch=near[u]&seen
            if touch=={v}:visit(root,path+[u],seen|{u})
            elif len(path)>=3 and touch=={root,v} and root in out[u]:
                cycles.add(tuple(sorted(seen|{u})))
    for r in range(n):visit(r,[r],{r})
    # Each directed cycle must be hit. Even an incomplete set suffices
    # for the lower bound. Sequential monotone threshold encoding.
    clauses=[tuple(u+1 for u in cyc) for cyc in sorted(cycles)]
    maxvar=n;d={}
    for i in range(1,n+1):
        for j in range(1,min(i,k)+1):maxvar+=1;d[i,j]=maxvar
    for i in range(1,n+1):
        for j in range(1,min(i,k)+1):
            if j==1:clauses.append((-i,d[i,j]))
            else:clauses.append((-i,-d[i-1,j-1],d[i,j]))
            if i>j:clauses.append((-d[i-1,j],d[i,j]))
    clauses.append((-d[n,k],))
    print(f'{rows}x{cols} orientation: {len(cycles)} directed chordless cycle vertex sets; no FVS of size < {k} if UNSAT; {maxvar} variables, {len(clauses)} clauses')
    return maxvar,clauses

def main():
    p=argparse.ArgumentParser();p.add_argument('orientation');p.add_argument('--dimacs');p.add_argument('--proof');a=p.parse_args()
    t=Path(a.orientation).read_text().splitlines();r,c,k=map(int,t[0].split());arcs=[tuple(map(int,s.split())) for s in t[1:]]
    n,clauses=construct(r,c,k,arcs)
    if a.dimacs:write_dimacs(a.dimacs,n,clauses)
    if a.proof:check_lrat(a.proof,n,clauses)
if __name__=='__main__':main()

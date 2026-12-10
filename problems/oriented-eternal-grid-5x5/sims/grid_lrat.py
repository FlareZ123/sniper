#!/usr/bin/env python3
"""Finite directed-grid feedback certificate, no nonstdlib dependencies.

Input deletion masks, all with same number of bits. CNF edge variables
encode orientations, and auxiliary variables encode possible directed
chordless cycles. An UNSAT RUP/LRAT certificate implies every orientation
has an acyclic complement of at least one of the masks.
"""
import argparse
from pathlib import Path

def construct(rows,cols,masks):
    n=rows*cols
    edges=sorted((u,v) for u in range(n) for v in (u+1,u+cols)
                 if v<n and (v-u==cols or u//cols==v//cols))
    eid={e:i+1 for i,e in enumerate(edges)}
    near=[set() for _ in range(n)]
    for u,v in edges: near[u].add(v);near[v].add(u)
    k=masks[0].bit_count()
    assert masks and len(masks)==len(set(masks)) and all(0<=d<1<<n and d.bit_count()==k for d in masks)
    clauses=[];var={};maxvar=len(edges);counts=[]
    for d in masks:
        keep={u for u in range(n) if not d>>u&1}
        group=[]
        def visit(root,path,seen):
            v=path[-1]
            for u in sorted(near[v]&keep-seen):
                if u<=root:continue
                touch=near[u]&seen
                if touch=={v}:
                    visit(root,path+[u],seen|{u})
                elif len(path)>=3 and touch=={root,v} and path[1]<u:
                    c=path+[u]; lits=tuple(sorted((eid[tuple(sorted((a,b)))] if a<b else -eid[tuple(sorted((a,b)))]) for a,b in zip(c,c[1:]+c[:1])))
                    group.append(lits)
        for root in sorted(keep):visit(root,[root],{root})
        assert len(group)==len(set(group))
        counts.append(len(group)); disj=[]
        for c in sorted(group):
            for lits in (c,tuple(sorted(-l for l in c))):
                if lits not in var:
                    maxvar+=1;var[lits]=maxvar
                    clauses.extend((-maxvar,l) for l in lits)
                disj.append(var[lits])
        clauses.append(tuple(disj))
    print(f'{rows}x{cols}: {len(masks)} deletion masks of size {k}; {len(var)} distinct directed cycles; {maxvar} variables, {len(clauses)} clauses',flush=True)
    return maxvar,clauses

def write_dimacs(path,n,clauses):
    with open(path,'w') as f:
        f.write(f'p cnf {n} {len(clauses)}\n')
        for c in clauses:f.write(' '.join(map(str,c))+' 0\n')

def check_lrat(path,n,clauses):
    """Strict RUP-only LRAT checker: no trusted SAT library, no RAT steps.
    Negate each proposed clause and follow ordered positive unit hints.
    Only add when a contradiction occurs; delete only existing clauses.
    """
    db=dict(enumerate(clauses,1));last=len(clauses);adds=deletes=0
    for line in open(path):
        t=line.split()
        if not t or t[0]=='c':continue
        idx=int(t[0]);assert idx>=last
        if t[1]=='d':
            ids=list(map(int,t[2:]));assert ids[-1]==0
            for i in ids[:-1]:
                assert i in db,(idx,'missing deletion',i)
                del db[i];deletes+=1
            continue
        assert idx>last and idx not in db;last=idx
        vals=list(map(int,t[1:]));sep=vals.index(0);C=tuple(vals[:sep]);hints=vals[sep+1:]
        assert hints[-1]==0 and all(i>0 for i in hints[:-1]),(idx,'RAT or malformed')
        assert all(0<abs(x)<=n for x in C) and len(set(C))==len(C)
        a=set(-x for x in C);contradiction=any(-x in a for x in a)
        for i in hints[:-1]:
            assert i in db,(idx,'unknown hint',i)
            if contradiction:break
            c=db[i]
            assert not any(x in a for x in c),(idx,'satisfied hint',i)
            free=[x for x in c if -x not in a]
            if not free:contradiction=True
            else:
                assert len(free)==1,(idx,'nonunit hint',i,free)
                a.add(free[0])
        assert contradiction,(idx,'no contradiction')
        db[idx]=C;adds+=1
        if not C:
            print(f'PASS LRAT contradiction: {adds} RUP additions, {deletes} deletions',flush=True)
            return
    raise AssertionError('no empty clause')

def main():
    p=argparse.ArgumentParser();p.add_argument('rows',type=int);p.add_argument('cols',type=int);p.add_argument('masks');p.add_argument('--dimacs');p.add_argument('--proof');a=p.parse_args()
    masks=[int(x) for x in Path(a.masks).read_text().split()];n,clauses=construct(a.rows,a.cols,masks)
    if a.dimacs:write_dimacs(a.dimacs,n,clauses)
    if a.proof:check_lrat(a.proof,n,clauses)
if __name__=='__main__':main()

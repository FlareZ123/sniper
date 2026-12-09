#!/usr/bin/env python3
"""Exact QF_LRA certificate for the sharp five-port crown routing bound.

Python 3 + the system libz3 (no Python Z3 bindings needed).
Run: python crown5_direct_replay.py [workers]

All weights are scaled so each row sums to 6, entries lie in [0,3],
and the target is 17. There are 5 root ports and 5 group ports. The
script tests every octant cell modulo simultaneous index permutation.
A return of SAT or UNKNOWN is a failure, never counted as a proof.
"""
import ctypes as C
import ctypes.util
import itertools as I
import multiprocessing as MP
import sys
import time

N = 5
FULL = (1 << N) - 1
EDGES = [(i,j) for i in range(N) for j in range(N) if i != j]
V = [f'w{i}{j}' for i,j in EDGES]
ROWS = [sum(1<<k for k,(i,j) in enumerate(EDGES) if i==r) for r in range(N)]
NEIGHBORS = [tuple(j for j in range(N) if i != j) for i in range(N)]
TYPES = [[(flag,j) for flag in (0,1) for j in NEIGHBORS[i]] for i in range(N)]
PAIRS = {(i,t): frozenset((1<<a)|(1<<b)
             for a,b in I.combinations(NEIGHBORS[i],2)
             if ((j in (a,b)) == (flag==0)))
         for i in range(N) for t,(flag,j) in enumerate(TYPES[i])}
RM = {(i,g):sum(1<<k for k,(a,b) in enumerate(EDGES) if a==i and g>>b&1)
      for i in range(N) for g in range(1<<N)}


def representatives():
    seen=set()
    reps=[]
    perms=list(I.permutations(range(N)))
    tr=[(p,[[TYPES[p[i]].index((flag,p[j])) for flag,j in TYPES[i]]
             for i in range(N)]) for p in perms]
    for t in I.product(range(8),repeat=N):
        if t in seen:
            continue
        orbit=set()
        for p,m in tr:
            u=[-1]*N
            for i in range(N):
                u[p[i]]=m[i][t[i]]
            orbit.add(tuple(u))
        seen.update(orbit)
        reps.append((t,len(orbit)))
    assert len(seen)==8**N
    assert sum(o for _,o in reps)==8**N
    assert len(reps)==324
    return reps


def layouts():
    for j in range(N):
        rest=[i for i in range(N) if i!=j]
        a=rest[0]
        for b in rest[1:]:
            c,d=[i for i in rest if i not in (a,b)]
            A=(1<<a)|(1<<b); B=(1<<c)|(1<<d)
            # Original nodes 0=left cherry,1=center,2=right cherry.
            branches=((1<<a,1<<b,FULL^A),(A,1<<j,B),(1<<c,1<<d,FULL^B))
            directions=((None,2,2),(0,None,2),(2,2,None))
            yield A,B,branches,directions


def sumexpr(mask):
    terms=[name for k,name in enumerate(V) if mask>>k&1]
    return '0' if not terms else terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'


def node_options(t, A, B, branches, directions, x):
    # Median choice remains valid on the closed cell, including ties.
    med=[0 if A in PAIRS[i,t[i]] else 2 if B in PAIRS[i,t[i]] else 1
         for i in range(N)]
    local=[i for i,m in enumerate(med) if m==x]
    options=set()
    for assignment in I.product(range(3),repeat=len(local)):
        loc=dict(zip(local,assignment))
        # Every row's root lies in its chosen direction from x.
        side=[loc[i] if med[i]==x else directions[x][med[i]] for i in range(N)]
        center=sum(RM[i,FULL^branches[x][side[i]]] for i in range(N))
        groups=[[i for i in local if loc[i]==b] for b in range(3)]
        choices=[]
        for b,g in enumerate(groups):
            if not g:
                continue
            # At first base all root ports in this local block except its own
            # lie farther along the branch, as do remote medians in that branch.
            # Others lie in the opposite direction.
            base=sum(RM[i,FULL^branches[x][b] if side[i]==b else branches[x][b]]
                     for i in range(N))
            choices.append([base|ROWS[i] for i in g])
        for bases in I.product(*choices):
            options.add(tuple(sorted(set((center,)+bases))))
    return options


def make_formula(t):
    allnodes=[]
    for A,B,branches,directions in layouts():
        allnodes += [node_options(t,A,B,branches,directions,x) for x in range(3)]
    assert len(allnodes)==45
    masks=sorted(set(B for opts in allnodes for bags in opts for B in bags))
    lines=['(set-logic QF_LRA)']
    lines += [f'(declare-const {v} Real)' for v in V]
    lines += [f'(assert (and (>= {v} 0) (<= {v} 3)))' for v in V]
    lines += [f'(assert (= {sumexpr(r)} 6))' for r in ROWS]
    for i in range(N):
        lines += [f'(assert (>= {sumexpr(RM[i,g])} 3))' for g in sorted(PAIRS[i,t[i]])]
    lines += [f'(declare-const x{b} Bool)\n(assert (= x{b} (> {sumexpr(b)} 17)))' for b in masks]
    for k,options in enumerate(allnodes):
        lines.append(f'(declare-const fail{k} Bool)')
        for bags in sorted(options):
            terms=' '.join(f'x{b}' for b in bags)
            lines.append(f'(assert (=> fail{k} (or {terms})))')
    for l in range(15):
        lines.append(f'(assert (or fail{3*l} fail{3*l+1} fail{3*l+2}))')
    return '\n'.join(lines)+'\n'


def solve_formula(formula):
    z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    p=C.c_void_p; s=C.c_char_p; i=C.c_int
    def fn(name,restype,*argtypes):
        f=getattr(z,name); f.restype=restype; f.argtypes=argtypes; return f
    mkconfig=fn('Z3_mk_config',p)
    setparam=fn('Z3_set_param_value',None,p,s,s)
    mkcontext=fn('Z3_mk_context',p,p)
    delconfig=fn('Z3_del_config',None,p)
    delcontext=fn('Z3_del_context',None,p)
    symbol=fn('Z3_mk_string_symbol',p,p,s)
    mksolver=fn('Z3_mk_solver_for_logic',p,p,p)
    incref=fn('Z3_solver_inc_ref',None,p,p)
    decref=fn('Z3_solver_dec_ref',None,p,p)
    parse=fn('Z3_solver_from_string',None,p,p,s)
    check=fn('Z3_solver_check',i,p,p)
    reason=fn('Z3_solver_get_reason_unknown',s,p,p)
    config=mkconfig();setparam(config,b'timeout',b'60000')
    ctx=mkcontext(config);delconfig(config)
    solver=mksolver(ctx,symbol(ctx,b'QF_LRA'));incref(ctx,solver)
    parse(ctx,solver,formula.encode());result=check(ctx,solver)
    why=reason(ctx,solver).decode() if result==0 else ''
    decref(ctx,solver);delcontext(ctx)
    return result,why


def replay(args):
    k,(t,orbit)=args
    result,why=solve_formula(make_formula(t))
    return k,orbit,result,why


if __name__=='__main__':
    reps=representatives()
    if len(sys.argv)>1 and sys.argv[1]=='formula':
        k=int(sys.argv[2]); print(make_formula(reps[k][0])+'(check-sat)');sys.exit(0)
    workers=int(sys.argv[1]) if len(sys.argv)>1 else 1
    start=time.monotonic();n=0;cells=0
    with MP.Pool(workers) as pool:
        for k,orbit,status,why in pool.imap_unordered(replay,enumerate(reps),chunksize=1):
            if status!=-1:
                raise RuntimeError(f'cell {k} failed: Z3 status {status} {why}')
            n+=1;cells+=orbit
            if n%25==0 or n==len(reps):
                print(f'UNSAT {n}/{len(reps)} classes; {cells} cells; {time.monotonic()-start:.2f}s',flush=True)
    assert n==324 and cells==8**5
    print('Exact certificate complete: all 324 representatives, all 32768 cells UNSAT.')

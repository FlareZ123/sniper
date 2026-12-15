#!/usr/bin/env python3
"""Exact sparse-bayonet gate for A34's rank-four feasibility reduction.

SAT encoding is equivalent to UD of the selected BAYONET SUBCODE plus
the exact low-greedy head's possible rank-one length masks. It does NOT
decide UD extension by all required rank-two/three/four words.
UNKNOWN (conflict budget exhausted) is never treated as UNSAT.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb
from random import Random

def graph_ud(pairs):
    # Sign-symmetric edge relation, so absolute offsets suffice.
    edges = {}
    for (i,j),(u,v) in combinations(pairs,2):
        d,e=abs(u-i),abs(j-v)
        if d!=e:
            edges.setdefault(d,set()).add(e)
    todo=list(edges.get(0,()))
    seen=set()
    while todo:
        d=todo.pop()
        if d==0: return False
        if d not in seen:
            seen.add(d)
            todo.extend(edges.get(d,()))
    return True

def sp(words):
    s={v[len(u):] for u in words for v in words if u!=v and v.startswith(u)}
    seen=set()
    while s:
        if '' in s: return False
        key=frozenset(s)
        if key in seen: return True
        seen.add(key)
        s={v[len(u):] for u in words for v in s if v.startswith(u)} | {
           u[len(v):] for u in words for v in s if u.startswith(v)}
    return True

def polyval(a,z):
    return sum(c*z**i for i,c in enumerate(a))

def checks():
    # Exact remaining overload possibilities from the stock bounds.
    poss=[]
    for t in range(1,20):
        for s in range(max(0,2-t)+1):
            C=2*s+2*t-3
            if C>=0 and C<=4 and t*t<=4*C:
                poss.append((t,s,C))
    assert poss==[(1,1,1),(2,0,1),(3,0,3)],poss
    assert polyval([1,-2,1],F(1))==0
    assert polyval([1,-2,1],F(1,2))==F(1,4)
    assert polyval([1,-1,-2,2],F(1))==0
    assert polyval([1,-1,-2,2],F(1,2))==F(1,4)
    assert polyval([1,0,-3,-1,2,2],F(3,4))==-F(1,512)
    z=F(3,4)
    assert (1+z)**3*(1-3*z+2*z*z)+z*z<0
    rng=Random(5933)
    for k in range(2,13):
        grid=[(i,j) for i in range(k) for j in range(k-i)]
        for _ in range(200):
            pairs=rng.sample(grid,rng.randint(1,min(20,len(grid))))
            words=['a'*i+'b'+'a'*j for i,j in pairs]
            assert graph_ud(pairs)==sp(words),(k,pairs)
    shor=[(0,j) for j in (0,1,7,13,14)]+[(3,j) for j in (0,2,4,6)]+[
          (8,j) for j in (0,2,4,6)]+[(11,j) for j in (0,1,2)]
    assert graph_ud(shor) and sp(['a'*i+'b'+'a'*j for i,j in shor])
    print("PASS exact overload arithmetic, terminal exclusions, 2200 graph/SP comparisons and Shor control",flush=True)

def step(st,ell,m,occupied):
    # st=(rank1,rank2); axis retained. Rank2 count <=1 throughout
    # a failing head. Exact shadow and greedy must agree.
    x,y=st
    av=[1,x+1,x+y,y]
    for v2 in range(av[2]+1):
        v=[0,int(occupied),v2,y]
        if any(v[j]>(comb(ell,j) if j<=ell else 0) for j in range(4)):
            continue
        if ell<=3 and v[ell]!=int(ell==m): continue
        if any(v[j]>av[j] for j in range(4)): continue
        # exact normalized eighth units
        target=sum(v[j]*(8>>j) for j in range(4))
        left=av[:]
        for j in range(4):
            q=min(left[j],target//(8>>j))
            left[j]-=q;target-=q*(8>>j)
        assert target==0
        if left!=[av[j]-v[j] for j in range(4)]: continue
        if left[0]!=1 or left[3] or left[2]>1 or left[1]>3: continue
        if left[2] and not left[1]: continue
        yield (left[1],left[2])

def head_possible(k,h,holes):
    for m in (1,2,3):
        states={(0,0)}
        for ell in range(1,k):
            states={s2 for s in states for s2 in step(s,ell,m,ell not in holes)}
            if not states: break
        if (h,1) in states: return True
    return False

def sat_gate(k,h,budget=150000):
    from pysat.formula import CNF, IDPool
    from pysat.card import CardEnc,EncType
    from pysat.solvers import Solver
    pool=IDPool()
    cnf=CNF()
    pairs=[(i,j) for i in range(k) for j in range(k-i)]
    x={u:pool.id(('x',u)) for u in pairs}
    R={d:pool.id(('R',d)) for d in range(1,k)}
    occ={ell:pool.id(('occ',ell)) for ell in range(1,k)}
    for ell in range(1,k):
        row=[x[i,ell-1-i] for i in range(ell)]
        cnf.extend(CardEnc.atmost(row,1,vpool=pool,encoding=EncType.seqcounter).clauses)
        for v in row: cnf.append([-v,occ[ell]])
        cnf.append([-occ[ell]]+row)
    cnf.extend(CardEnc.equals([-occ[ell] for ell in range(1,k)],h,vpool=pool,encoding=EncType.seqcounter).clauses)
    top=[x[i,k-1-i] for i in range(k)]
    cnf.extend(CardEnc.equals(top,h+4,vpool=pool,encoding=EncType.seqcounter).clauses)
    # Exact head-length mask screen; union over markers m=1,2,3.
    admissible=0
    for holes in combinations(range(1,k),h):
        if head_possible(k,h,set(holes)): admissible+=1
        else: cnf.append([occ[ell] for ell in holes])
    # UD iff there is a sign-symmetric set of nonzero reachable offsets
    # closed under all selected pair edges and never returning to zero.
    for u,v in combinations(pairs,2):
        d,e=abs(u[0]-v[0]),abs(u[1]-v[1])
        if d==e: continue
        clause=[-x[u],-x[v]]
        if d: clause.append(-R[d])
        if e: clause.append(R[e])
        cnf.append(clause)
    if not admissible:
        print(f"k={k} h={h}: UNSAT (no exact head masks)",flush=True)
        return 'UNSAT'
    with Solver(name='g4',bootstrap_with=cnf.clauses) as solver:
        solver.conf_budget(budget)
        result=solver.solve_limited()
        if result is True:
            model=set(solver.get_model())
            witness=[u for u in pairs if x[u] in model]
            holes={ell for ell in range(1,k) if occ[ell] not in model}
            assert len(witness)==k+3
            assert len(holes)==h and head_possible(k,h,holes)
            assert all(sum(i+j+1==ell for i,j in witness)==int(ell not in holes) for ell in range(1,k))
            assert sum(i+j+1==k for i,j in witness)==h+4
            assert graph_ud(witness) and sp(['a'*i+'b'+'a'*j for i,j in witness])
            print(f"k={k} h={h}: SAT bayonet-only witness={witness} holes={sorted(holes)}; full UD extension NOT established",flush=True)
            return 'SAT'
        verdict='UNSAT' if result is False else 'UNKNOWN'
        print(f"k={k} h={h}: {verdict} masks={admissible} vars={pool.top} clauses={len(cnf.clauses)} conflicts={solver.accum_stats().get('conflicts')}",flush=True)
        return verdict

if __name__=='__main__':
    checks()
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--lo',type=int,default=6)
    parser.add_argument('--hi',type=int,default=18)
    parser.add_argument('--budget',type=int,default=150000)
    args=parser.parse_args()
    counts={}
    for k in range(args.lo,args.hi+1):
        for h in (2,3):
            if k<h+4: continue
            v=sat_gate(k,h,args.budget)
            counts[v]=counts.get(v,0)+1
    print("SAT gate summary",counts,"UNSAT is per finite k,h; no all-length claim.",flush=True)

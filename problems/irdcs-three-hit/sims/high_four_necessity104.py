#!/usr/bin/env python3
"""Exact finite proof that a 4..9-hit IRDCS needs a modulus d>n/4.

New finite ranges: 1..107 and 145..309. The existing independently checked
108..144 unrestricted exclusions are deliberately not rerun here.
Standard library only. All point sets, budgets, and branch decisions are exact.
"""
from __future__ import annotations
from dataclasses import dataclass
from pathlib import Path
import argparse, json, os

ORDERS=tuple(range(1,108))+tuple(range(145,310))
CAPACITY_RESIDUAL=(
16,17,18,19,25,26,27,28,29,36,37,38,39,44,45,46,48,49,
56,57,58,59,65,66,67,68,69,76,77,78,79,85,86,88,89,
96,97,98,99,106,148,149,156,157,158,168,169,176,177,178,
188,189,197,208,209,217,218,228,229,248,249,268,269,289,309)
PAIR_RESIDUAL=(88,89,97,98,99,148,149,157,169,177,188,189,209,229,249,289)
SEARCH_NODES={148:9,188:3}

@dataclass(frozen=True)
class Row:
    a:int
    d:int
    points:tuple[int,...]
    mask:int
    cost:int

@dataclass
class Group:
    d:int
    cap:int
    rows:list[Row]

def literal_groups(n):
    groups=[]
    for d in range(max(2,n//10+1),n//4+1):
        progressions=[]
        for a in range(1,d+1):
            points=tuple(range(a,n+1,d))
            if 4<=len(points)<=9:
                progressions.append((a,points))
        if not progressions:
            continue
        cap=max(len(points) for a,points in progressions)
        rows=[Row(a,d,points,sum(1<<(p-1) for p in points),cap-len(points))
              for a,points in progressions]
        groups.append(Group(d,cap,rows))
    return groups

def clone(groups):
    return [Group(g.d,g.cap,g.rows[:]) for g in groups]

def prepare(n):
    groups=literal_groups(n)
    budget=sum(g.cap for g in groups)-n
    if budget<0:
        return groups,budget
    # Omitting any modulus would cost more than the entire available deficit.
    assert budget<=4,(n,budget)
    assert groups and all(g.cap>budget for g in groups),(n,budget)
    for g in groups:
        g.rows=[r for r in g.rows if r.cost<=budget]
    return groups,budget

def incompatible_pair(groups,budget):
    for i,g in enumerate(groups):
        for h in groups[i+1:]:
            if not any((a.mask&b.mask)==0 and a.cost+b.cost<=budget
                       for a in g.rows for b in h.rows):
                return (g.d,h.d)
    return None

def propagate(n,budget,groups):
    changed=True
    rounds=0
    while changed:
        changed=False
        rounds+=1
        if any(not g.rows for g in groups):
            return False,rounds,'empty domain'
        minima=[min(r.cost for r in g.rows) for g in groups]
        total=sum(minima)
        if total>budget:
            return False,rounds,'minimum deficit exceeds budget'
        # Sequential domain reductions are safe with the minima from the
        # beginning of the round: those are still valid lower bounds.
        for i,g in enumerate(groups):
            keep=[]
            for a in g.rows:
                supported=a.cost+total-minima[i]<=budget
                for j,h in enumerate(groups):
                    if not supported:
                        break
                    if j==i:
                        continue
                    if not any((a.mask&b.mask)==0 and
                               a.cost+b.cost+total-minima[i]-minima[j]<=budget
                               for b in h.rows):
                        supported=False
                if supported:
                    keep.append(a)
                else:
                    changed=True
            g.rows=keep
            if not keep:
                return False,rounds,f'empty modulus {g.d}'
        pointmods=[set() for _ in range(n+1)]
        for i,g in enumerate(groups):
            for r in g.rows:
                for p in r.points:
                    pointmods[p].add(i)
        for p in range(1,n+1):
            owners=pointmods[p]
            if not owners:
                return False,rounds,f'uncoverable point {p}'
            if len(owners)==1:
                g=groups[next(iter(owners))]
                bit=1<<(p-1)
                keep=[r for r in g.rows if r.mask&bit]
                if len(keep)<len(g.rows):
                    g.rows=keep
                    changed=True
                if not keep:
                    return False,rounds,f'point {p} empties its only modulus'
    return True,rounds,'stable'

def verify_witness(n,groups):
    count=[0]*(n+1)
    moduli=set()
    witness=[]
    for g in groups:
        assert len(g.rows)==1
        r=g.rows[0]
        assert r.d==g.d and 1<=r.a<=r.d and r.d>1 and 4*r.d<=n
        assert r.d not in moduli
        moduli.add(r.d)
        assert r.points==tuple(range(r.a,n+1,r.d))
        assert 4<=len(r.points)<=9
        for p in r.points:
            count[p]+=1
        witness.append((r.a,r.d,len(r.points)))
    assert all(v==1 for v in count[1:])
    return witness

def exhaustive(n):
    initial,budget=prepare(n)
    assert budget>=0
    nodes=0
    def search(groups):
        nonlocal nodes
        nodes+=1
        possible,rounds,reason=propagate(n,budget,groups)
        if not possible:
            return None
        choices=[i for i,g in enumerate(groups) if len(g.rows)>1]
        if not choices:
            return verify_witness(n,groups)
        i=min(choices,key=lambda j:len(groups[j].rows))
        # Every candidate is branched on; no timeout, sampling, or node cutoff.
        for r in groups[i].rows:
            branch=clone(groups)
            branch[i].rows=[r]
            witness=search(branch)
            if witness is not None:
                return witness
        return None
    witness=search(initial)
    return witness,nodes

def floor_capacity(n):
    return 4*(n//4)+sum((n+j-1)//j for j in range(4,9))-5-9*(n//10)

def tail_checks():
    # The formula is an upper bound for all n and is the literal capacity for
    # n>=310. Each denominator divides 840, proving the displayed shift law.
    deficits=[n-floor_capacity(n) for n in range(1,841)]
    assert min(deficits)==-5
    assert min(n-floor_capacity(n) for n in range(310,841))==1
    assert all(floor_capacity(n+840)==floor_capacity(n)+827
               for n in range(1,841))
    assert max(840*floor_capacity(n)-827*n for n in range(1,841))==4717
    return {'period':840,'capacity_increment':827,'deficit_increment':13,
            'minimum_deficit_1_840':-5,'minimum_deficit_310_840':1,
            'uniform_error_numerator':4717,'tail_from':310}

def main(output):
    capacity=[]
    residual=[]
    for n in ORDERS:
        groups=literal_groups(n)
        total=sum(g.cap for g in groups)
        if total<n:
            capacity.append(n)
        else:
            residual.append(n)
    assert len(capacity)==207
    assert tuple(residual)==CAPACITY_RESIDUAL
    pairs={}
    after_pairs=[]
    for n in residual:
        groups,budget=prepare(n)
        pair=incompatible_pair(groups,budget)
        if pair is None:
            after_pairs.append(n)
        else:
            pairs[str(n)]={'moduli':list(pair),'budget':budget}
    assert len(pairs)==49
    assert tuple(after_pairs)==PAIR_RESIDUAL
    propagation={}
    remaining=[]
    for n in after_pairs:
        groups,budget=prepare(n)
        possible,rounds,reason=propagate(n,budget,groups)
        if possible:
            remaining.append(n)
        else:
            propagation[str(n)]={'rounds':rounds,'reason':reason}
    assert len(propagation)==14
    assert remaining==[148,188]
    branches={}
    for n in remaining:
        witness,nodes=exhaustive(n)
        assert witness is None,('FOUND COVER',n,witness)
        assert nodes==SEARCH_NODES[n],(n,nodes)
        branches[str(n)]={'nodes':nodes,'result':'UNSAT'}
    excluded=set(capacity)|{int(n) for n in pairs}|{int(n) for n in propagation}|set(remaining)
    assert excluded==set(ORDERS) and len(excluded)==272
    report={'ranges':[[1,107],[145,309]],'covered_orders':272,
            'capacity_exclusions':207,'pair_exclusions':49,
            'propagation_exclusions':14,'branch_orders':2,
            'branch_nodes_total':12,
            'capacity_orders':capacity,'pair_certificates':pairs,
            'propagation_certificates':propagation,'branch_certificates':branches,
            'tail':tail_checks(),
            'external_dependency':'A38 separately checked unrestricted exclusions 108..144'}
    if output:
        output.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items()
                      if k not in ('capacity_orders','pair_certificates',
                                   'propagation_certificates')},indent=2))
    print('PASS: 272 restricted finite exclusions, 12 exhaustive branch nodes, '
          'and the exact n>=310 capacity tail.',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,default=(Path(os.environ['SNIPER_REPLAY_OUT'])/'high_four_necessity104.json' if 'SNIPER_REPLAY_OUT' in os.environ else None))
    args=parser.parse_args()
    main(args.output)

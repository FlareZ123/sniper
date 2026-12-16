#!/usr/bin/env python3
"""Check exact census coverage, preserved UNSAT receipts, and the literal C81 witness.

This verifies the receipts, not every DFS branch. The mathematical note proves
the unchanged exact search's exhaustive reduction and pruning rules. Optional
--solver executes its pinned census; --replay-gap additionally reruns all284
new cases. Neither optional computation is needed to validate preserved bytes.
Only Python's standard library is required.
"""
import argparse
import collections
import hashlib
import itertools
import json
import math
from pathlib import Path
import re
import subprocess

HASHES = {
    'five-minimum81-census-agent35.txt': '45bffc34cdf39c6cf0bc77707b56fca35f9d5821aa5c2da270efbed7008ba0f0',
    'five-minimum81-prior72-80-agent92.json': '7e174ec62f6ad9f835d527d07294c6a5ab02979960d4d2fb13d2fdafb6c2fb1e',
    'five-minimum81-gap68-71-agent35.json': 'bdc9da50fe7d4301e49094c9301a0def596e0e971ec84d578a60b3640723170b',
    'five-minimum81-witness-agent35.json': '1e6874d7b7f1e2a0f54e972fb719af0f4346f025f513e10b25171a45102090b2',
}
EXPECTED = {
    68: (37,75583157), 69: (101,262535303), 70: (85,245440875), 71: (61,293414819),
    72: (217,1091597337), 73: (79,666257559), 74: (102,984476318),
    75: (259,3513054721), 76: (141,2354529813), 77: (169,4094459017),
    78: (324,8806550946), 79: (159,6842821005), 80: (318,15309144618),
}
PRIOR_COUNTS = {51:0,52:0,53:0,54:0,55:2,56:2,57:10,58:2,59:5,60:4,
                61:10,62:10,63:76,64:18,65:27,66:51,67:33}

def coordinates(x, factors):
    out=[]
    for d in factors:
        out.append(x%d);x//=d
    assert x==0
    return tuple(out)

def central_values(case):
    factors=list(map(int,case[0].split(',')))
    N=math.prod(factors)
    assert factors and all(d>=2 for d in factors)
    assert all(factors[i+1]%factors[i]==0 for i in range(len(factors)-1))
    S=list(map(int,case[1:]))
    assert len(S)==5 and S[0]==0 and S==sorted(set(S)) and S[-1]<N
    v=[coordinates(x,factors) for x in S]
    def value(coeff):
        return tuple(sum(c*x[j] for c,x in zip(coeff,v))%d for j,d in enumerate(factors))
    values=[tuple(0 for _ in factors)]
    for i in range(5):
        for j in range(5):
            if i==j:continue
            coeff=[0]*5;coeff[i]=1;coeff[j]=-1;values.append(value(coeff))
    pairs=list(itertools.combinations(range(5),2))
    for P in pairs:
        for Q in pairs:
            if set(P)&set(Q):continue
            coeff=[0]*5
            for i in P:coeff[i]=1
            for i in Q:coeff[i]=-1
            values.append(value(coeff))
    assert len(values)==51 and len(set(values))==51
    return N

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--data',type=Path,default=Path(__file__).resolve().parent)
    parser.add_argument('--solver',type=Path,help='Optional compiled unmodified abelian5exact92.cpp')
    parser.add_argument('--replay-gap',action='store_true',help='Expensive: rerun all284 new cases with --solver')
    args=parser.parse_args()
    data={name:(args.data/name).read_bytes() for name in HASHES}
    for name,b in data.items():
        assert hashlib.sha256(b).hexdigest()==HASHES[name], name
    raw=data['five-minimum81-census-agent35.txt']
    cases=[line.split() for line in raw.decode().splitlines()]
    assert len(cases)==2302 and len({tuple(c) for c in cases})==2302
    orders=[central_values(case) for case in cases]
    census_counts=collections.Counter(orders)
    for n,count in PRIOR_COUNTS.items():assert census_counts[n]==count
    assert sum(census_counts[n] for n in PRIOR_COUNTS)==250
    receipts={}
    runs=[('five-minimum81-gap68-71-agent35.json',68,71),
          ('five-minimum81-prior72-80-agent92.json',72,80)]
    for name,lo,hi in runs:
        a=json.loads(data[name]);current={}
        expected={i for i,n in enumerate(orders) if lo<=n<=hi}
        for row in a['results']:
            i=row['i']
            assert isinstance(i,int) and i in expected and i not in current and i not in receipts
            assert row['case']==cases[i] and row['status']=='UNSAT'
            nodes=row['nodes'];assert isinstance(nodes,int) and 0<nodes<=1000000000
            lines=row['output'].splitlines();assert len(lines)==1
            m=re.fullmatch(r'(.*?) result=UNSAT nodes=(\d+) secs=(\S+)',lines[0])
            assert m and m[1]==' '.join(cases[i]) and int(m[2])==nodes
            assert math.isfinite(float(m[3])) and float(m[3])>=0
            current[i]=row;receipts[i]=row
        assert set(current)==expected
        for n in range(lo,hi+1):
            ids=[i for i in current if orders[i]==n]
            result=(len(ids),sum(current[i]['nodes'] for i in ids))
            assert result==EXPECTED[n] and census_counts[n]==result[0]
            assert a['orders'][str(n)]=={'cases':result[0],'status':{'UNSAT':result[0]},'nodes':result[1]}
    assert len(receipts)==2052 and set(receipts)=={i for i,n in enumerate(orders) if 68<=n<=80}
    assert sum(r['nodes'] for r in receipts.values())==44539865488
    witness=json.loads(data['five-minimum81-witness-agent35.json'])
    N=witness['N'];assert N==81
    A=set(witness['A']);V=set(witness['V']);S=set(witness['S'])
    assert S=={0,1,3,9,27} and len(A)==len(V)==41
    assert all(0<=a<N for a in A|V) and V=={(-a)%N for a in A}
    edges=[(a,v,(a-v)%N) for a in A for v in V if(a-v)%N in S]
    left=collections.Counter(a for a,v,s in edges);right=collections.Counter(v for a,v,s in edges)
    assert all(left[a]==1 for a in A) and all(right[v]==1 for v in V)
    counts=collections.Counter(s for a,v,s in edges)
    assert dict(counts)=={0:1,1:27,3:9,9:3,27:1}
    assert witness['surplus']==len(A)+len(V)-N==1
    assert witness['edge_counts']=={str(s):counts[s] for s in S}
    if args.solver:
        proc=subprocess.run([str(args.solver.resolve()),'census','51','80'],capture_output=True,check=True)
        assert proc.stdout==raw
    if args.replay_gap:
        assert args.solver,'--replay-gap requires --solver'
        for i,case in enumerate(cases):
            if not 68<=orders[i]<=71:continue
            proc=subprocess.run([str(args.solver.resolve()),*case,'1000000000'],capture_output=True,text=True)
            assert proc.returncode==0 and ' result=UNSAT ' in proc.stdout,(i,proc.returncode,proc.stdout,proc.stderr)
    print(json.dumps({'status':'PASS','census_cases':2302,'prior_lower_bound_cases':250,
                      'new_gap_cases':284,'recovered_prior_cases':1768,'checked_receipts':2052,
                      'receipt_nodes':44539865488,'upper_witness_order':81,'upper_witness_surplus':1,
                      'scope':'Receipt coverage and literal upper witness; no DFS-branch or Lean replay claimed.'},sort_keys=True))

if __name__=='__main__':main()

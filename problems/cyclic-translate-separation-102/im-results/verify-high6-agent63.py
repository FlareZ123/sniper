#!/usr/bin/env python3
"""Validate complete six-star census logs against independently generated roots.
Usage: python verify-high6-agent63.py fixed6_0.log fixed6_12920.log fixed6_25840.log
Outputs a deterministic CSV manifest (per 1000-root interval, SHA256 of normalized records).
"""
import sys, hashlib, csv
from itertools import combinations
from collections import Counter
A=(0,1,4,43,54,71,74,85,98,100)
B=(0,2,10,22,34,40,47,55,66,89)
N=102
SETS=[{(x+s)%N for x in t} for t in (A,B) for s in range(N)]
STAR=[i for i,s in enumerate(SETS) if 0 in s]
assert STAR==[0,2,4,17,28,31,48,59,98,101,102,115,138,149,157,164,170,182,194,202]
roots=list(combinations(STAR,6))
assert len(roots)==38760
records={}
for path in sys.argv[1:]:
    n=e=total=0; finished=False
    with open(path) as f:
        for line in f:
            if line.startswith('END '):
                assert not finished
                d=dict((a,b) for a,b in (s.split('=') for s in line.split() if '=' in s))
                i=int(d['root']); assert i not in records and 0<=i<len(roots)
                assert d['sat']=='0' and d['capped']=='0'
                sig=Counter(sum(1<<j for j,v in enumerate(roots[i]) if x in SETS[v]) for x in range(N))
                T=sum(c for s,c in sig.items() if s.bit_count()==3)
                D=sum(c-1 for s,c in sig.items() if s.bit_count()==2)
                good=(sig[63]==1 and all(s==63 or s.bit_count()<=3 for s in sig)
                      and all(c==1 for s,c in sig.items() if s.bit_count()==3)
                      and all(sig[1<<j]>=1 for j in range(6)) and T+D<=3)
                assert int(d['eligible'])==good, (i, d, sig)
                if good: assert (int(d['T']),int(d['D']))==(T,D)
                nodes=int(d['nodes']); assert nodes>=int(good) and (good or nodes==0)
                records[i]=(int(good),T,D,nodes)
                n+=1;e+=good;total+=nodes
                assert int(d['total'])==total
            elif line.startswith('DONE '):
                assert not finished
                d=dict(s.split('=') for s in line.split()[1:])
                assert (int(d['roots']),int(d['eligible']),int(d['total']),int(d['sat']))==(n,e,total,0)
                finished=True
            else:
                raise AssertionError(('unexpected line',line))
    assert finished
assert set(records)==set(range(len(roots)))
w=csv.writer(sys.stdout,lineterminator='\n');w.writerow(['start','end_exclusive','roots','eligible','nodes','sha256_normalized_records'])
for start in range(0,len(roots),1000):
    end=min(start+1000,len(roots)); rr=[records[i] for i in range(start,end)]
    raw=''.join(f'{i},{e},{t},{d},{n}\n' for i,(e,t,d,n) in zip(range(start,end),rr)).encode()
    w.writerow([start,end,end-start,sum(r[0] for r in rr),sum(r[3] for r in rr),hashlib.sha256(raw).hexdigest()])
print('TOTAL',len(records),sum(r[0] for r in records.values()),sum(r[3] for r in records.values()),file=sys.stderr)

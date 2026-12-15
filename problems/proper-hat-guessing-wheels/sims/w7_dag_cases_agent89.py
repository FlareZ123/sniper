#!/usr/bin/env python3
"""Case catalogue and independent literal model checker for the DAG repair lane."""
from itertools import combinations
import argparse
import json
from pathlib import Path
P=list(combinations(range(8),2))
G=[i for i,(h,k) in enumerate(P) if h^k!=4]
TR=[[P.index(tuple(sorted((h^t,k^t)))) for h,k in P] for t in range(8)]
HARD={8193,4194305,4202496}
def canon(ids):return min(sum(1<<TR[t][i] for i in ids) for t in range(8))
def cases(n=2):return sorted({canon(ids) for ids in combinations(G,n)})
def seqs(D,n):
    if n==0:yield ()
    else:
        for p in seqs(D,n-1):
            for x in D:
                if not p or x!=p[-1]:yield p+(x,)
def verify(prefix,log):
    pos={int(x) for l in Path(log).read_text().splitlines() if l.startswith('v ') for x in l.split()[1:] if int(x)>0}
    assert pos or 's SATISFIABLE' in Path(log).read_text()
    table=[]
    with open(prefix+'.options') as f:
        for v in range(448):
            k,n=map(int,next(f).split());assert v==k
            choices=[list(map(int,next(f).split())) for _ in range(n)]
            chosen=[o[1:] for o in choices if o[0]==0 or o[0] in pos]
            assert len(chosen)==1
            g=chosen[0];assert len(g)==8
            i,a,b=v//64,(v//8)%8,v%8
            for h,x in enumerate(g):
                if h in (a,b):assert x==-1
                else:assert 0<=x<8 and x not in (h,a,b)
            table.append(g)
    bad={};total=0
    for h,k in P:
        D=[x for x in range(8) if x not in (h,k)]
        count=0;examples=[]
        for w in seqs(D,7):
            if w[0]==w[-1]:continue
            total+=1
            if all(table[64*i+8*w[(i-1)%7]+w[(i+1)%7]][g]!=w[i] for i in range(7) for g in (h,k)):
                count+=1
                if len(examples)<5:examples.append(w)
        if count:bad[f'{h}{k}']={'count':count,'examples':examples}
    assert total==2187360
    result={'checked':total,'bad':bad,'table':table}
    Path(prefix+'.literal.json').write_text(json.dumps(result,indent=2)+'\n')
    print('LITERAL CHECK',total,'bad pairs',len(bad),'bad words',sum(v['count'] for v in bad.values()))
    return not bad
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--list',type=int)
    p.add_argument('--verify',nargs=2)
    a=p.parse_args()
    if a.list is not None:
        c=cases(a.list)
        if a.list==2:assert len(c)==48 and HARD<=set(c)
        for mask in c:print(mask,mask if mask in HARD else 0)
    if a.verify:verify(*a.verify)
if __name__=='__main__':main()

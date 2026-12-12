#!/usr/bin/env python3
"""Deterministic partition of canonical two-mark anchors and bounded table replay."""
from pathlib import Path
from itertools import permutations
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
import argparse, hashlib, subprocess

MASK = 32776
EXPECTED = '0f57eeb2c2c10ce2aee95a64b98692df132d9e1633d4d247c1de88a0b6ac27eb'
P = list(permutations(range(5)))
W = [tuple(zip((-1,)+p[:-1],p,p[1:]+(-1,))) for p in P]
V = sorted({v for w in W for v in w})
ix = {v:i for i,v in enumerate(V)}
S = [tuple(ix[v] for v in w) for w in W]
stars = [[s for s,w in enumerate(S) if v in w] for v in range(100)]
T = [ix[t] for t in permutations(range(5),3)]
marks = [v for j,v in enumerate(T) if MASK >> j & 1]
wi = sorted({u for v in marks for s in stars[v] for u in S[s][1:4] if u != v})

def partition(path):
    raw=Path(path).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==EXPECTED
    groups=defaultdict(list)
    for line in raw.decode().splitlines():
        i,w=line.split(); assert len(w)==100 and set(w)<=set('012-')
        t=[]
        for v in marks:
            s=S[stars[v][0]]
            t.extend(sorted((w[v],w[s[0]],w[s[4]])))
        groups[(''.join(w[v] for v in wi),tuple(t))].append(line+'\n')
    g=[groups[k] for k in sorted(groups)]
    assert len(g)==1100 and sum(map(len,g))==25940
    assert sorted(x for a in g for x in a)==sorted(raw.decode().splitlines(keepends=True))
    return g

def main():
    p=argparse.ArgumentParser(); p.add_argument('words');p.add_argument('out');p.add_argument('--solver',default='./tablearc41');p.add_argument('--first',type=int,default=0);p.add_argument('--last',type=int,default=1100);p.add_argument('--budget',type=int,default=100000);p.add_argument('--workers',type=int,default=2);p.add_argument('--mode',type=int,default=1);p.add_argument('--partition-only',action='store_true'); a=p.parse_args()
    assert 0<=a.first<a.last<=1100 and a.budget>0 and a.workers>0
    g=partition(a.words); out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    for n in range(a.first,a.last): (out/f'{n:04}.words').write_text(''.join(g[n]))
    if a.partition_only: return
    def run(n):
        f=out/f'{n:04}.words';o=out/f'{n:04}.txt'
        s=subprocess.run([a.solver,str(MASK),str(f),str(o),str(a.budget),str(a.mode)],check=True,text=True,capture_output=True).stdout.strip()
        rows=[tuple(map(int,l.split())) for l in o.read_text().splitlines()]
        assert [i for i,b in rows]==[int(l.split()[0]) for l in g[n]] and all(b in (0,1) for i,b in rows)
        q=s.split(); assert q[:5]==['rows',str(len(rows)),'remain',str(sum(b for i,b in rows)),'nodes'] and len(q)==6
        return n,rows,int(q[5])
    with ThreadPoolExecutor(max_workers=a.workers) as e: result=list(e.map(run,range(a.first,a.last)))
    rows=sorted(x for n,r,k in result for x in r)
    receipt=''.join(f'{i} {b}\n' for i,b in rows)
    (out/'receipt.txt').write_text(receipt)
    left={i for i,b in rows if b}; (out/'residual.words').write_text(''.join(l for l in Path(a.words).read_text().splitlines(keepends=True) if int(l.split()[0]) in left))
    print('groups',a.first,a.last,'rows',len(rows),'remaining',len(left),'excluded',len(rows)-len(left),'nodes',sum(k for n,r,k in result),'sha256',hashlib.sha256(receipt.encode()).hexdigest())
    for n,r,k in result: print(f'{n:04} {len(r)} {sum(b for i,b in r)} {k}')
if __name__=='__main__':main()

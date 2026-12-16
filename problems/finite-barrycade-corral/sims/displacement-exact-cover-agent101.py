#!/usr/bin/env python3
"""Exact cover model for the full even displacement array."""
from itertools import combinations
import sys

def cnf(H,path):
    assert H>=2 and not H%2
    M=H//2;T=H-1
    groups=[[[] for _ in range(H)] for _ in range(T)]
    cols=[[[] for _ in range(H)] for _ in range(T)]
    rows=[[[] for _ in range(H)] for _ in range(H)]
    v=0
    for t in range(T):
        for s in range(H):
            for y in range((1-s//M)*M,(2-s//M)*M):
                v+=1; groups[t][s].append(v);cols[t][y].append(v);rows[(s+t)%H][abs(y-s)].append(v)
    G=[g for q in (groups,cols,rows) for r in q for g in r if g]
    C=sum(1+len(g)*(len(g)-1)//2 for g in G)
    with open(path,'w') as f:
        f.write(f'p cnf {v} {C}\n')
        for g in G:
            f.write(' '.join(map(str,g))+' 0\n')
            for a,b in combinations(g,2):f.write(f'-{a} -{b} 0\n')
    print(v,C,flush=True)

def decode(H,log):
    with open(log) as f:val={int(x) for l in f if l.startswith('v ') for x in l.split()[1:] if int(x)>0}
    M=H//2;v=0;P=[]
    for t in range(H-1):
        p=[]
        for s in range(H):
            ys=[]
            for y in range((1-s//M)*M,(2-s//M)*M):
                v+=1
                if v in val:ys.append(y)
            assert len(ys)==1,(t,s,ys)
            p.append(ys[0])
        assert sorted(p)==list(range(H));P.append(p)
    for i in range(H):assert sorted(abs(P[t][(i-t)%H]-(i-t)%H) for t in range(H-1))==list(range(1,H))
    for p in P:print(*p)

if __name__=='__main__':
    H=int(sys.argv[1]); (decode if sys.argv[2]=='decode' else cnf)(H,sys.argv[3] if sys.argv[2]=='decode' else sys.argv[2])

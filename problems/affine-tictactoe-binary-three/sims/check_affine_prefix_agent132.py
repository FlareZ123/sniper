"""Independent exact checker for the truncated-profile affine game certificate.
No RREF construction or representative-selection code is imported.
"""
from itertools import combinations
from collections import Counter
from pathlib import Path
import sys

MASK = (1 << 32) - 1

def need(ok, message):
    if not ok:
        raise ValueError(message)

def points(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b

# Codimension-two dual description; 155 directions, four cosets each.
flats = sorted({sum(1 << p for p in range(32)
                    if (p & u).bit_count() % 2 == i and (p & v).bit_count() % 2 == j)
                for u,v in combinations(range(1,32),2) for i in range(2) for j in range(2)})
need(len(flats) == 620 and all(f.bit_count() == 8 for f in flats), 'flat census')
need(all(sum(bool(f & (1 << p)) for f in flats) == 155 for p in range(32)), 'incidence')

def profile(a,b,depth):
    free = MASK ^ (a|b)
    scores = [[0]*(depth+1) for _ in range(32)]
    viable = False
    for f in flats:
        if f & b: continue
        r = (f & free).bit_count()
        need(r != 0, 'Maker has a flat')
        if r > 16-a.bit_count(): continue
        viable = True
        for p in points(f & free):
            scores[p][0] += 1 << (8-r)
            if r <= depth: scores[p][r] += 1
    return free, viable, scores

def pullback(a,b,packed):
    need(0 <= packed < 1<<30, 'map range')
    # Construct images of each affine basis coset by doubling the list.
    v = [packed & 31]
    for i in range(5):
        col = (packed >> (5*(i+1))) & 31
        v += [p ^ col for p in v]
    need(len(set(v)) == 32, 'singular affine map')
    aa = bb = 0
    for i,p in enumerate(v):
        if a >> p & 1: aa |= 1 << i
        if b >> p & 1: bb |= 1 << i
    return aa | (bb << 32)

def check_certificate(path):
    rows = {}
    with open(path, encoding='ascii') as f:
        need(f.readline().strip() == 'affine-prefix-dag-v1 2', 'header')
        for line in f:
            tok = line.split(); need(len(tok) >= 2 and len(tok)%2 == 0, 'row shape')
            key = int(tok[0],16); need(0 <= key < 1<<64 and key not in rows, 'node key')
            rows[key] = (tok[1], tuple(int(v,16) for v in tok[2:]))
    # Starting at the empty root, require exact closure for every allowed move.
    seen={0}; pending=[0]; counts=Counter(); edges=0; ties=0
    for key in pending:
        need(key in rows, 'absent child')
        a,b = key & MASK,key >> 32; na,nb = a.bit_count(),b.bit_count()
        need(not a&b and 0 <= nb <= na <= 16 and na-nb in (0,1), 'ownership')
        free,viable,scores = profile(a,b,2)
        tag,data=rows[key]; counts[tag]+=1
        if not viable:
            need(tag=='T' and not data, 'terminal'); continue
        maker = na==nb
        need(tag==('M' if maker else 'G'), 'turn')
        allowed=set(points(free)); need(bool(allowed), 'empty move set')
        if not maker:
            best=max(scores[p] for p in allowed)
            allowed={p for p in allowed if scores[p]==best}; ties+=len(allowed)>1
        actual=data[::2]; need(len(actual)==len(allowed) and set(actual)==allowed, 'move coverage')
        for p,m in zip(actual,data[1::2]):
            q=pullback(a|(1<<p) if maker else a,b if maker else b|(1<<p),m)
            need(q in rows and q.bit_count()==na+nb+1, 'child or rank')
            if q not in seen:seen.add(q);pending.append(q)
            edges+=1
    need(len(seen)==len(rows),'unreachable nodes')
    need((len(seen),edges,counts['T'],counts['M'],counts['G'],ties)==(177688,687316,1546,52636,123506,35803),'unexpected census')
    print('PASS independent depth-2 DAG:',len(seen),edges,dict(counts),ties)

WITNESSES={
 0:([0,1,2,4,3,6,7,5,8,16,22,30,27,13,19,9,15,23,29,25,26,20,18,11,21],[0,7,8,15,18,21,26,29]),
 1:([0,1,2,4,3,6,7,5,8,16,14,22,18,21,19,25,29,31,20,23,27,26,13,17,28,12,15],[0,7,8,15,19,20,27,28])}

def check_witnesses():
    for depth,(moves,flat) in WITNESSES.items():
        a=b=0
        for t,p in enumerate(moves):
            free,viable,scores=profile(a,b,depth)
            need(viable and free & (1<<p),'illegal or premature terminal')
            if t%2:
                need(scores[p]==max(scores[q] for q in points(free)),'not a maximizing reply')
                b|=1<<p
            else:a|=1<<p
        f=sum(1<<p for p in flat)
        need(f in flats and a&f==f,'missing final Maker flat')
        print('PASS literal losing play, depth',depth,':',moves,'flat',flat)

if __name__=='__main__':
    check_witnesses()
    if len(sys.argv)==2:check_certificate(Path(sys.argv[1]))

#!/usr/bin/env python3
"""Complete canonical interior-only anchor partition for exact endpoint masks.
Only the residual interior pairs of marked stars are fixed. Endpoint colours
and marked-centre colours are left unconstrained. All valid completions map
into one row by a label/reflection and global-colour symmetry fixing the mask.
"""
from itertools import permutations, product
from pathlib import Path
import argparse, hashlib
P=list(permutations(range(5)))
W=[tuple(zip((-1,)+p[:-1],p,p[1:]+(-1,))) for p in P]
V=sorted({v for w in W for v in w}); ix={v:i for i,v in enumerate(V)}
S=[tuple(ix[v] for v in w) for w in W]
ST=[[s for s,w in enumerate(S) if v in w] for v in range(100)]
T=[ix[t] for t in permutations(range(5),3)]
F=set(tuple(sorted((s,t))) for star in ST for s in star for t in star if s!=t)
assert len(V)==100 and len(F)==1260 and all(len(st)==6 for st in ST)

def local(v):
    pairs=[tuple(u for u in S[s][1:4] if u!=v) for s in ST[v]]
    assert len(pairs)==6 and all(len(p)==2 for p in pairs)
    Q=sorted({u for p in pairs for u in p}); assert len(Q)==8
    out=[]
    for w in product(range(3),repeat=8):
        d=dict(zip(Q,w))
        if len({tuple(sorted(d[u] for u in p)) for p in pairs})==6:out.append(d)
    assert len(out)==24
    return out

def anchors(mask):
    assert 0<mask<1<<60
    marked={T[j] for j in range(60) if mask>>j&1}
    # The target size-two matching masks never share a compatible seat.
    assert all(sum(v in marked for v in s)<=1 for s in S)
    rows=[{}]
    for v in sorted(marked):
        rows=[a|b for a in rows for b in local(v) if all(u not in a or a[u]==c for u,c in b.items())]
    if not rows:return [],0,0
    Q=sorted(rows[0]);assert all(sorted(d)==Q for d in rows) and not marked.intersection(Q)
    acts=[]
    for p in P:
        for rev in (0,1):
            g=[ix[tuple(-1 if x==-1 else p[x] for x in (v[::-1] if rev else v))] for v in V]
            if {g[v] for v in marked}!=marked:continue
            assert {g[v] for v in Q}==set(Q)
            acts.append(g)
    cols=list(permutations(range(3)))
    canon=set()
    for d in rows:
        # g is a bijection of Q and the stabilizer contains all inverses.
        t=min(tuple(c[d[g[v]]] for v in Q) for g in acts for c in cols)
        canon.add(t)
    out=[]
    for i,t in enumerate(sorted(canon)):
        d=dict(zip(Q,t));out.append(f'{i} '+''.join(str(d[v]) if v in d else '-' for v in range(100)))
    return out,len(rows),len(acts)

def main():
    p=argparse.ArgumentParser();p.add_argument('mask',type=int);p.add_argument('out',type=Path);a=p.parse_args()
    rows,raw,stab=anchors(a.mask);a.out.write_text(''.join(x+'\n' for x in rows))
    print('INTERIOR',a.mask,'raw',raw,'stabilizer',stab,'canonical',len(rows),'sha256',hashlib.sha256(a.out.read_bytes()).hexdigest())
if __name__=='__main__':main()

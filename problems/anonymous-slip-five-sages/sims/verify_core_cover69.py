#!/usr/bin/env python3
"""Independent exact coverage of canonical failed anchor words by certified core orbits.
Inputs are shard prefixes: each prefix.cores has one 100-character core per line;
prefix.fails has '<canonical index> <100-character anchor>' per line.
No solver or claimed numeric receipt is trusted by this checker. The separate
LRAT replay must accept the disjunction of each supplied .cores file.
"""
from itertools import permutations, combinations
from pathlib import Path
import sys
P=list(permutations(range(5))); V=sorted({((-1,)+p+(-1,))[i:i+3] for p in P for i in range(5)})
VI={v:i for i,v in enumerate(V)}; SV=[tuple(VI[((-1,)+p+(-1,))[i:i+3]] for i in range(5)) for p in P]
VS=[tuple(s for s,row in enumerate(SV) if v in row) for v in range(100)]
FF=sorted({(s,t) for ss in VS for s,t in combinations(ss,2)})
TR=list(permutations(range(5),3)); COL=list(permutations('012'))
ACT=[tuple(VI[tuple(g[i] if i>=0 else -1 for i in (v[::-1] if rev else v))] for v in V) for g in P for rev in (0,1)]
assert len(V)==100 and len(FF)==1260 and all(len(ss)==6 for ss in VS)

def normalize(x):
    d={};return tuple(d.setdefault(c,len(d)) for c in x)

def main(mask,prefixes):
    mark={VI[t] for j,t in enumerate(TR) if mask>>j&1};assert len(mark)==2
    stab=[g for g in ACT if {g[v] for v in mark}==mark]
    W=sorted({v for m in mark for s in VS[m] for v in SV[s]});ws=set(W)
    assert len(W)==36 and len(stab)=={18:4,20:2}[mask]
    fixed=[]
    for s,t in FF:
        a=set(SV[s])-set(SV[t]);b=set(SV[t])-set(SV[s]);assert len(a)==len(b)
        if a|b<=ws:fixed.append((a,b))
    def valid(w):
        assert len(w)==100 and set(w)<=set('-012') and {v for v,c in enumerate(w) if c!='-'}==ws
        for m in mark:
            pairs={tuple(sorted((w[SV[s][0]],w[SV[s][4]]))) for s in VS[m]};assert len(pairs)==1
            residual={tuple(sorted(w[v] for v in SV[s][1:4] if v!=m)) for s in VS[m]};assert len(residual)==6
        nw=tuple(int(w[v]) for v in W);assert nw==normalize(w[v] for v in W)
        assert all(nw<=normalize(w[g[v]] for v in W) for g in stab)
        assert all(sorted(w[v] for v in a)!=sorted(w[v] for v in b) for a,b in fixed)
    allwords=set();allids=set();total=0
    for p in prefixes:
        rows=[]
        for l in Path(p+'.fails').read_text().splitlines():
            id,w=l.split();id=int(id);valid(w);assert w not in allwords and id not in allids
            allwords.add(w);allids.add(id);rows.append(w)
        B={(v,c):0 for v in W for c in '012'}
        for i,w in enumerate(rows):
            for v in W:B[v,w[v]]|=1<<i
        target=(1<<len(rows))-1;covered=0;num=0;orbits=0
        for core in Path(p+'.cores').read_text().splitlines():
            assert len(core)==100 and set(core)<=set('-012') and all(core[v]=='-' for v in range(100) if v not in ws)
            lits=[(v,int(core[v])) for v in W if core[v]!='-'];num+=1
            for g in stab:
                for col in COL:
                    hits=target;orbits+=1
                    for v,c in lits:
                        hits &= B[g[v],col[c]]
                        if not hits:break
                    covered |= hits
        assert covered==target,(p,covered.bit_count(),len(rows))
        total+=len(rows)
        print(f'{p}: {len(rows)} distinct nonforced canonical anchors, {num} checked-core inputs, {orbits} orbit tests, coverage PASS')
    print(f'MASK {mask}: total {total} distinct nonforced canonical anchors covered; proof check separate')
if __name__=='__main__':main(int(sys.argv[1]),sys.argv[2:])

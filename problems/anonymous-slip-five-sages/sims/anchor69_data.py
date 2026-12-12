#!/usr/bin/env python3
"""Deterministic geometry for the exact five-sage mask-18/20 obstruction."""
from itertools import permutations, combinations
P=list(permutations(range(5))); PI={p:i for i,p in enumerate(P)}
W=[[((-1,)+p+(-1,))[i:i+3] for i in range(5)] for p in P]
V=sorted({v for w in W for v in w}); VI={v:i for i,v in enumerate(V)}
SV=[tuple(VI[v] for v in w) for w in W]; VS=[[s for s,w in enumerate(SV) if v in w] for v in range(100)]
FF=sorted({(s,t) for vs in VS for s,t in combinations(vs,2)})
TR=list(permutations(range(5),3)); TV=[VI[t] for t in TR]
ACT=[tuple(VI[tuple(g[i] if i>=0 else -1 for i in (v[::-1] if rev else v))] for v in V) for g in P for rev in (0,1)]
assert len(P)==120 and len(V)==100 and len(FF)==1260 and all(len(v)==6 for v in VS)
def emit(name,rows):
 print(f'constexpr int {name}[{len(rows)}][{len(rows[0])}] = {{')
 for row in rows: print(' {'+','.join(map(str,row))+'},')
 print('};')
emit('SV',SV);emit('VS',VS);emit('FF',FF);emit('ACT',ACT)
print('constexpr int TV[60] = {'+','.join(map(str,TV))+'};')

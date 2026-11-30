#!/usr/bin/env python3
"""Replay prior census, then apply Agent 38's two new Q10 repair theorems."""
import contextlib, io, json, runpy
from collections import Counter
from pathlib import Path
with contextlib.redirect_stdout(io.StringIO()):
    ns=runpy.run_path(str(Path(__file__).with_name('removable-profile-sieve-agent32.py')))
refine=ns['refine']
g=refine.__globals__
old=g['rho_lower']
def lower(n,s,Omax,alpha,tau):
    rho=old(n,s,Omax,alpha,tau)
    if rho is not None and n==10:
        if alpha==4 and tau>=8:rho=max(rho,6)
        if tau>=6 and g['ball_size_lower'](n,s,Omax,alpha)>=6:rho=max(rho,5)
    return rho
g['rho_lower']=lower
records=[]
for k,expected in [(120,(0,0)),(121,(501,2323))]:
    rows=refine(g['base'].profiles(10,k,62),10,62)
    counts=(len(rows),sum(len(r[-1]) for r in rows))
    assert counts==expected,(k,counts)
    records.append(dict(size=k,profiles=counts[0],repair_tuples=counts[1],
                        parities={f'{a}+{b}':v for (a,b),v in sorted(Counter(tuple(r[5:7]) for r in rows).items())}))
print(json.dumps(records,indent=2))

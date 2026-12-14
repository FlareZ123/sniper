"""Generate rational witnesses; final verification uses integers only."""
from pathlib import Path
import json
import math

base=Path(__file__).parent
den=10**6
bound=87
path_upper=[math.ceil(2*math.cos(math.pi/(r+1))*den) for r in range(1,bound+1)]
pivot_lower=[]
argmin=[]
for n in range(1,bound+1):
    candidates=[]
    for r in range(1,n+1):
        a=48*den-15*path_upper[r-1]
        if r==n:
            value=a//2
        else:
            p=pivot_lower[n-r-1]
            value=(a*p-50*den*den)//(2*p)
        candidates.append((value,r))
    value,r=min(candidates)
    assert value>0
    pivot_lower.append(value)
    argmin.append(r)
record={'format':'anisotropic-grid-lower-bound-v1','denominator':den,
        'support_bound':bound,'path_adjacency_upper_numerators':path_upper,
        'composition_pivot_lower_numerators':pivot_lower,
        'statement':'24 D - 10 H - 15 V is strictly positive on every nonzero real array with at most 87 nonzero entries'}
(base/'comparable-grid-lower-bound96.json').write_text(json.dumps(record,indent=2)+'\n')
print({'last_pivot_lower':pivot_lower[-1],'denominator':den,'minimum_pivot_lower':min(pivot_lower)})

from itertools import combinations_with_replacement
from math import comb,prod
for q in (4,5):
    H=16
    p=list(combinations_with_replacement(range(1,H//2),q))
    if q==4:
        g=[k for k in p if sum((x-1)*(H-x) for x in k)<=(q-1)*H*H//4]
    else:
        g=[k for k in p if any(sum(comb(s-2*(x-1),2)+x-1 for x in k)>=comb(s,2) for s in range(2*max(k),H+1))]
    m=[k for k in g if not any(w!=k and all(a<=b for a,b in zip(k,w)) for w in g)]
    print(q,len(p),len(g),len(m),[(tuple(x+1 for x in k),(2 if q==4 else 1)*prod(x+1 for x in k)) for k in m])
    assert (len(p),len(g),len(m),max((2 if q==4 else 1)*prod(x+1 for x in k) for k in m))==((210,198,4,4096) if q==4 else (462,443,7,14336))

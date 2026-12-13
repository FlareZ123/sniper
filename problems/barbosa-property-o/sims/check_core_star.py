"""Exhaustive k<=4 check of the one-external-vertex universality lemma."""
from itertools import permutations, product
from math import factorial

def audit(k):
    core=tuple(range(k)); outside=k; ps=list(permutations(core))
    # For each missing core vertex, each orientation gives a bit mask on
    # (core order, insertion slot). Include the possibility of no edge.
    masks=[]
    for i in core:
        m=[0]
        for e in permutations([v for v in core if v!=i]+[outside]):
            mask=0
            for j,p in enumerate(ps):
                for s in range(k+1):
                    q=p[:s]+(outside,)+p[s:]
                    if tuple(v for v in q if v!=i)==e:
                        mask |= 1 << (j*(k+1)+s)
            m.append(mask)
        masks.append(m)
    allslots=(1<<(k+1))-1
    count=0; best=factorial(k)+1
    for choices in product(*masks):
        u=0
        for x in choices: u|=x
        universal=0
        for j in range(len(ps)):
            universal+=int((u >> (j*(k+1)))&allslots == allslots)
        assert universal<=1,(k,choices)
        if universal:
            best=min(best,sum(x!=0 for x in choices))
        count+=1
    assert best==(k+2)//2
    print('k',k,'edge orientation/omission choices',count,'max universal orders <=1, min edges',best)

for k in range(2,5): audit(k)

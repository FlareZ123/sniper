from itertools import product
from functools import lru_cache

N = ((2,3,4),(2,3,4),(0,1,5),(0,1,6),(0,1,7),(2,8,9),
     (3,8,20),(4,8,11),(5,6,7),(5,11,12),(13,14,20),(7,9,12),
     (9,11,19),(10,14,17),(10,13,18),(17,18,19),(17,18,19),
     (15,16,13),(15,16,14),(15,16,12),(6,10))
assert all(i in N[j] for i in range(21) for j in N[i])
C = (5,6,7,8,9,10,11,12,13,14,20)
L = ((0,1),(2,3,4),(5,6,7))
R = ((15,16),(17,18,19),(13,14,12))

def feasible(bit, neighbors, dom):
    return neighbors >= 1 + bit if dom else bit == 0 or neighbors == 2

@lru_cache(None)
def cap(pivot, leaf, dom):
    aopts=[]
    for a in range(3):
        if a and not feasible(1,sum(leaf),dom): continue
        if a<2 and not feasible(0,sum(leaf),dom): continue
        if all(feasible(l,a+p,dom) for l,p in zip(leaf,pivot)):
            aopts.append(a)
    if not aopts: return None
    a=(min if dom else max)(aopts)
    return a+sum(leaf),a

def table(dom, exterior):
    opt=[None,None]
    witness=[None,None]
    count=[0,0]
    for b in product((0,1),repeat=len(C)):
        d=dict(zip(C,b))
        for left,right in product(product((0,1),repeat=3),repeat=2):
            v=cap(tuple(d[i] for i in L[2]),left,dom)
            w=cap(tuple(d[i] for i in R[2]),right,dom)
            if v is None or w is None: continue
            state=d|dict(zip(L[1],left))|dict(zip(R[1],right))
            if not all(feasible(state[i],sum(state[j] for j in N[i])+(exterior if i==20 else 0),dom) for i in C):continue
            z=d[20]; count[z]+=1
            cost=sum(b)+v[0]+w[0]
            if opt[z] is None or (cost<opt[z] if dom else cost>opt[z]):
                opt[z]=cost
                witness[z]=sorted([i for i in state if state[i]]+list(L[0][:v[1]])+list(R[0][:w[1]]))
    for z,sel in enumerate(witness):
        if sel is None: continue
        assert len(sel)==opt[z] and int(20 in sel)==z
        assert all(feasible(int(i in sel),sum(j in sel for j in N[i])+(exterior if i==20 else 0),dom) for i in range(21))
    return opt,witness,count

if __name__=='__main__':
    for dom,ext in [(False,0),(True,0),(True,1)]:
        t=table(dom,ext)
        print(dom,ext,*t,sep='\n')
        assert t[0]==([12,13] if not dom else [13,14] if ext==0 else [13,13])

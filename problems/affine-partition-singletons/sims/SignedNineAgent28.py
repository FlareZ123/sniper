"""Exact saturation obstruction for E13, b9. Python 3, no dependencies."""
from itertools import combinations
from DirectionGap1315Agent28 import orbits

q=17
P=[(x,y) for x in range(q) for y in range(q)]
inv=[0]+[pow(i,-1,q) for i in range(1,q)]
def direction(p,r):
    x=(r[0]-p[0])%q
    y=(r[1]-p[1])%q
    return 17 if x==0 else y*inv[x]%q

def noncollinear():
    base=[(0,0),(1,0),(0,1)]
    B0={0,16,17}
    nodes=0
    hits=[]
    sizes={}
    for bb in combinations(sorted(set(range(18))-B0),2):
        B=B0|set(bb)
        cand=[p for p in P if p not in base and all(direction(p,r) in B for r in base)]
        n=len(cand)
        sizes[n]=sizes.get(n,0)+1
        adj=[sum(1<<j for j,r in enumerate(cand) if i!=j and direction(p,r) in B)
             for i,p in enumerate(cand)]
        def dfs(mask,chosen):
            nonlocal nodes
            nodes+=1
            if len(chosen)==6:
                hits.append((B,base+[cand[i] for i in chosen]))
                return
            while mask.bit_count()>=6-len(chosen):
                bit=mask&-mask
                mask^=bit
                i=bit.bit_length()-1
                dfs(mask&adj[i],chosen+[i])
        dfs((1<<n)-1,[])
    assert sizes=={6:36,7:54,8:15}
    assert nodes==294
    assert not hits
    print("Noncollinear: masks",sum(sizes.values()),"candidates",sizes,"nodes",nodes,"hits",len(hits))

def collinear():
    O9,O4=orbits(9),orbits(4)
    assert (len(O9),len(O4))==(95,11)
    hist={}
    for A in O9:
        C=set(range(17))-set(A)
        for B in O4:
            n=sum(all((a*x+b)%17 in C for x in B)
                  for a in range(1,17) for b in range(17))
            hist[n]=hist.get(n,0)+1
    assert max(hist)==16
    assert sum(hist.values())==1045
    print("Collinear: orbit pairs",sum(hist.values()),"eligible maps maximum",max(hist),"hist",sorted(hist.items()))

if __name__=="__main__":
    noncollinear()
    collinear()

"""Independent exact check of the K_(2,3) crossing quotient."""
from fractions import Fraction as F
from itertools import combinations
from cap2_agent37 import solve

def R(n,edges,a,b):
    ids=[i for i in range(n) if i!=b]
    ix={i:j for j,i in enumerate(ids)}
    L=[[F(0)]*(n-1) for _ in ids]
    for i,j,c in edges:
        if i!=b:L[ix[i]][ix[i]]+=c
        if j!=b:L[ix[j]][ix[j]]+=c
        if i!=b and j!=b:
            L[ix[i]][ix[j]]-=c;L[ix[j]][ix[i]]-=c
    return solve(L)[ix[a]][ix[a]]

def check():
    # Quotient on A's two terminals, three B ports and six B bulk vertices.
    # A is represented by conductance 1/r. All other edges are unit.
    for r in (F(1,20),F(1,3),F(1,2),F(1),F(2),F(17,3)):
        edges=[(0,1,1/r)]+[(i,j,F(1)) for i in (0,1) for j in (2,3,4)]
        edges += [(i,j,F(1)) for i,j in combinations(range(2,11),2) if not (i<5 and j<5)]
        assert R(11,edges,0,2)==(5*r+2)/(4*(3*r+2))
        assert R(11,edges,2,5)==F(25,108)
        assert R(11,edges,5,6)==F(2,9)
        assert R(11,edges,2,3)==F(1,4)
    print("EXACT_QUOTIENT_REGRESSION",6,flush=True)
if __name__=="__main__":check()

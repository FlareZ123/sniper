"""Necessary projected-histogram packing bound; exact integer bins only."""
from pathlib import Path
from itertools import combinations_with_replacement
from math import comb
from functools import lru_cache
from rank3_templates import FORMS
from rank3 import evalF
from templates import F as F2
import sys

FT2=[[[F2(u,v,mode) for v in range(4)] for u in range(4)] for mode in ('alt','nonalt1','nonalt20','nonalt21')]
FT2.append([[u&v for v in range(4)]for u in range(4)])
FT3=[[[evalF(vals,list(combinations_with_replacement(range(s),2)),u,v) for v in range(8)]for u in range(8)] for s,vals in FORMS]

@lru_cache(None)
def bound(p,L,R):
    if L<=R:return 10**9
    if p==1:return 1
    width=1+(L-R-1)//(p//2)
    if width<=1:return comb(L+p-1,p-1)
    lo=max(0,(L-p*(width-1)+width-1)//width)
    hi=L//width
    return sum(comb(k+p-1,p-1) for k in range(lo,hi+1))

def reject(parts,three):
    mode,_,_,_,_,n,m,score=parts[:8];q=8 if three else 4;B=parts[8:8+q*q];A=parts[8+q*q:8+q*q+q];F=(FT3 if three else FT2)[mode];R=(n-1)//2
    pop=[A[u]+sum(B[q*v+u]for v in range(q))for u in range(q)]
    M=[sum(B[q*v:q*v+q])for v in range(q)]
    G=[g for g in range(q)if M[g]];U=[u for u in range(q)if pop[u]]
    mass=[[0]*q for _ in range(q)]
    for u in U:
        for v in U:mass[u][F[u][v]]+=pop[v]
    for mask in range(1,1<<len(G)):
        group=[g for j,g in enumerate(G)if mask>>j&1];p=sum(M[g]for g in group)
        if p>5:continue
        vals=[(sum(mass[u][g]for g in group),pop[u])for u in U]
        for L in {L for L,k in vals if L>R}:
            need=sum(k for mass,k in vals if mass>=L)
            if need>bound(p,L,R):return (p,L,R,need,bound(p,L,R),group)
    return None

if __name__=='__main__':
    path=Path(sys.argv[1]);three=path.name.startswith('rank3-');total=passed=0
    with path.open()as f,Path(str(path)+'.project').open('w')as out:
        for line in f:
            total+=1;parts=list(map(int,line.split()));r=reject(parts,three)
            if r is None:out.write(line);passed+=1
    print(path,'TOTAL',total,'PASS',passed,'EXCLUDED',total-passed,flush=True)

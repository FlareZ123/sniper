#!/usr/bin/env python3
"""Exact certificate of the failed pointwise Hodge inequality, eight blocks."""
from itertools import combinations
L=8
U={0,1}|set(range(2,2*L-2,2))
H=[sum(i<2*k for i in U)-k for k in range(L+1)]
assert H==[0]+[1]*(L-1)+[0]
rows=[[-1,-2,-2,-1,2,4,5],[-3,-3,-2,1,3,4],[-5,-4,-1,1,2],[-6,-4,-2,-1],[-5,-3,-2],[-3,-2],[-1]]
G={(p,q):v for p,row in enumerate(rows) for q,v in enumerate(row,p+1)}
moves=[]
for i in sorted(U):
    for j in range(i+1,2*L):
        if j in U: continue
        cuts={k for k in range(1,L) if i<2*k<=j and H[k]==1}
        if cuts: moves.append((i,j,cuts,G[i//2,j//2]))
norm=sum(g*g for _,_,_,g in moves)
form=2*sum(g*h for (i,j,S,g),(p,q,T,h) in combinations(moves,2)
           if i!=p and j!=q and S&T)
defect=(L-1)*norm+form
assert (len(moves),norm,form,defect)==(43,394,-2824,-66)
print("PASS: moves=43, norm=394, residual=-2824, defect=-66")

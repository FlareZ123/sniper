#!/usr/bin/env python3
"""Select the 88 ten-type profiles not yet excluded by A30's earlier notes."""
from histogram_frontier30 import frontier, T

def main():
    p = groups = 0
    kept = []
    for gi, ((m,S), Ns) in enumerate(frontier()):
        for N in Ns:
            zero = [(100-5*N[j]-m[c],-N[j],c,j) for c in range(3) for j in range(10) if T[S[j]][c]==0]
            nz = [sum(T[t][c]==0 for t in S) for c in range(3)]
            prev = gi in {0,1,6,8,28} or min((x[0] for x in zero),default=100)<=2 or any(nz[c]==1 and -n>=11 for d,n,c,j in zero)
            if not prev:
                negk,z,d,c,j = min((n,nz[c],d,c,j) for d,n,c,j in zero if nz[c]<=2)
                kept.append((p,gi,-negk,z,d,c,j,*m,*S,*N))
            p+=1
    assert p==458 and len(kept)==88 and len({r[1] for r in kept})==38
    for row in kept: print(*row)
if __name__=='__main__': main()

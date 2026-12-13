"""Exact bounded checks of the rotating-hole embedding theorem; not its proof."""
from itertools import permutations
from collections import Counter

for n in range(3,9):
    for t in range(1,n-1):
        Q=list(permutations(range(n),t));ix={q:i for i,q in enumerate(Q)}
        rows=[]
        for q in Q:
            h=sorted(set(range(n))-set(q))+[n]
            rows.append([(ix[q[1:]+(a,)],b-a) for a,b in zip(h,h[1:])])
        prev=[[True]*len(Q) for k in range(n)]
        for depth in range(1,2*n+t+2):
            nxt=[[sum(w for j,w in row if prev[(k+1)%n][j])>=n-k for row in rows] for k in range(n)]
            if t==n-2 and depth==n+1:
                A=tuple(range(1,n-1)); B=(n-1,)+tuple(range(2,n-1))
                assert {q for q,ok in zip(Q,nxt[0]) if ok}<={A,B}
            if not any(nxt[0]):break
            if nxt==prev:break
            prev=nxt
        S={q for q,ok in zip(Q,nxt[0]) if ok}
        want={q for q in Q if all(x>=i+1 for i,x in enumerate(q))}
        if 2*t<n:
            assert S==want and nxt==prev,(n,t,depth,S,want)
        else:
            assert not S and depth<=2*n+t+1
            if t==n-2:assert depth<=2*n+1
        print(n,t,len(Q),depth,len(S),flush=True)

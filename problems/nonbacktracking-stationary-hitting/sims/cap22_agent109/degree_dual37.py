"""Rational dual certificate for a bounded degree-constrained edge sum."""
from fractions import Fraction as F
def upper(rows,degrees,known=(),sweeps=6):
    n=len(rows);known=set(tuple(sorted(e)) for e in known)
    poss=[(i,j,rows[i][j]) for i in range(n) for j in range(i+1,n) if rows[i][j] is not None and (i,j) not in known]
    d=list(degrees);constant=F(0);adj=[[] for _ in range(n)]
    for i,j in known:
        d[i]-=1;d[j]-=1;constant+=rows[i][j]
    for i,j,w in poss:adj[i].append((j,w));adj[j].append((i,w))
    assert all(0<=d[i]<=len(adj[i]) for i in range(n))
    row=constant+sum(sum(sorted((w for j,w in adj[i]),reverse=True)[:d[i]]) for i in range(n))/2
    def objective(x):return constant+sum(x[i]*d[i] for i in range(n))+sum(max(F(0),w-x[i]-x[j]) for i,j,w in poss)
    best=row
    for start in (0,1):
        x=[F(0)]*n
        if start:
            for i in range(n):
                ws=sorted((w for j,w in adj[i]),reverse=True)
                x[i]=(ws[min(max(d[i]-1,0),len(ws)-1)]/2 if ws else F(0))
        for it in range(sweeps):
            prev=tuple(x)
            for i in (range(n) if it%2==0 else range(n-1,-1,-1)):
                ws=sorted((w-x[j] for j,w in adj[i]),reverse=True)
                if not ws:continue
                if d[i]==0:x[i]=ws[0]
                elif d[i]==len(ws):x[i]=ws[-1]
                else:x[i]=(ws[d[i]-1]+ws[d[i]])/2
            best=min(best,objective(x))
            if tuple(x)==prev:break
    return best

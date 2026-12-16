from itertools import permutations
from fractions import Fraction as F
from collections import deque
def census(n):
    p=list(permutations(range(n))); ix={x:i for i,x in enumerate(p)}; N=len(p)
    m=[[ix[tuple(a[b[t]] for t in range(n))] for b in p] for a in p]
    iv=[m[x][x]==0 for x in range(N)]
    def closure(H,x):
        S=set(H); todo=deque(H)
        while todo:
            a=todo.popleft()
            for b in H+(x,):
                z=m[a][b]
                if z not in S: S.add(z); todo.append(z)
        return tuple(sorted(S))
    subs=[(0,)]; seen={(0,)}; r2=F(0); maxk=0; cosets=0
    for H in subs:
        rest=set(range(N))
        while rest:
            x=min(rest); C=[m[x][h] for h in H]; rest.difference_update(C)
            r2=max(r2,F(sum(iv[y] for y in C)**2,len(H))); cosets+=1
            if x not in H:
                K=closure(H,x)
                if K not in seen: seen.add(K); subs.append(K)
        k=sum(m[x][y]==m[y][x] for x in H for y in H)//len(H)
        maxk=max(maxk,k)
    print(n,'subgroups',len(subs),'cosets',cosets,'A^2',r2,'max classes',maxk)
    return r2,maxk
for n in range(1,6):
    assert census(n)==[(1,1),(2,2),(3,3),(F(9,2),5),(6,7)][n-1]

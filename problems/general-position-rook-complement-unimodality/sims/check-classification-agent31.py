from math import comb, factorial
from itertools import combinations
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def coef(a,r,k):
    a,r=sorted((a,r)); n=a*r
    if a==1 or (a,r)==(2,2):return C(n,k)
    if k<=2:return C(n,k)
    if a==2:return 2*C(r,k)
    return a*C(r,k)+r*C(a,k)+factorial(k)*C(a,k)*C(r,k)+C(a,2)*C(r,2)*C(4,k)
def seq(a,r):
    a,r=sorted((a,r));d=a*r if a==1 or (a,r)==(2,2) else max(r,4) if a>=3 else r
    return [coef(a,r,k) for k in range(d+1)]
def predicted(a,r):
    a,r=sorted((a,r))
    if a==1:return True
    if a==2:return r!=8
    if a==3:return not 11<=r<=17
    if a==4:return not 12<=r<=39
    return not 2*a+4<=r<=(a+1)*factorial(a-1)+2*a+1
def unim(s):
    falling=False
    for x,y in zip(s,s[1:]):
        if y<x:falling=True
        if y>x and falling:return False
    return True
def brute(a,r):
    n=a*r;v=list((i,j) for i in range(a) for j in range(r)); d=[[0 if u==w else 1 if u[0]!=w[0] and u[1]!=w[1] else n+1 for w in v] for u in v]
    for k in range(n):
        for i in range(n):
            for j in range(n):d[i][j]=min(d[i][j],d[i][k]+d[k][j])
    bad=[[] for _ in range(n)]
    for i,j,k in combinations(range(n),3):
        if any(d[x][y]<n+1 and d[x][y]==d[x][z]+d[z][y] for x,y,z in [(i,j,k),(i,k,j),(j,k,i)]):bad[k].append((1<<i)|(1<<j))
    counts=[0]*(n+1)
    def visit(i,S):
        counts[S.bit_count()]+=1
        for k in range(i,n):
            if not any(S&mask==mask for mask in bad[k]):visit(k+1,S|1<<k)
    visit(0,0)
    while counts[-1]==0:counts.pop()
    return counts
if __name__=='__main__':
    small=0
    for a in range(1,21):
        for r in range(a,21):
            if a*r>20:continue
            assert seq(a,r)==brute(a,r),(a,r,seq(a,r),brute(a,r));small+=1
    grid=0
    for a in range(1,41):
        for r in range(a,221):
            assert unim(seq(a,r))==predicted(a,r),(a,r);grid+=1
    endpoints=0
    for a in range(5,101):
        L=2*a+4;R=(a+1)*factorial(a-1)+2*a+1
        for r in (L-1,L,L+1,R-1,R,R+1,R+2):
            assert (coef(a,r,a+1)>coef(a,r,a))==(r>R),(a,r)
            assert (coef(a,r,a+2)>coef(a,r,a+1))==(r>=L),(a,r)
            endpoints+=1
    print(f'{small} independent distance enumerations, {grid} full coefficient sequences, {endpoints} exact boundary comparisons passed.')

#!/usr/bin/env python3
from collections import Counter

def monoids(n):
    a=[[max(i,j) if i==0 or j==0 else -1 for j in range(n+1)] for i in range(n+1)]
    cells=[(i,j) for i in range(1,n+1) for j in range(i,n+1)]
    def visit(k):
        if k==len(cells):
            if all(a[a[i][j]][l]==a[i][a[j][l]] for i in range(1,n+1) for j in range(1,n+1) for l in range(1,n+1)):
                yield a
            return
        i,j=cells[k]
        lo=max(j,a[i-1][j],a[i][j-1] if j>i else i)
        for v in range(lo,n+1):
            a[i][j]=a[j][i]=v
            yield from visit(k+1)
    yield from visit(0)

def arch(a):
    n=len(a)-1
    best=1
    for t in range(1,n+1):
        dp=[-1]*(n+1); dp[0]=0
        for s in range(n+1):
            if dp[s]<0: continue
            for x in range(t,n+1):
                r=a[s][x]
                if a[r][t]>r:
                    assert r>s
                    dp[r]=max(dp[r],dp[s]+1)
        best=max(best,max(dp)+1)
    return best

def main():
    total=0; improvements=0
    for n in range(1,8):
        count=better=0; sharp=Counter()
        for a in monoids(n):
            e=1
            while a[e][1]!=e: e=a[e][1]
            F=[r for r in range(1,n+1) if a[e][r]==r]
            f=len(F); h=n-f
            index={r:i for i,r in enumerate(F)}
            af=[[index[a[r][s]] for s in F] for r in F]
            c=arch(a); cf=arch(af)
            assert cf<=c<=max(cf,h+1), (n,c,cf,h,a)
            if f>=2 and max(cf,h+1)<h+cf: better+=1
            sharp[(c==max(cf,h+1),h==0)] += 1
            count+=1
        total+=count; improvements+=better
        print(n,count,better,dict(sharp),flush=True)
    print('PASS',total,'strictly improved bounds',improvements)
if __name__=='__main__': main()

from itertools import product
from math import prod

def check(ds):
    g=list(product(*[range(d) for d in ds])); n=len(g); ix={x:i for i,x in enumerate(g)}
    add=lambda a,b:tuple((x+y)%d for x,y,d in zip(a,b,ds))
    neg=lambda a:tuple(-x%d for x,d in zip(a,ds))
    inv=[ix[neg(a)] for a in g]
    K=sum(i==j for i,j in enumerate(inv))
    pair=[[sum(1<<v for v in {ix[add(g[s],g[t])] for s in (i,inv[i]) for t in (j,inv[j])}) for j in range(n)] for i in range(n)]
    mn=[n+1]*(n+1); mn[0]=mn[1]=0
    def rec(k,vs,mask):
        m=len(vs); mn[m]=min(mn[m],mask.bit_count())
        for i in range(k,n):
            v=mask
            for j in vs: v|=pair[i][j]
            rec(i+1,vs+[i],v)
    rec(0,[],0)
    for m in range(3,n+1):
        R=min((2*((m+d-1)//d)-1)*d for d in range(1,n+1) if n%d==0)
        ex=(n%R==0 and 2*m<=R+min(R&-R,K))
        assert (mn[m]==R-1 if ex else mn[m]>=R),(ds,m,mn[m],R,ex)
    print(ds,'PASS',n-2,'minima',mn[2:])
    return n-2

if __name__=='__main__':
    cases=[(3,3),(2,2,2),(4,2),(2,2,3),(4,4),(2,2,2,2),(3,6),(2,10),(2,2,5),(2,8),(3,5),(4,5),(6,3),(2,2,4),(4,3),(2,2)]
    print('TOTAL',sum(check(ds) for ds in cases))

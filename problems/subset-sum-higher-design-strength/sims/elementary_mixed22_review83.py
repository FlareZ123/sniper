"""Independent forced-point DP for A22 elementary mixed-direction theorem.
No character formula used in DP; omit each forced point before enumerating counts.
"""
from math import comb
from itertools import combinations

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def test(p,r):
    m=p**r;n=2*m;b=1;a=m+b
    digits=[tuple((v//p**i)%p for i in range(r)) for v in range(m)]
    def ga(u,v):return sum(((x+y)%p)*p**i for i,(x,y) in enumerate(zip(digits[u],digits[v])))
    def neg(u):return sum(((-x)%p)*p**i for i,x in enumerate(digits[u]))
    plus=[[ga(x%m,y%m)+((x//m+y//m)%2)*m for x in range(n)] for y in range(n)]
    minus=[plus[neg(y%m)+y//m*m] for y in range(n)]
    U=[y for y in range(n) if y not in (0,a)]
    ks=list(range(4,m,2)); contrasts=0
    if not ks:return (0,0,0,0)
    allrep={}
    for y in U:
        dp=[[0]*n for _ in range(m-1)];dp[0][0]=1
        size=0
        for z in U:
            if z==y:continue
            size+=1; shift=plus[z]
            for k in range(min(size,m-2),0,-1):
                dest=dp[k];src=dp[k-1]
                for x,v in enumerate(src):
                    if v:dest[shift[x]]+=v
        allrep[y]={k:[dp[k-1][z] for z in minus[y]] for k in ks}
    positives=[]
    for k in ks:
        for x in range(n):
            v=allrep[U[0]][k][x]
            if v and all(allrep[y][k][x]==v for y in U):positives.append((k,x))
        if r>=2 and k>=p:
            j=k//2;h,w=divmod(j,p);M=m//p
            A=-w*C(2*M-3,2*h)+(p-w-1)*C(2*M-3,2*h-1)
            B=0 if w%2==0 else (-1)**(h+1)*(C(M-3,h)-C(M-3,h-2))
            for s in range(2):
                x=s*m+w;u=p
                assert allrep[m][k][x]==allrep[b][k][x]
                assert 2*allrep[m][k][x]-allrep[u][k][x]-allrep[m+u][k][x]==A+(-1)**s*B
                if h>=1 and 1<=w<=(p-1)//2:
                    v=(p+1)//2
                    assert allrep[v][k][x]+allrep[m+v][k][x]-2*allrep[m][k][x]==-((p-1)//2-w)*C(2*M-2,2*h-1)
                contrasts+=1
    expected=[(m-1,(p-1)//2),(m-1,m+(p-1)//2)]
    assert positives==expected,(p,r,positives,expected)
    literal=0
    if (p,r)==(3,2):
        counts={k:[[0]*n for y in range(n)] for k in ks}
        for k in ks:
            for block in combinations(U,k):
                x=0
                for y in block:x=plus[y][x]
                for y in block:counts[k][y][x]+=1
                literal+=1
        for k in ks:
            for y in U:assert counts[k][y]==allrep[y][k]
    return len(ks)*n,len(positives),contrasts,literal

if __name__=='__main__':
    tot=[0]*4
    for p,r in [(3,1),(5,1),(7,1),(11,1),(13,1),(19,1),(3,2),(5,2),(3,3),(7,2)]:
        out=test(p,r);print('PASS',p,r,out,flush=True)
        tot=[x+y for x,y in zip(tot,out)]
    print('TOTAL profiles, positives, contrasts, literal blocks',tot)

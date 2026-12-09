"""Finite diagnostics only; not used for a cutoff in the theorem.
Run Python 3, no dependencies.
"""
from itertools import product
from math import comb, gcd, isqrt

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def triangle(p,k,x):
    counts=[0]*p
    for t in range(1,k+1):
        inv=pow(t,-1,p)
        for i in range(k-t+1):
            counts[(x-(2*i-(k-t)))*inv%p]+=1
    return counts

def lift_counts(p,r,x,y):
    N=[0]*3
    for t in range(1,p):
        i=((r-t+x-t*y)*pow(2,-1,p))%p
        j=((r-t-x+t*y)*pow(2,-1,p))%p
        N[(t+i+j)//p]+=1
    return N

def check_triangle():
    tests=0; carry=0
    for p in (q for q in range(3,48,2) if prime(q)):
        for k in range(2,(p-3)//2+1):
            for x in range(p):
                C=triangle(p,k,x)
                assert sum(C)-C[1]-C[-1]>0
                assert len({C[y] for y in range(p) if y not in (1,p-1)})>1
                tests+=1
        for r in range(p):
            for x in range(p):
                if r<=p-2: C2=triangle(p,p-2-r,(-x)%p)
                else: C2=[0]*p
                C0=triangle(p,r,x)
                delta=(((r+x)*pow(2,-1,p))%p+((r-x)*pow(2,-1,p))%p-r)//p
                for y in range(p):
                    if y in (1,p-1): continue
                    N=lift_counts(p,r,x,y)
                    assert N[0]==C0[y] and N[2]==C2[y]
                    assert N[0]-N[2]==r+delta-(p-1)//2
                    carry+=1
        print('prime triangle',p,flush=True)
    return tests,carry

def literal(mods,a,check_field=False):
    g=list(product(*[range(m) for m in mods])); n=len(g); ix={x:i for i,x in enumerate(g)}
    add=[[ix[tuple((x+y)%m for x,y,m in zip(u,v,mods))] for v in g] for u in g]
    neg=[ix[tuple(-x%m for x,m in zip(u,mods))] for u in g]
    a=ix[a];u=[i for i in range(n) if i not in (a,neg[a])];K=(n-3)//2
    dp=[[0]*n for _ in range(K+1)];dp[0][0]=1
    for y in u:
        for k in range(K,0,-1):
            for x in range(n):dp[k][add[y][x]]+=dp[k-1][x]
    alive={(k,x) for k in range(2,K+1) for x in range(n) if dp[k][x] and dp[k][x]*k%(n-2)==0}
    num=sum(dp[k][x]>0 for k in range(2,K+1) for x in range(n)); diffs=0
    # Field formula: signed difference from y=0, t nonzero mod p only.
    if check_field:
        p=mods[0];m=n//p; inv2=pow(2,-1,p)
        baseline={}
        def formula(k,x,y):
            z=0
            for t in range(1,p):
                sx=tuple((a0-t*b0)%p for a0,b0 in zip(g[x],g[y]))
                if any(sx[1:]): continue
                sig=sx[0]
                i=((k-t+sig)*inv2)%p;j=((k-t-sig)*inv2)%p
                L=(k-t-i-j)//p
                if L>=0: z+=(-1)**L*choose(m-3,L)
            return (-1)**(k-1)*z
    for y in u:
        inc=[[0]*n for _ in range(K+1)]
        for k in range(1,K+1):
            for x in range(n):inc[k][add[y][x]]=dp[k-1][x]-inc[k-1][x]
        alive={(k,x) for k,x in alive if inc[k][x]*(n-2)==dp[k][x]*k}
        if check_field:
            for k in range(2,K+1):
                for x in range(n):
                    C=inc[k][x]-formula(k,x,y)
                    if y==0:baseline[k,x]=C
                    else:assert baseline[k,x]==C
                    diffs+=1
        elif not alive: break
    assert not alive,(mods,g[a],alive)
    return num,diffs

def main():
    t,c=check_triangle();print('triangle PASS',t,'carry PASS',c)
    groups=[(p,)*d for p in (3,5,7,11,13,17,19,23,29,31) for d in range(1,5) if p**d<=81]
    group_tests=0;nonempty=0;diffs=0
    for mods in groups:
        a=(1,)+(0,)*(len(mods)-1)
        q,d=literal(mods,a,len(mods)>=2);group_tests+=1;nonempty+=q;diffs+=d
        print(mods,a,q,d,flush=True)
    for n in range(9,82,2):
        if prime(n):continue
        for a in range(1,n):
            if a!=gcd(a,n):continue
            q,d=literal((n,),(a,));group_tests+=1;nonempty+=q;diffs+=d
    for mods in ((3,9),(3,15),(3,3,5),(9,9),(5,15),(3,27)):
        for i,m in enumerate(mods):
            for a0 in range(1,m):
                if a0!=gcd(a0,m):continue
                a=tuple(a0 if j==i else 0 for j in range(len(mods)))
                q,d=literal(mods,a);group_tests+=1;nonempty+=q;diffs+=d
    print('PASS',group_tests,'group/deletion profiles',nonempty,'nonempty reduced parameters',diffs,'field incidence identities')

if __name__=='__main__':main()

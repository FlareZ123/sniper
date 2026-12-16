"""Exact diagnostics for subcubic port-tree surgery (not an exhaustion proof)."""
from fractions import Fraction as F
from itertools import combinations
import random


def green(n, edges, target=None):
    a = [[F(0) for _ in range(n-1)] for _ in range(n-1)]
    for u,v in edges:
        c = F(3,2) if target in (u,v) else F(3)
        for i,j,s in ((u,u,1),(v,v,1),(u,v,-1),(v,u,-1)):
            if i<n-1 and j<n-1: a[i][j] += s*c
    a = [row+[F(i==j) for j in range(n-1)] for i,row in enumerate(a)]
    for i in range(n-1):
        j = next(j for j in range(i,n-1) if a[j][i])
        a[i],a[j]=a[j],a[i]
        d=a[i][i]; a[i]=[x/d for x in a[i]]
        for j in range(n-1):
            if j!=i:
                d=a[j][i];a[j]=[x-d*y for x,y in zip(a[j],a[i])]
    return [row[n-1:]+[F(0)] for row in a]+[[F(0)]*n]


def trees(n,edges):
    for ids in combinations(range(len(edges)),n-1):
        adj=[[] for _ in range(n)]
        for e in ids:
            u,v=edges[e];adj[u].append((v,e));adj[v].append((u,e))
        seen={0}; stack=[0]
        while stack:
            for v,_ in adj[stack.pop()]:
                if v not in seen:seen.add(v);stack.append(v)
        if len(seen)==n: yield ids,adj


def energy(g,s):
    return sum(s[i]*s[j]*g[i][j] for i in range(len(s)) for j in range(len(s)))


def check(n,edges,weights):
    m=len(edges);deg=[sum(v in e for e in edges) for v in range(n)]
    beta=[3-d for d in deg];t=sum(beta);r=m-n+1;W=sum(weights)
    assert t>=4 and all(b in (0,1) for b in beta)
    assert all(w>=0 and (b or not w) for w,b in zip(weights,beta))
    g=green(n,edges);mu=[F(w,W) for w in weights]
    p=[3*(g[u][u]+g[v][v]-2*g[u][v]) for u,v in edges]
    q=[1-x for x in p];assert sum(q)==r and all(0<=x<=F(3,5) for x in q)
    # X[e][0] is incoming current into u, X[e][1] into v.
    a=[]
    for u,v in edges:
        a.append([3*sum(mu[i]*(g[i][v]-g[i][u]-g[u][v]+g[u][u]) for i in range(n)),
                  3*sum(mu[i]*(g[i][u]-g[i][v]-g[v][u]+g[v][v]) for i in range(n))])
    cnt=0;sel=[0]*m;events=[[0,0] for _ in edges];means=[[0,0] for _ in edges]
    S3=0;Sred=0;Ssuppress=0;ssq=0
    for ids,adj in trees(n,edges):
        cnt+=1;d=[len(adj[v])+beta[v] for v in range(n)]
        J=[W*W-w*w for w in weights]
        for e in ids:
            u,v=edges[e];seen={u};stack=[u]
            while stack:
                for z,f in adj[stack.pop()]:
                    if f!=e and z not in seen:seen.add(z);stack.append(z)
            s=sum(weights[z] for z in seen);X=(W-s,s)
            sel[e]+=1
            for i,z in enumerate((u,v)):
                means[e][i]+=X[i];J[z]-=X[i]*X[i];ssq+=X[i]*X[i]
                events[e][i]+=d[z]<=2
        assert all(j>=0 for j in J)
        S3+=sum(j for j,k in zip(J,d) if k==3)
        Ssuppress+=sum(j for j,k in zip(J,d) if k<=2)
        rem=set(range(n));dl=d[:]
        while True:
            z=next((v for v in rem if dl[v]==1 and not beta[v]),None)
            if z is None:break
            rem.remove(z)
            for v,_ in adj[z]:
                if v in rem:dl[v]-=1
        Sred+=sum(J[v] for v in rem if dl[v]==3)
    assert cnt and all(F(s,cnt)==pp for s,pp in zip(sel,p))
    for e in range(m):
        for i in (0,1):
            assert F(means[e][i],cnt*W)==a[e][i]
            assert F(events[e][i],cnt)>=q[e]/2
    scale=cnt*W*W
    Jbase=n-sum(x*x for x in mu)-sum(x*x for aa in a for x in aa)
    reserve=Jbase-F(S3,scale)
    assert reserve==F(ssq+Ssuppress,scale)-sum(x*x for aa in a for x in aa)
    assert reserve>=F(r,3)+F(r,60)
    # Independent perturbed Laplacian energies, not merely the trial bound.
    CH=F(5*n+t-2,6)-sum(x*x for x in mu)
    for v in range(n):
        s=mu[:];s[v]-=1
        CH-=3*(energy(green(n,edges,v),s)-energy(g,s))
    gap=CH-F(Sred,scale)
    assert gap>=F(r,60)
    return cnt,gap


def main():
    rng=random.Random(1012431);cases=0;treecount=0;minimum=None;parallel=0
    for n in range(6,10):
        for h in range(1,(n-4)//2+1):
            for j in range(6):
                vs=list(range(n));rng.shuffle(vs)
                es=[(i,(i+1)%n) for i in range(n)]
                es.extend((vs[2*i],vs[2*i+1]) for i in range(h))
                ports=set(range(n))-set(vs[:2*h]);z=min(ports)
                for weights in ([int(i==z) for i in range(n)],
                                [rng.randrange(1,8) if i in ports else 0 for i in range(n)]):
                    N,gap=check(n,es,weights);cases+=1;treecount+=N
                    parallel+=len({tuple(sorted(e)) for e in es})<len(es)
                    minimum=gap if minimum is None else min(minimum,gap)
    print('PASS',cases,'noncactus port mixtures,',treecount,'spanning-tree visits,',parallel,'parallel-class mixtures; minimum gap',minimum)


if __name__=='__main__':main()

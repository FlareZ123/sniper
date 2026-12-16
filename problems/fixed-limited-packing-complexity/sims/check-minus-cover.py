"""Exact regression of minus-domination set-cover reduction."""
from itertools import product
import random

def instance(sets,m):
    n=len(sets); h=n; z=list(range(n+1,n+1+m)); r=n+1+m
    N=[{i} for i in range(r+1)]; paths=[]
    def edge(v,w):N[v].add(w);N[w].add(v)
    for i in range(n):
        edge(i,h)
        for j in range(i):edge(i,j)
        for e in sets[i]:edge(i,z[e])
    for v in z:edge(v,h)
    edge(h,r)
    for v,count in enumerate([max(1,len(s)) for s in sets]+[m]):
        for _ in range(count):
            a=len(N);b=a+1;N.extend([{a},{b}]);edge(v,a);edge(a,b);paths.append((v,a,b))
    return N,paths,h,r

def cover(sets,m):
    return min(sum(bits) for bits in product([0,1],repeat=len(sets)) if set().union(*(s for s,b in zip(sets,bits) if b))==set(range(m)))

def exact_core(N,paths,h,r):
    opts={}
    for x in (-1,0,1):
        feasible=[(a,b) for a,b in product((-1,0,1),repeat=2) if a+b>=1 and x+a+b>=1]
        opts[x]=min(feasible,key=lambda ab:(sum(ab),-ab[0]))
        assert opts[x][0]==max(a for a,b in feasible)==1
    best=len(N)+1
    for vals in product((-1,0,1),repeat=r+1):
        f=list(vals)+[0]*(len(N)-r-1)
        for v,a,b in paths:f[a],f[b]=opts[f[v]]
        if all(sum(f[v] for v in ns)>=1 for ns in N):best=min(best,sum(f))
    return best

def generic_feasible(N,T):
    def rec(lo,hi):
        changed=True
        while changed:
            changed=False
            for ns in N:
                total=sum(hi[i] for i in ns)
                if total<1:return False
                for i in ns:
                    l=max(lo[i],1-total+hi[i])
                    if l>hi[i]:return False
                    if l>lo[i]:lo[i]=l;changed=True
            total=sum(lo)
            if total>T:return False
            for i in range(len(N)):
                u=min(hi[i],T-total+lo[i])
                if u<lo[i]:return False
                if u<hi[i]:hi[i]=u;changed=True
        if all(sum(lo[i] for i in ns)>=1 for ns in N):return True
        j=min((i for i in range(len(N)) if hi[i]>lo[i]),key=lambda i:(hi[i]-lo[i],-len(N[i])))
        for x in range(lo[j],hi[j]+1):
            l=lo.copy();u=hi.copy();l[j]=u[j]=x
            if rec(l,u):return True
        return False
    return rec([-1]*len(N),[1]*len(N))

def main():
    rng=random.Random(51003); checked=generic=0
    for n in range(1,5):
        for m in range(1,5):
            for _ in range(10):
                sets=[{e for e in range(m) if rng.random()<0.5} for j in range(n)]
                if set().union(*sets)!=set(range(m)):continue
                N,paths,h,r=instance(sets,m)
                value=len(paths)+1-m+cover(sets,m)
                assert exact_core(N,paths,h,r)==value,(sets,m,value)
                checked+=1
                if n<=2 and m<=2:
                    assert generic_feasible(N,value) and not generic_feasible(N,value-1)
                    generic+=1
    print(f'core_exhaustive={checked} generic_graph_search={generic}')
if __name__=='__main__':main()

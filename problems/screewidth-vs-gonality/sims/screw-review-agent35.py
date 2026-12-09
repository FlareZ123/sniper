#!/usr/bin/env python3
"""Independent exact subdivision and width checks (Agent 35)."""
from functools import lru_cache
from itertools import product, combinations
from math import comb
import random
import networkx as nx
from sympy import zeros

def ceildiv(a,b):return (a+b-1)//b
def demand(l,L,r):return ceildiv(r+L,l)-(r!=0)
def arrival(l,L,r):return (r+L)//l

def center_formula(L,col):
    return max(1,max(ceildiv(a,b) for a,b in zip(L,col)))+sum(b>a for a,b in zip(L,col))
def center_brute(L,col):
    A=max(1,max(ceildiv(a,b) for a,b in zip(L,col)))
    best=10**9
    for c in range(1,A+1):
        cost=c
        for a,b in zip(L,col):
            v=[(r!=0)+(arrival(b,a,r)==0) for r in range(b) if demand(b,a,r)<=c]
            if not v:break
            cost+=min(v)
        else:best=min(best,cost)
    return best

def donor_formula(L,H,construct=False):
    k=len(L);edges=list(combinations(range(k),2))
    A=[max(ceildiv(L[j],H[i][j]) for j in range(k) if j!=i) for i in range(k)]
    D=nx.DiGraph();D.add_nodes_from(range(k))
    D.add_edges_from((i,j) for i in range(k) for j in range(k) if i!=j and ceildiv(L[j],H[i][j])==A[i])
    good=[]
    for C in nx.strongly_connected_components(D):
        if any(j not in C for i in C for j in D.successors(i)):continue
        es=[(i,j) for i,j in edges if i in C and j in C and (D.has_edge(i,j) or D.has_edge(j,i))]
        if len(es)!=len(C)-1:continue
        assert all(D.has_edge(i,j) and D.has_edge(j,i) for i,j in es)
        if any(not (0<L[i]%H[i][j] and 0<L[j]%H[i][j] and L[i]%H[i][j]+L[j]%H[i][j]<=H[i][j]) for i,j in es):continue
        good.append((C,es))
    if not construct:return sum(A)-len(good)
    a=A[:];res={e:0 for e in edges}
    for C,es in good:
        for i in C:a[i]-=1
        for i,j in es:res[i,j]=L[i]%H[i][j]
    for i in range(k):
        if a[i]:continue
        assert len([j for j in range(k) if not a[j]])==1
        j=next(j for j in range(k) if j!=i)
        l=H[i][j];r=L[i]%l
        assert r>0
        res[min(i,j),max(i,j)]=r if i<j else l-r
    for i in range(k):
        assert all(a[i]>=demand(H[i][j],L[j],res[i,j] if i<j else (-res[j,i])%H[i][j]) for j in range(k) if j!=i)
        assert a[i]+sum(arrival(H[i][j],L[i],(-res[i,j])%H[i][j] if i<j else res[j,i]) for j in range(k) if j!=i)>=1
    assert sum(a)+sum(r!=0 for r in res.values())==sum(A)-len(good)
    return a,res

def donor_brute(L,H):
    k=len(L);edges=list(combinations(range(k),2));best=10**9
    for rs in product(*(range(H[i][j]) for i,j in edges)):
        a=[0]*k;inc=[0]*k
        for (i,j),r in zip(edges,rs):
            l=H[i][j];s=(-r)%l
            a[i]=max(a[i],demand(l,L[j],r));a[j]=max(a[j],demand(l,L[i],s))
            inc[i]+=arrival(l,L[i],s);inc[j]+=arrival(l,L[j],r)
        v=sum(max(x,1-(y>0)) for x,y in zip(a,inc))+sum(r!=0 for r in rs)
        best=min(best,v)
    return best

def tight_degree(cols,H):
    return min(donor_formula(L,H)+sum(center_formula(L,col) for col in cols) for L in set(cols))

def width_labeled(k,b):
    # Distinct labeled-atom subset DP with feasibility at a fixed width.
    n=k+b;full=(1<<n)-1;blocks=(1<<k)-1
    def cross(X,Y):
        p=(X&blocks).bit_count();q=X.bit_count()-p
        r=(Y&blocks).bit_count();t=Y.bit_count()-r
        return p*r+p*t+q*r
    def weight(X):return b*(X&blocks).bit_count()+X.bit_count()
    def width_ok(W):
        @lru_cache(None)
        def can(U):
            outside=full^U
            if cross(U,outside)>W:return False
            B=U
            while True:
                R=U^B
                allowance=W-weight(B)-cross(R,outside)
                if allowance>=0:
                    @lru_cache(None)
                    def partition(V,budget):
                        if not V:return True
                        z=V&-V;X=V
                        while X:
                            if X&z and X!=U and can(X):
                                cost=cross(X,V^X)
                                if cost<=budget and partition(V^X,budget-cost):return True
                            X=(X-1)&V
                        return False
                    if partition(R,allowance):return True
                if not B:break
                B=(B-1)&U
            return False
        return can(full)
    lo=0;hi=k*(b+1)
    while lo<hi:
        m=(lo+hi)//2
        if width_ok(m):hi=m
        else:lo=m+1
    return lo

def width_formula(k,b):
    B=b+1;s=k+b;w=B*k
    for p in range(1,k//2+1):
        l=p*(s-p)
        for q in range(b+1):w=min(w,max(B*p+q,B*(k-p)+b-q,l+(k-2*p)*q))
        for r in range(p+1,k+1):
            j,t=divmod(r,p)
            w=min(w,max(B*(k-r)+b+j*(j-1)//2*p*p+j*p*t,l))
    return w

def U(s):
    m,u=divmod(s,6)
    return 5*m*m+((u+4)*m+u-1 if u<=2 else (2*u+2)*m+u*u//4)

def graph(k,b,M,cols,H,heavy=1):
    n=k*(b+1)+b;edges=[]
    def path(u,v,l):
        nonlocal n
        for _ in range(l-1):edges.append((u,n));u=n;n+=1
        edges.append((u,v))
    for i,j in combinations(range(k),2):path(i,j,H[i][j])
    for i in range(k):
        for j in range(b):
            y=k+i*b+j;z=k+k*b+j
            for _ in range(M):path(i,y,heavy)
            path(z,y,cols[j][i])
    return n,edges

def exact_classes(n,edges,d):
    # Exact inverse-Laplacian fractional coordinates, independent of HNF.
    A=zeros(n)
    for i,j in edges:A[i,i]+=1;A[j,j]+=1;A[i,j]-=1;A[j,i]-=1
    Q=A[:-1,:-1].inv();den=[1]*(n-1)
    from math import lcm
    for i in range(n-1):den[i]=lcm(*(int(x.q) for x in Q.row(i)))
    cols=[tuple(int(Q[i,j]*den[i])%den[i] for i in range(n-1)) for j in range(n-1)]
    classes={};count=0
    def rec(i,left,key,mask):
        nonlocal count
        if i==n-1:
            if left:mask|=1<<i
            classes[key]=classes.get(key,0)|mask;count+=1
            return
        col=cols[i];v=key
        for a in range(left+1):
            rec(i+1,left-a,v,mask|((1<<i) if a else 0))
            v=tuple((x+y)%z for x,y,z in zip(v,col,den))
    rec(0,d,(0,)*(n-1),0)
    assert count==comb(n+d-1,d)
    wins=sum(mask==(1<<n)-1 for mask in classes.values())
    return count,len(classes),wins

def main():
    rng=random.Random(350138);donors=centers=0
    for _ in range(1000):
        k=rng.choice([3,4]);L=tuple(rng.randint(1,8) for _ in range(k));H=[[0]*k for _ in range(k)]
        for i,j in combinations(range(k),2):H[i][j]=H[j][i]=rng.randint(1,5)
        f=donor_formula(L,H);g=donor_brute(L,H)
        assert f==g,(L,H,f,g);donor_formula(L,H,True);donors+=1
        col=tuple(rng.randint(1,12) for _ in range(k));assert center_formula(L,col)==center_brute(L,col);centers+=1
    print('residue optimization:',donors,'donor and',centers,'center tests',flush=True)
    comparisons=0
    for k in range(3,8):
        for b in range(1,5):
            if k+b>10:continue
            v=width_labeled(k,b);f=width_formula(k,b);assert v==f,(k,b,v,f);comparisons+=1
    for s in range(4,61):
        assert max(width_formula(s-b,b) for b in range(1,s-2))==U(s)
    print('labeled rooted width:',comparisons,'; all residues maxima:',57,flush=True)
    cases=[(3,1,5,((1,1,1),),[[0,1,1],[1,0,1],[1,1,0]],1,4),
           (3,1,5,((1,2,2),),[[0,2,2],[2,0,2],[2,2,0]],1,4),
           (4,1,6,((1,2,1,2),),[[0 if i==j else 2 for j in range(4)] for i in range(4)],1,5),
           (3,2,6,((1,1,1),(1,1,1)),[[0 if i==j else 1 for j in range(3)] for i in range(3)],1,5),
           (4,2,8,((2,2,2,2),(1,2,2,2)),[[0 if i==j else 2 for j in range(4)] for i in range(4)],1,7)]
    for index,(k,b,M,cols,H,heavy,g) in enumerate(cases):
        n,es=graph(k,b,M,cols,H,heavy);assert tight_degree(cols,H)==g
        for d in ((g-1,) if index==4 else (g-1,g)):
            x=exact_classes(n,es,d);assert bool(x[-1])==(d==g),(index,d,x)
            print('class test',index,'n',n,'d',d,':',x,flush=True)
    print('PASS',flush=True)
if __name__=='__main__':main()

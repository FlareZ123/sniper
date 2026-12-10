#!/usr/bin/env python3
"""Exact unrestricted quintic affine-budget certificate, Agent 47.

Python 3.10+, NetworkX, SymPy. No floating-point optimization, random sampling,
external graph census or numerical matrix inversion. The analytic proof gives
coverage of the finite scalar ranges, quotient trees and graph enumeration.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations
from math import lcm
import networkx as nx
import sympy as sp

C = F(105253,637560)
L = F(80959,382536)
EPS = F(1,10000)


def budget(s,k):
    return (C+F(1,5))*s+L*(k-2)-1


def base(s,k):
    return F(s,2)+F(k,6)-F(4,3)+F(s-1,2)-F(max(0,s-k),20)


def target(s,k):
    return 3*(budget(s,k)-EPS*s)


def chord(s,k,U):
    m=(5*s-k)//2
    return (F(1,3)+U)*(s-1)-m*U/3


def cut_possible(t,j,z):
    return t>=1 and 0<=j<=3*t and (t-j-z)%2==0 and t*(6-t)-j<=z


def cuts(s,k):
    for z in (2,3):
        for t in range(1,s//2+1):
            for j in range(max(0,k-3*(s-t)),min(3*t,k)+1):
                if t==s-t and j>k-j:continue
                if cut_possible(t,j,z) and cut_possible(s-t,k-j,z):
                    yield z,t,j


def scalar_cases():
    count=0
    for t in range(1,7):
        for j in range(min(2,3*t)+1):
            for r in range(1,5):
                for b in range(r+1):
                    a=r-b;u=2*a+3*b
                    low=max(2,t*(6-t)-j);low+=(b-low)%2
                    if (t-j-b)%2 or low>u or low>5*t-j-2*(t-1):continue
                    if t==1 and u-(5-j)<2*(r-1):continue
                    reserve=F(13,150) if (t,j,a,b)==(6,0,1,0) else F(0)
                    assert F(a,4)+F(2*b,15)<=F(t,10)+F(j,4)+F(2,5)*(r-2)+reserve
                    count+=1
    assert count==91
    # For larger t,j,r use a/4+2b/15<=r/4 and the linear lower bound.
    for t,j,r in [(7,0,1),(1,3,1),(1,0,5)]:
        assert F(t,10)+F(j,4)+F(3*r,20)-F(4,5)>=0
    # The all-large profile bound has two positive slopes.
    aa=3*(C+F(1,5))-F(21,20)-3*EPS
    bb=3*L-F(7,15);cc=-6*L-3+F(79,30)
    assert (aa,bb,cc)==(F(2388811,53130000),F(107267,637560),-F(521681,318780))
    for s,k in [(33,1),(3,9),(37,0)]:
        assert aa*s+bb*k+cc>=0 and F(s,10)+F(k,4)>=F(4,5)
    print('local scalar cases',count,'PASS',flush=True)


def profile_candidates():
    out=[]
    for s in range(3,33):
        for k in range(1,min(3*s,8)+1):
            if (s-k)%2 or 5*s-k>s*(s-1) or not any(cuts(s,k)):continue
            U=F(s-1,s);W=chord(s,k,U)
            b=min(base(s,k)+max(0,F(s,10)+F(k,4)-F(4,5)),
                  W+s-1-F(max(0,s-k),6),2*(s-1))
            if b>target(s,k):out.append((s,k))
    assert len(out)==52
    return out


def cases(s,k):
    """Necessary local node profiles for the contracted small-cut tree."""
    for t in range(1,s):
        for j in range(max(0,k-3*(s-t)),min(3*t,k)+1):
            if 5*t-j<2*(t-1)+2:continue
            low0=max(2,t*(6-t)-j)
            # Each size-two (three) shore has order+3*stubs>=6 (7).
            for a in range((s-t+3*(k-j))//6+1):
                for b in range((s-t+3*(k-j)-6*a)//7+1):
                    r=a+b;u=2*a+3*b
                    if r==0 or r>s-t or (t-j-b)%2:continue
                    low=low0+(b-low0)%2
                    if low>u or low>5*t-j-2*(t-1):continue
                    if t==1 and u-(5-j)<2*(r-1):continue
                    if r==1 and not (cut_possible(t,j,u) and cut_possible(s-t,k-j,u)):continue
                    yield t,j,a,b


def series_parameters(s,k,U):
    """Combined series omission and square-chord slack, no double counting."""
    vals=[]
    for l in range(2,(3*s+5*k)//18+1):
        low=F(3*l,s+2*l)
        high=F(l)/(l+F(2,5)*max(0,l-k//3))
        if low>high:continue
        assert low/l>=1-U
        # S_l/((l-1)*sigma)=(2/3-sigma/l)*(1-(1-U)l/sigma)/(l-1).
        # Its numerator is concave in sigma, so its minimum is at an endpoint.
        lam=F(1,2)-min((F(2,3)-x/l)*(1-(1-U)*l/x) for x in (low,high))/(l-1)
        vals.append(lam)
    return max(vals,default=F(0))


def improved_upper(s,k):
    m=(5*s-k)//2;lmax=(3*s+5*k)//18
    return min(F(s-1,s),max(F(m-1,m+3),1-F(3,s+2*lmax)))


def tree_dp(s,k,weights,reserves):
    """Maximize each objective over a relaxed but exhaustive rooted tree set.

    weights entries: (coefficient of Q2, coefficient of Q3, reserve selector).
    reserves: exact nonnegative lower bounds indexed by (t,j,a,b,selector).
    None, not a numeric sentinel, represents an impossible state.
    """
    types=list(cases(s,k))
    def reserve(t,j,a,b,flag):return reserves.get((t,j,a,b,flag),F(0)) if flag else F(0)
    den=lcm(*(x.denominator for w2,w3,flag in weights for x in (w2,w3)),
            *(reserve(t,j,a,b,flag).denominator for t,j,a,b in types for _,_,flag in weights))
    n=len(weights);zero=(0,)*n;typed={p:[] for p in (0,2,3)}
    for t,j,a,b in types:
        for p in (0,2,3):
            x=a-int(p==2);y=b-int(p==3)
            if min(x,y)<0:continue
            val=tuple(int(den*((w2 if p==2 else w3 if p==3 else 0)-reserve(t,j,a,b,flag)))
                      for w2,w3,flag in weights)
            typed[p].append((t,j,x,y,val))
    childs={p:[(v,h) for v in range(1,s) for h in range(max(0,k-3*(s-v)),min(3*v,k)+1)
               if cut_possible(v,h,p) and cut_possible(s-v,k-h,p)] for p in (2,3)}
    def best(old,new):return new if old is None else tuple(max(x,y) for x,y in zip(old,new))
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    @lru_cache(None)
    def node(S,K,p):
        if p and not (cut_possible(S,K,p) and cut_possible(s-S,k-K,p)):return None
        out=None
        for t,j,a,b,val in typed[p]:
            if t>S or j>K or a+b>S-t or K-j>3*(S-t):continue
            if 6*a+7*b>S-t+3*(K-j):continue
            r=forest(S-t,K-j,a,b)
            if r is not None:out=best(out,add(r,val))
        return out
    @lru_cache(None)
    def forest(S,K,a,b):
        if S<0 or K<0 or K>3*S or S<a+b or 6*a+7*b>S+3*K:return None
        if a+b==0:return zero if S==K==0 else None
        p=2 if a else 3
        if a+b==1:return node(S,K,p)
        out=None
        for v,h in childs[p]:
            if v>S-(a+b-1) or h>K:continue
            r=node(v,h,p)
            if r is None:continue
            q=forest(S-v,K-h,a-int(p==2),b-int(p==3))
            if q is not None:out=best(out,add(r,q))
        return out
    out=node(s,k,0)
    # The tree can have no small cuts, in which case every objective is zero.
    return zero if out is None else tuple(max(F(0),F(x,den)) for x in out)


def first_reduction(N):
    residual=[]
    for s,k in N:
        U=F(s-1,s);W=chord(s,k,U);B=F(s-1,2)-F(max(0,s-k),20)
        lam1=series_parameters(s,k,F(1));lam2=series_parameters(s,k,U)
        r={(6,0,1,0,1):F(13,150)}
        a,b,c,d=tree_dp(s,k,[(F(1,2),F(4,15),1),(lam1,F(4,15),0),
                            (lam2,F(4,15),0),(F(1,2),F(4,15),0)],r)
        ub=min(base(s,k)+a,base(s,k)+b,W+B+c,W+B+d)
        if ub>target(s,k):residual.append((s,k))
    assert residual==[(6,4),(7,3),(8,2),(8,4),(9,3),(10,2),(12,2),(13,1),(15,1),(16,2),(17,1),(19,1)],residual
    print('first tree reduction',len(N),'->',len(residual),residual,flush=True)
    return residual


def shapes(t,j,z):
    """Multisets of (stubs, boundary halfedges) on a connected shore."""
    if t==1:
        if j+z==5 and j<=3:yield ((j,z),)
        return
    types=[(a,b) for a in range(min(j,3)+1) for b in range(z+1) if 1<=5-a-b<=min(5,t-1)]
    def rec(rem,leftj,leftz,start,cs):
        if rem==0:
            if leftj==leftz==0 and sum(b>0 for a,b in cs)>=2:yield tuple(cs)
            return
        for i in range(start,len(types)):
            a,b=types[i]
            if a>leftj or b>leftz or leftj-a>3*(rem-1) or leftz-b>z*(rem-1):continue
            yield from rec(rem-1,leftj-a,leftz-b,i,cs+[(a,b)])
    yield from rec(t,j,z,0,[])


def graph_gen(degree,colors):
    """Exhaustive up to color-preserving relabeling, as proved in manuscript."""
    n=len(degree);complement=sum(degree)>n*(n-1)//2
    d=[n-1-x if complement else x for x in degree];mask=[0]*n
    def rec(u):
        if u==n:
            assert all(x==0 for x in d)
            G=nx.Graph();G.add_nodes_from(range(n))
            G.add_edges_from((i,j) for i in range(n) for j in range(i+1,n)
                             if bool(mask[i]>>j&1)^complement)
            yield G;return
        need=d[u]
        if need==0:yield from rec(u+1);return
        groups=defaultdict(list)
        for v in range(u+1,n):
            if d[v]>0:groups[(colors[v],d[v],mask[v]&((1<<u)-1))].append(v)
        gs=list(groups.values())
        def pick(i,left,sel):
            if i==len(gs):
                if left==0:yield sel
                return
            g=gs[i];rest=sum(len(x) for x in gs[i+1:])
            for c in range(max(0,left-rest),min(left,len(g))+1):yield from pick(i+1,left-c,sel+g[:c])
        d[u]=0
        for vs in pick(0,need,[]):
            for v in vs:d[v]-=1;mask[u]|=1<<v;mask[v]|=1<<u
            if nx.is_graphical(d[u+1:],method='eg'):yield from rec(u+1)
            for v in vs:d[v]+=1;mask[u]^=1<<v;mask[v]^=1<<u
        d[u]=need
    if nx.is_graphical(d,method='eg'):yield from rec(0)


@lru_cache(None)
def shores(t,j,z):
    reps=defaultdict(list);generated=0
    for colors in shapes(t,j,z):
        deg=[5-a-b for a,b in colors]
        for G in graph_gen(deg,colors):
            if not nx.is_connected(G):continue
            assert [G.degree(i) for i in range(t)]==deg
            generated+=1
            nx.set_node_attributes(G,{i:f'{a},{b}' for i,(a,b) in enumerate(colors)},'color')
            h=nx.weisfeiler_lehman_graph_hash(G,node_attr='color');bucket=reps[h]
            if not any(nx.is_isomorphic(G,H,node_match=lambda a,b:a['color']==b['color']) for H,_ in bucket):
                ports=tuple(i for i,(_,b) in enumerate(colors) for _ in range(b));bucket.append((G,ports))
    return tuple(item for bucket in reps.values() for item in bucket)


def laplacian(G):
    n=len(G);L0=sp.zeros(n)
    for i,j in G.edges:L0[i,i]+=1;L0[j,j]+=1;L0[i,j]-=1;L0[j,i]-=1
    return L0


def intervals(G,ports):
    n=len(G);M=laplacian(G);I=sp.zeros(n);I[:-1,:-1]=M[:-1,:-1].inv()
    I2=(M+sp.diag(*(ports.count(i) for i in range(n)))).inv()
    E=list(G.edges)
    def R(A,u,v):return F(A[u,u]+A[v,v]-2*A[u,v])
    rows=tuple((max(F(1,3),R(I2,u,v)),R(I,u,v)) for u,v in E)
    bad=set()
    for mask in range(1,1<<(n-1)):
        crossed=[i for i,(u,v) in enumerate(E) if ((mask>>u)^(mask>>v))&1]
        if len(crossed)<=2:bad.update(crossed)
    return rows,tuple(row for i,row in enumerate(rows) if i not in bad)


@lru_cache(None)
def interval_rows(t,j,z):
    return tuple(intervals(G,ports) for G,ports in shores(t,j,z))


@lru_cache(None)
def local_reserve(t,j,z,U,nonseries):
    best=None
    for pair in interval_rows(t,j,z):
        rows=pair[int(nonseries)]
        if any(lo>min(hi,U) for lo,hi in rows):continue
        value=sum(min((lo-F(1,3))*(U-lo),(min(hi,U)-F(1,3))*(U-min(hi,U)))
                  for lo,hi in rows)
        if best is None or value<best:best=value
    return best


def second_reduction(N):
    residual=[]
    for s,k in N:
        U=improved_upper(s,k);W=chord(s,k,U);B=F(s-1,2)-F(max(0,s-k),20)
        lam1=series_parameters(s,k,F(1));lam2=series_parameters(s,k,U)
        reserves={}
        for t,j,a,b in cases(s,k):
            if t<2 or t>7 or j>3 or 2*a+3*b>6:continue
            low=max(2,t*(6-t)-j);low+=(b-low)%2
            ds=[2*a+3*b] if a+b==1 else list(range(low,2*a+3*b+1,2))
            for flag,cap,ns in [(1,F(1),False),(2,U,False),(3,F(1),True),(4,U,True)]:
                vals=[]
                for z in ds:
                    v=local_reserve(t,j,z,cap,ns)
                    if v is not None:vals.append(v)
                reserves[t,j,a,b,flag]=min(vals) if vals else F(0)
        weights=[(F(1,2),F(4,15),1),(lam1,F(4,15),0),(lam2,F(4,15),0),
                 (F(1,2),F(4,15),0),(F(1,2),F(4,15),2),
                 (lam1,F(4,15),3),(lam2,F(4,15),4)]
        a,b,c,d,e,f,g=tree_dp(s,k,weights,reserves)
        ub=min(base(s,k)+a,base(s,k)+b,W+B+c,W+B+d,W+B+e,base(s,k)+f,W+B+g)
        if ub>target(s,k):residual.append((s,k))
        else:print('interval tree closed',s,k,'margin 3*(A-eps*s-J0)>=',target(s,k)-ub,flush=True)
    print('second tree reduction',len(N),'->',len(residual),residual,flush=True)
    return residual


def J0(G):
    n=len(G);A=laplacian(G);M=sp.zeros(n);M[:-1,:-1]=A[:-1,:-1].inv()
    # Ground at last vertex. Root independence follows from the two-forest identity.
    return F(sum((M[v,v]-M[u,v])**2 for v in range(n) for u in G[v]))


def census(s,k,skip_singleton=False):
    reps=defaultdict(list);joined=0;worst=None
    for z,t,j in cuts(s,k):
        if skip_singleton and t==1:continue
        for G,pa in shores(t,j,z):
            for H,pb in shores(s-t,k-j,z):
                for pp in set(permutations(pb)):
                    if len(set(zip(pa,pp)))!=z:continue
                    B=nx.disjoint_union(G,H);B.add_edges_from((u,t+v) for u,v in zip(pa,pp))
                    if not nx.is_biconnected(B):continue
                    assert min(dict(B.degree()).values())>=2 and max(dict(B.degree()).values())<=5
                    assert 5*s-2*B.number_of_edges()==k
                    joined+=1
                    h=nx.weisfeiler_lehman_graph_hash(B);bucket=reps[h]
                    if any(nx.is_isomorphic(B,X) for X in bucket):continue
                    bucket.append(B)
                    val=J0(B);worst=val if worst is None else max(worst,val)
                    assert val<=budget(s,k)-EPS*s,(s,k,z,t,j,val,budget(s,k),nx.to_graph6_bytes(B,header=False))
    count=sum(len(x) for x in reps.values())
    print('CENSUS',s,k,'joined',joined,'classes',count,'max J0',worst,
          'gap',budget(s,k)-worst if worst is not None else None,flush=True)
    return count


def singleton_twelve():
    # If all small cuts are singleton cuts, the only such cut is at the degree-3 vertex.
    s,k=12,2;m=(5*s-k)//2;U0=F(m-1,m+8);U1=F(m-1,m+3)
    W=chord(s,k,U0)+3*(U1-U0)*(U1-F(1,3))
    ub=W+F(s-1,2)-F(s-k,20)+F(4,15)
    assert ub<=target(s,k)
    print('order-12 singleton-only margin',target(s,k)-ub,flush=True)


def main():
    scalar_cases();N=profile_candidates();print('coarse residual',len(N),flush=True)
    R=first_reduction(N);R=second_reduction(R)
    expected=[(7,3),(8,2),(9,3),(10,2),(12,2),(13,1)]
    assert R==expected,R
    singleton_twelve()
    counts=[census(s,k,skip_singleton=(s,k)==(12,2)) for s,k in R]
    assert counts==[3,3,111,178,20,32],counts
    print('small-cut graph classes',sum(counts),'PASS',flush=True)
    print('PASS: all nontrivial biconnected small-cut local budgets',flush=True)

if __name__=='__main__':main()

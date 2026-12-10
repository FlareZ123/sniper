"""Exact local replacement margins for the cubic extremizer structure theorem.

Uses the prior cubic_sharp47 residual certificate and the forest identity.
No floating-point inequality or unproved graph search bound is used.
"""
from fractions import Fraction as F
from itertools import combinations
from math import prod
import networkx as nx
from finite_cubic47 import compositions

c=F(395,1512);ell=F(613,1512);delta=F(25,756);eta=F(1,200)
def A(s,k):return (c+F(1,3))*s+ell*(k-2)-1
def U(s,k):return F(19*s+5*k-30,36)
def charge(s,k):return {0:F(0),2:2*delta,4:delta}[(s-k+2)%6]


def tree_losses(k):
    """Uniform external-mass optimal attachment distances, with/without dummy cap."""
    dp=[0]*(k+1)
    def cut(a):return 2*a*(k-a) if a>1 else 0
    for i in range(2,k+1):
        dp[i]=min(dp[a]+dp[i-a]+cut(a)+cut(i-a) for a in range(1,i))
    no_dummy=min(sum(dp[a]+cut(a) for a in p) for p in compositions(k,3,1))
    return F(no_dummy,k*k),F(dp[k],k*k)


def kernel_data(edges):
    """Tree edge indices and their full multigraph fundamental cut sizes."""
    ts=[]
    for inds in combinations(range(len(edges)),3):
        g=nx.Graph();g.add_nodes_from(range(4));g.add_edges_from(edges[i] for i in inds)
        if not nx.is_tree(g):continue
        cuts={}
        for i in inds:
            h=g.copy();h.remove_edge(*edges[i]);side=nx.node_connected_component(h,edges[i][0])
            cuts[i]=sum((u in side)!=(v in side) for u,v in edges)
        ts.append((inds,cuts))
    return ts


def j0(ts,ls):
    """Exact root-independent squared-port sum on a subdivided kernel."""
    Z=0;ws=[0]*6;F2=F(0)
    for inds,cuts in ts:
        omitted=[i for i in range(6) if i not in inds];wt=prod(ls[i] for i in omitted);Z+=wt
        for i in inds:ws[i]+=wt
        F2+=wt*(sum(F(ls[i],cuts[i]) for i in inds)+sum(F(ls[i]-1,2) for i in omitted))
    L=sum(F(ls[i])-2*F(Z-ws[i],Z)+F((Z-ws[i])**2,Z*Z*ls[i]) for i in range(6))
    return (L+2*F2/Z)/3


def four_branch(k):
    kernels=[list(combinations(range(4),2)),[(0,1),(0,1),(1,2),(2,3),(2,3),(3,0)]]
    best=F(0);wit=None;count=0
    for idx,e in enumerate(kernels):
        ts=kernel_data(e)
        for ls in compositions(k+6,6,1):
            if idx==1 and (ls[0]==ls[1]==1 or ls[3]==ls[4]==1):continue
            count+=1;j=j0(ts,ls)
            if j>best:best=j;wit=(idx,ls)
    return best,count,wit


def check():
    margins=[]
    def accept(s,k,upper,loss):
        margin=A(s,k)-upper-loss-charge(s,k)
        assert margin>=eta,(s,k,margin,upper,loss)
        margins.append((margin,s,k))
    # k<=2 have zero port-distance cost; earlier exact point-port maxima.
    for s,k,j in [(7,1,F(300611,124124)),(9,1,F(2853437,871332)),(6,2,F(4817,2190))]:accept(s,k,j,F(0))
    for s,k in [(11,1),(13,1),(15,1),(8,2),(10,2),(12,2)]:accept(s,k,U(s,k),F(0))
    assert A(4,2)-F(113,84)==delta
    assert A(5,1)==F(395,252)
    counts=[]
    for k in range(3,34):
        L0,L1=tree_losses(k);v=F(k-1,3*k)
        # Random assignment + cross-variance gives max(0,L-v).
        net0=max(F(0),L0-v);net1=max(F(0),L1-v)
        accept(k,k,F(2*(k*k-1),3*(k+2)),net0) # cycle
        accept(k+2,k,U(k+2,k),net0)             # two branch vertices
        if k<=11:
            j,count,wit=four_branch(k);counts.append(count)
            accept(k+4,k,j,L1)
            print('four-branch',k,'length vectors',count,'max J0',j,'witness',wit,flush=True)
        else:accept(k+4,k,U(k+4,k),L1)
        for s in (k+6,k+8,k+10):accept(s,k,U(s,k),net1)
        # Increasing s by six preserves the residue charge and improves A-U.
    assert 34**8<2**41
    assert F(34,3)-F(1478,1512)-F(41,4)-2*delta>=eta
    print('four-branch total vectors',sum(counts),'finite margins',len(margins),'minimum',min(margins),flush=True)
    print('all replacement margins >= 1/200; diamond equality charge 25/756; tail anchor PASS',flush=True)

if __name__=='__main__':check()

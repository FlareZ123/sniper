"""Sharp lower-bound attainment iff r <= 2h-1; independent NetworkX four-layer witness.
Uses the two-path circulation criterion of Agent6 (cut-parity-flow-agent6.md).
"""
import networkx as nx
from pentagon_phase_reflection_mix_agent102 import path
from minimum_matched_support_agent102 import minimum_support,matchable
from reflection_support_four_split_agent102 import cover as earlier,check

def parameters(n,s):
    h=(n+2*(s+1))//(2*(s+1));r=(2*(s+1)*h-1-n)//2
    return h,r

def extended_support(n,s):
    h,r=parameters(n,s)
    assert 2<=s<=(n-1)//2 and h<r<=2*h-1
    b=r-h;W=[0,1]
    for j in range(1,h):
        z=2*s*j-2*min(j-1,b)-1;W.extend((z,n+2*(j<=b)-z))
    assert len(set(W))==2*h
    return W

def circulation(n,E):
    G=nx.MultiDiGraph();G.add_nodes_from(range(n),demand=0)
    for i,(u,v,lo,hi) in enumerate(E):
        assert 0<=lo<=hi
        G.nodes[u]['demand']+=lo;G.nodes[v]['demand']-=lo
        G.add_edge(u,v,key=i,capacity=hi-lo,weight=0)
    _,F=nx.network_simplex(G)
    return [lo+F[u][v][i] for i,(u,v,lo,hi) in enumerate(E)]

def aggregate(R,B,sg,a,b):
    m=len(R);E=[];ids={}
    for Q in (R,B):
        j=0;z=0
        for x in Q[:-1]:
            z+=sg[x];u,v=(j,j+1) if Q is R else (m+j+1,m+j)
            E.append((u,v,max(0,z),min(a,z+b)));j+=1
    E.append((m-1,2*m-1,a,a));pos={x:m+i for i,x in enumerate(B)}
    for i,x in enumerate(R):
        u,v=(pos[x],i) if sg[x]==1 else (i,pos[x]);ids[x]=len(E);E.append((u,v,0,1))
    return E,ids,circulation(2*m,E)

def two_positive(R,B,sg):
    E,ids,F=aggregate(R,B,sg,2,0)
    Q=[(u,v,int(f==2),int(f>0)) for (u,v,_,_),f in zip(E,F)]
    g=circulation(2*len(R),Q);A={x for x in R if g[ids[x]]}
    return [A,set(R)-A]

def split_four(R,B,sg):
    E,ids,F=aggregate(R,B,sg,2,2);A={x for x in R if F[ids[x]]};Z=set(R)-A
    out=[]
    for T,k in [(A,1),(Z,-1)]:
        out+=two_positive([x for x in R if x in T],[x for x in B if x in T],{x:k*sg[x] for x in T})
    return out

def cover(n,s):
    h,r=parameters(n,s)
    if r<=h or h==1 or s<=1:return earlier(n,s)
    if r>2*h-1:return None
    W=set(extended_support(n,s));R=path(n,0,1);B=path(n,s,s+1);R=R[-1:]+R[:-1]
    sr={x:1-2*(i%2) for i,x in enumerate(R)};sb={x:1-2*(i%2) for i,x in enumerate(B)}
    assert len({sr[x]*sb[x] for x in W})==1
    return split_four([x for x in R if x in W],[x for x in B if x in W],{x:sr[x] for x in W})+[set(R)-W]

if __name__=='__main__':
    cnt=unattain=0
    for n in range(7,502,2):
        for s in range(2,(n-1)//2+1):
            h,r=parameters(n,s)
            if h<r<=2*h-1:
                W=extended_support(n,s);R=path(n,0,1);B=path(n,s,s+1)
                E=[{frozenset((u,v)) for u,v in zip(P,P[1:]+P[:1])} for P in [R,B]]
                assert all(frozenset((u,v)) in E[i%2] for i,(u,v) in enumerate(zip(W,W[1:]+W[:1])))
                C=cover(n,s);check(n,s,C);cnt+=1
                if n<=39:assert len(minimum_support(R,B))==2*h
            elif h>=2 and r>2*h-1 and n<=39:
                assert len(minimum_support(path(n,0,1),path(n,s,s+1)))>2*h;unattain+=1
    assert cnt==1481 and unattain==69
    print(cnt,'extended sharp supports and actual covers;',unattain,'strict nonattainment cases PASS')

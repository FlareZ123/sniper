"""Exact finite arithmetic and graph/transport diagnostics for A75 D=4.
Uses networkx/numpy and the previous diameter-three integer flow helper.
The candidate enumeration is exhaustive for each fixed r except the stated
r=12 exceptional congruence, not a scan of arbitrary bounded valencies.
"""
from math import isqrt
from fractions import Fraction
import numpy as np
import networkx as nx
from check_diameter3_covers75 import Field, flow, matching, witness, supported


def divisors(n):
    n=abs(n);assert n
    return sorted({d for i in range(1,isqrt(n)+1) if n%i==0 for d in (i,n//i)})


def check(r,s,t,d):
    if s<2 or t<2 or d<1:return
    k=t*(t+s-1)
    if k%s:return
    l=k//s
    if not r<=l:return
    if r*(t+d-1)!=d*(2*t+s-1+d):return
    if k*(k-s)%r:return
    n=1+k+k*(k-s)//r
    b=t+d;a=b+s-1-r
    if a<0:return
    if ((n-1)*b-k)%(a+b):return
    f=((n-1)*b-k)//(a+b);g=n-1-f
    if min(f,g)<=0:return
    if (r-1)*n*t%(2*t+s-1):return
    m=(r-1)*n*t//(2*t+s-1);h=(r-1)*n-m
    if min(m,h)<=0:return
    if n*l%(s+1):return
    return (r,s,t,d,k,l,n,a,b)


def cases(r):
    out=[];exception=False
    for d in range(1,r):
        A=r-2*d;c=(d-1)*(r-d)
        if d==1:
            C=(r-1)**2*(r*r+1)*(r*r+r-1)
            for delta in divisors(C):
                if (delta+1)%r==0:out.append(((r-2)*(delta+1)//r,(delta+1)//r,d))
        elif d==r-1:continue
        elif A==0:
            s=d-1
            if s<2:continue
            if s==5:
                exception=True;continue
            C=(s-5)**2*(s-1)*(s+1)**2*(2*s+1)
            for delta in divisors(C):
                if (delta-s+1)%2==0:out.append((s,(delta-s+1)//2,d))
        else:
            C=c*(c+A)
            for s in divisors(C):
                if (d*s-c)%A==0:out.append((s,(d*s-c)//A,d))
    return sorted({x for s,t,d in out if (x:=check(r,s,t,d)) is not None}),exception


def quotient_result(row):
    r,s,t,d,k,l,n,a,b=row
    return l==r or (s==2 and l<=2*r-1)


def arithmetic():
    solved=[];unresolved=[]
    for r in range(2,31):
        a,exception=cases(r)
        if not exception and all(map(quotient_result,a)):solved.append(r)
        else:unresolved.append(r)
        print('r, unresolved exceptional family, triangular candidates:',r,exception,a)
    assert all(cases(r)[0]==([] if r not in (3,6) else [(3,2,2,1,6,3,15,1,3)] if r==3 else [(6,2,4,3,20,10,81,2,7)]) for r in range(2,10))
    assert solved==[2,3,4,5,6,7,8,9,11,13,15,16,17,18,19,20,21,23,24,25,27,29]
    print('covered sheet counts <=30:',solved,'remaining:',unresolved)


def wells():
    # Extraspecial 2-group: (a,z)*(b,w)=(a xor b,z xor w xor B(a,b)),
    # B(a,b)=sum_{i>j} a_i b_j. Five involutions anticommute modulo center.
    G=nx.Graph();G.add_nodes_from(range(32))
    for a in range(16):
        for z in range(2):
            for b in (1,2,4,8,15):
                B=sum(((a>>i)&1)*((b>>j)&1) for i in range(4) for j in range(i))%2
                G.add_edge(2*a+z,2*(a^b)+(z^B))
    return G


def foster_half():
    F=nx.LCF_graph(90,[17,-9,37,-37,9,-17],15)
    G=nx.Graph();G.add_nodes_from(range(0,90,2))
    for x in G:
        for z in F[x]:
            for y in F[z]:
                if x!=y:G.add_edge(x,y)
    return nx.convert_node_labels_to_integers(G,ordering='sorted')


def affine_net(F,H):
    q=F.q;C=[min(F.add(i,h) for h in H) for i in range(q)]
    labels=sorted(set(C));r=len(labels);idx={t:i for i,t in enumerate(labels)}
    G=nx.Graph();G.add_nodes_from(range(2*q*r))
    for i in range(q):
        for j in range(q):
            for a in labels:
                b=C[F.sub(F.mul(i,j),a)]
                G.add_edge(i*r+idx[a],q*r+j*r+idx[b])
    return G


def hadamard(n):
    G=nx.Graph();G.add_nodes_from(range(4*n))
    for i in range(n):
        for j in range(n):
            for a in range(2):G.add_edge(2*i+a,2*n+2*j+(a^((i&j).bit_count()%2)))
    return G


def graph_data(G):
    A=nx.to_numpy_array(G,dtype=int,nodelist=range(len(G)))
    D=np.array([[dist[i] for i in range(len(G))] for x,dist in sorted(nx.all_pairs_shortest_path_length(G))])
    k=int(A[0].sum());s=int((A@A)[A==1][0])+1;c=int((A@A)[D==2][0]);r=int((D[0]==4).sum())+1
    assert D.max()==4 and (A.sum(axis=1)==k).all()
    cs=[0,1,c,k-s,k];bs=[k,k-s,(r-1)*c,1,0]
    for x in range(len(G)):
        for y in range(len(G)):
            d=D[x,y];N=np.flatnonzero(A[y]);assert (D[x,N]==d-1).sum()==cs[d] and (D[x,N]==d+1).sum()==bs[d]
    F=[frozenset(np.flatnonzero((D[x]==0)|(D[x]==4))) for x in range(len(G))]
    assert all(F[y]==F[x] for x in range(len(G)) for y in F[x])
    assert all(len(f)==r for f in F)
    return A,D,k,s,c,r,F


def expected(k,s,c,r,d,rho):
    ep=(1-rho)/k;al=rho-ep;p=k-s;h=k-r-s+1
    if d==1:
        if c>1:return abs(al)+p*ep
        if h>0:return max(al,0)+2*p*ep
        return al+3*p*ep
    if d==2:
        if r==2 and c==1:return 2-ep*(k-1 if k>2 else 0)
        m=k-r*c;active=m if s==1 else m-s+1
        return 2-ep*(2*c+active)
    if d==3:return 3-2*(k-s)*ep
    return 4-2*k*ep


def graph_checks():
    F2=Field(2,(0,));F3=Field(3,(0,));F4=Field(2,(1,1));F5=Field(5,(0,));F9=Field(3,(1,0))
    graphs=[wells(),foster_half(),hadamard(4),hadamard(8)]+[affine_net(F,H) for F,H in [(F2,[0]),(F3,[0]),(F4,[0]),(F4,[0,1]),(F5,[0]),(F9,[0,1,2])]]
    pairs=flows=strongfail=0
    for G in graphs:
        A,D,k,s,c,r,F=graph_data(G);n=len(G);cnt=0
        assert s==1 or c==1
        for x in range(n):
            reps={next(i for i in range(n) if D[x,i]==j) for j in range(1,5)}
            for y in range(n):
                if x==y:continue
                d=int(D[x,y]);M,N,P,Q,E,Z=witness(A,D,x,y)
                assert supported(E) and supported(Z)
                if d==2:
                    assert matching(M,N,E)==(k-r*c if s==1 else k-r-s+1)
                    assert Z=={(u,w) for u in P for w in Q if F[u]!=F[w]}
                    if len(P)==1:
                        assert not Z
                        if M:
                            strongfail+=1
                            assert all(D[u,Q[0]]==2 for u in M) and all(D[P[0],w]==2 for w in N)
                if d==3:assert not E and len(Z)==1
                SL={u for u,w in Z};SR={w for u,w in Z}
                J={(u,w) for u in P if u not in SL for w in Q if w not in SR and D[u,w]==d+1}
                assert supported(J)
                pairs+=1
                if x==0 or (x<4 and y in reps):
                    for rho in [Fraction(0),Fraction(1,2*(k+1)),Fraction(1,k+1),Fraction(1,3),Fraction(1,2),Fraction(1)]:
                        assert flow(A,D,x,y,rho)==expected(k,s,c,r,d,rho),(k,s,c,r,d,rho)
                        flows+=1;cnt+=1
        print('graph order,k,s,c,r,flow checks:',n,k,s,c,r,cnt)
    print('graphs, ordered pairs, exact flows, strong failures:',len(graphs),pairs,flows,strongfail)

if __name__=='__main__':
    arithmetic();graph_checks()

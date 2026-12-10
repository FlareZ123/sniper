"""Exact bridge-component dynamic programming and hub/cap tree diagnostics.

The generic library replay uses small component cutoffs, not an unrestricted
large-order enumeration. The structural DP uses the proved eventual classification.
All objective comparisons and all electrical solves are exact Fractions.
"""
from collections import defaultdict, deque
from fractions import Fraction as F
from math import lcm
import argparse
import networkx as nx
from cubic_sharp47 import graphs, inverse


def j_matrix(G, d=3):
    """J_H(alpha)=alpha^T Q alpha; lambda=(d-1)/(d-2) on target star."""
    n=len(G); Q=[[F(0)]*n for _ in range(n)]
    for v in G:
        nodes=[u for u in G if u!=v]; ix={u:i for i,u in enumerate(nodes)}; rows=[]
        for lam in (F(1),F(d-1,d-2)):
            M=[[F(0)]*(n-1) for _ in range(n-1)]
            for a,b in G.edges():
                g=1/lam if v in (a,b) else F(1)
                if a!=v: M[ix[a]][ix[a]]+=g
                if b!=v: M[ix[b]][ix[b]]+=g
                if a!=v and b!=v: M[ix[a]][ix[b]]-=g; M[ix[b]][ix[a]]-=g
            I=inverse(M); rows.append([[I[ix[u]][j]/lam for j in range(n-1)] for u in G[v]])
        for p,q in zip(*rows):
            for r in nodes:
                for z in nodes:
                    Q[r][z]+=p[ix[r]]*q[ix[z]]
    return [[(Q[i][j]+Q[j][i])/2 for j in range(n)] for i in range(n)]


def cap(d):
    G=nx.complete_graph(d+2);G.remove_edges_from([(0,1),(0,2)])
    G.remove_edges_from((i,i+1) for i in range(3,d+2,2))
    return G


def cap_formula(d,n):
    c=d+2; lam=F(d-1,d-2);M=1-F(c,n); S=1-F(c-1,n);mu=F(n-1,d*n)
    GT=F(d,d-1)*(M-mu)**2
    GA=S*S/(d*(d-1)*(d+1)*(1+d*lam))
    GC=2*M*M/(3*d*(d-1))+(d-3)*M*M/(3*d*(d+2)*(1+(d+1)*lam))
    return GT+2*GA+(d-1)*GC+c*d*mu*mu-M*M


def port_polynomial(G,ports,d=3):
    """For alpha=(1+attached branch masses)/n, J*n^2 = (C+B.m+m^T A m)/D."""
    Q=j_matrix(G,d); D=lcm(*(x.denominator for row in Q for x in row));R=[[int(x*D) for x in row] for row in Q]
    return D, sum(map(sum,R)), [2*sum(R[i]) for i in ports], [[R[i][j] for j in ports] for i in ports]


def eval_poly(poly,masses):
    D,C,B,A=poly;k=len(masses)
    return F(C+sum(B[i]*masses[i] for i in range(k))+sum(A[i][j]*masses[i]*masses[j] for i in range(k) for j in range(k)),D)


def compositions(t,k,minimum=0,step=1):
    """Ordered k-tuples >= minimum, congruent to minimum modulo step, summing to t."""
    if k==0:
        if t==0: yield ()
        return
    if t<k*minimum or (t-k*minimum)%step: return
    if k==1:
        yield (t,);return
    for a in range(minimum,t-(k-1)*minimum+1,step):
        for tail in compositions(t-a,k-1,minimum,step): yield (a,)+tail


def representatives(s,k):
    """All isomorphism classes with k degree-2 ports, remaining degree 3."""
    groups=defaultdict(list)
    fixed=((0,1),(0,2)) if k==1 else (((0,1),(0,2),(0,3)) if k==0 else ())
    for es in graphs([2]*k+[3]*(s-k),fixed):
        G=nx.Graph();G.add_nodes_from(range(s));G.add_edges_from(es)
        if not nx.is_connected(G):continue
        h=nx.weisfeiler_lehman_graph_hash(G)
        if any(nx.is_isomorphic(G,H) for H in groups[h]):continue
        groups[h].append(G);yield G


def library(max_component,max_order):
    """All possible components within cutoff, excluding sizes impossible at max_order."""
    lib=[(1,3,(1,0,[0]*3,[[0]*3 for _ in range(3)]),'hub')]
    for s in range(3,min(max_component,max_order)+1):
        for k in range(s+1):
            if (s-k)%2 or s+5*k>max_order:continue
            if k==0 and s<4:continue
            for G in representatives(s,k):
                if list(nx.bridges(G)):continue
                lib.append((s,k,port_polynomial(G,list(range(k))),nx.to_graph6_bytes(G,header=False).decode().strip()))
    return lib


def maximum(n,lib):
    """Exact maximum on given component library. Return gap and rooted witness.

    DP F[s] includes the bridge to parent (cut sides s,n-s), so a full root
    only sums child DP values and its own J. All rewards scaled by n^2.
    """
    def S(s): return s*s+(n-s)**2
    dp={};back={}
    for s in range(5,n,2):
        best=None;wit=None
        for h,k,P,name in lib:
            if k==0 or h>s:continue
            # Enumerate all actual parent ports since Q need not be symmetric in ports.
            for parent in range(k):
                for a in compositions(s-h,k-1,5,2):
                    if any(x not in dp for x in a):continue
                    m=list(a);m.insert(parent,n-s)
                    val=eval_poly(P,m)+S(s)+sum(dp[x] for x in a)
                    if best is None or val>best:best=val;wit=(h,k,name,parent,a)
        if best is not None:dp[s]=best;back[s]=wit
    best=None;root=None
    for h,k,P,name in lib:
        if h>n:continue
        for a in compositions(n-h,k,5,2):
            if any(x not in dp for x in a):continue
            val=eval_poly(P,a)+sum(dp[x] for x in a)
            if best is None or val>best:best=val;root=(h,k,name,None,a)
    if best is None:return None,None
    def expand(w):
        h,k,name,parent,a=w
        return (name,parent,tuple(expand(back[x]) for x in a))
    return best/(n*n)-F((n-1)**2,3*n),expand(root)


def structural_maximum(n):
    """Eventual exact unrestricted maximum; below threshold, restricted maximum.

    O(n^2) rational operations and O(n) state values. Root at a cap, which
    exists in every admissible tree. All rewards scaled by n^2.
    """
    if n%2 or n<10: return None,None
    q={4:0,2:1,0:2}[n%6]
    if n-4*q<10:return None,None
    def S(s):return s*s+(n-s)**2
    C=F(395*n*n,252)-F(314*n,63)+F(950,63)
    def diamond(a,b):
        assert a+b==n-4
        return F(113*n*n,84)-F(79*n,21)+F(179,21)-F(5*a*b,3)
    dp={};back={}
    for s in range(5,n,2):
        for j in range(q+1):
            best=C if (s,j)==(5,0) else None;wit=('cap',) if best is not None else None
            if j and (s-4,j-1) in dp:
                val=diamond(n-s,s-4)+dp[s-4,j-1]
                if best is None or val>best:best=val;wit=('diamond',(s-4,j-1))
            for a in range(5,s-5,2):
                b=s-1-a
                for i in range(j+1):
                    if (a,i) not in dp or (b,j-i) not in dp:continue
                    val=dp[a,i]+dp[b,j-i]
                    if best is None or val>best:best=val;wit=('hub',(a,i),(b,j-i))
            if best is not None:dp[s,j]=best+S(s);back[s,j]=wit
    if (n-5,q) not in dp:return None,None
    def expand(s,j):
        name,*kids=back[s,j]
        return (name,tuple(expand(*x) for x in kids))
    return (C+dp[n-5,q])/(n*n)-F((n-1)**2,3*n),('cap',(expand(n-5,q),))

def greedy_tree(d,I):
    """Breadth-first placement of I degree-d nodes (I=0 gives one edge)."""
    T=nx.Graph();T.add_node(0)
    if I==0:T.add_edge(0,1);return T
    frontier=deque([0]);used=0;next_id=1
    while frontier and used<I:
        v=frontier.popleft();used+=1
        for _ in range(d if v==0 else d-1):
            T.add_edge(v,next_id);frontier.append(next_id);next_id+=1
    return T


def weighted_distance(T,d):
    weights={v:(d+2 if T.degree(v)==1 else 1) for v in T};n=sum(weights.values());h=len(T)
    W=sum(weights[u]*weights[v]*nx.shortest_path_length(T,u,v) for u in T for v in T if u<v)
    a=F(d*d-3,d-1);b=F(d+1,d-1)
    W0=sum(nx.shortest_path_length(T,u,v) for u in T for v in T if u<v)
    assert W==a*a*W0+(a*b*h+b*b)*(h-1)
    return n,F(2*W,n*n)


def greedy_value(d,I):
    T=greedy_tree(d,I);n,dist=weighted_distance(T,d);L=sum(T.degree(v)==1 for v in T)
    return F(len(T)-1)+L*cap_formula(d,n)-F((n-1)**2,d*n)-dist


def direct_gap(G):
    Q=j_matrix(G);n=len(G)
    return sum(map(sum,Q),F(0))/(n*n)-F((n-1)**2,3*n)


def check():
    for d in (3,5,7):
        P=port_polynomial(cap(d),[0],d)
        for n in (d+2,2*(d+2),100,1000):
            assert eval_poly(P,[n-d-2])/(n*n)==cap_formula(d,n)
        for I in range(15):weighted_distance(greedy_tree(d,I),d)
    print('12 cap formulas and 45 weighted Wiener identities PASS',flush=True)
    # Full component library necessary at these small orders; direct cubic enumeration independent of DP.
    lib=library(8,8)
    for n in (4,6,8):
        vals=[direct_gap(G) for G in representatives(n,0)]
        val,_=maximum(n,lib)
        assert val==max(vals)
        print('full cubic order',n,'classes',len(vals),'maximum',val,flush=True)
    # Restricted cutoff 8: compare with exact pure-family optimum, no global claim.
    lib=library(8,34)
    good=[x for x in lib if x[3]=='hub' or x[:2]==(5,1)]
    for n in (10,16,22,28,34):
        vg,_=maximum(n,good);I=(n-10)//6
        assert vg==greedy_value(3,I)==structural_maximum(n)[0]
        v,_=maximum(n,lib)
        assert v>=vg
        print('n',n,'cutoff8 gain over greedy',v-vg,flush=True)
    D=nx.complete_graph(4);D.remove_edge(0,1);P=port_polynomial(D,[0,1])
    for n in range(14,101,2):
        for a in range(5,n-8,2):
            b=n-4-a
            assert eval_poly(P,[a,b])==F(113*n*n,84)-F(79*n,21)+F(179,21)-F(5*a*b,3)
    print('diamond polynomial PASS',flush=True)
    for n in range(14,35,2):
        v,_=maximum(n,lib);w,_=structural_maximum(n)
        assert v>=w
        print('n',n,'cutoff8 gain over structural DP',v-w,flush=True)
    print('all diagnostics PASS',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--structural-order',type=int);ap.add_argument('--order',type=int);ap.add_argument('--max-component',type=int,default=8)
    a=ap.parse_args()
    if a.structural_order:
        v,w=structural_maximum(a.structural_order);print('structural maximum',v,'witness',w)
    elif a.order:
        v,w=maximum(a.order,library(a.max_component,a.order));print('restricted maximum',v,'witness',w)
    else:check()

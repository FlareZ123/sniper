"""Check energy representations of stationary NBRW hitting time and both Kemeny constants."""
from fractions import Fraction as F
import itertools,sys
import networkx as nx
from nbwalk_return import solve,chain
from nbwalk_check import hit

def energy(g,b,res):
    z=nx.Graph();z.add_nodes_from(g);z.add_edges_from(e for e,r in res.items() if not r)
    blocks=list(nx.connected_components(z));idx={v:i for i,B in enumerate(blocks) for v in B};n=len(blocks)
    if n==1:return F(0)
    L=[[F(0)]*n for _ in blocks];s=[sum(b[v] for v in B) for B in blocks]
    for (u,v),r in res.items():
        i,j=idx[u],idx[v]
        if i==j:continue
        c=1/r;L[i][i]+=c;L[j][j]+=c;L[i][j]-=c;L[j][i]-=c
    x=solve([row[:-1] for row in L[:-1]],[[y] for y in s[:-1]])
    return sum(y*xx[0] for y,xx in zip(s,x))

def target_energy(g,A,t):
    d=dict(g.degree());S=set(g)-A
    c={x:t/(d[x]-1+t) if x in S and d[x]>1 else F(0) for x in g}
    res={(u,v):F(0) if u in A and v in A else 1-c[u]-c[v] for u,v in g.edges()}
    G=g.copy();root=next(iter(A))
    for v in A-{root}:G.add_edge(root,v);res[(root,v)]=F(0)
    b={x:F(d[x]) if x in S else F(0) for x in g};b[root]=-sum(b.values())
    E=energy(G,b,res)
    return E,sum(d[x]*c[x] for x in S)

def check(g,allsets=True):
    N=2*g.number_of_edges();d=dict(g.degree());n=len(g)
    groups=[{v} for v in g]
    if allsets:groups=[set(A) for k in range(1,n) for A in itertools.combinations(g,k)]
    cnt=0
    for A in groups:
        S=set(g)-A
        for t in (F(0),F(1,2),F(1)):
            E,c=target_energy(g,A,t)
            H=(E+c)/N
            assert H==hit(g,S,t),(g.edges,A,t,H,hit(g,S,t))
            cnt+=1
        if min(d.values())>=2:
            lo=sum(F(4,d[u]+d[v]) for u,v in g.edges() if u in S and v in S)/N
            assert hit(g,S,F(0))-hit(g,S,F(1))>=lo
    if min(d.values())<2 or max(d.values())==2:return cnt,0
    arcs,ids,Q=chain(g);I=[[F(i==j) for j in range(N)] for i in range(N)]
    Z=solve([[I[i][j]-Q[i][j]+F(1,N) for j in range(N)] for i in range(N)],I)
    res={(u,v):1-F(1,d[u])-F(1,d[v]) for u,v in g.edges()}
    for v in g:
        b={x:F(d[x]) for x in g};b[v]-=N;E=energy(g,b,res)
        plus,c=target_energy(g,{v},F(1));pi=F(d[v],N);J=1/pi-1
        ports=[ids[(v,u)] for u in g[v]]
        Zv=sum(Z[i][j] for i in ports for j in ports)/d[v]-pi
        assert Zv==pi*E/N+pi*n/N+F(1,d[v])-F(2,N),(g.edges,v,Zv,E)
        gam=pi*(plus-E-J**2)/N
        assert gam==pi*hit(g,set(g)-{v},F(1))-Zv
        assert 0<=gam<=F(d[v]-1,d[v])*(1-pi)**2
    return cnt,n

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 6;ng=nt=nv=0
    for g in nx.graph_atlas_g():
        if not 2<=len(g)<=lim or not nx.is_connected(g):continue
        a,b=check(g,allsets=len(g)<=5);ng+=1;nt+=a;nv+=b
    print(f'PASS graphs={ng} interpolated_target_energy_identities={nt} local_trace_and_gap_identities={nv} max_n={lim}; rational arithmetic')
if __name__=='__main__':main()

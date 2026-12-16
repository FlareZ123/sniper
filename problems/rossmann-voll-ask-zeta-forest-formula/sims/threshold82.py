from itertools import product, combinations
from fractions import Fraction
import networkx as nx
from math import prod, factorial

def rank_aug(n, edges, b, plus=False):
    # threshold component rank, root index n; signs balanced iff bipartite.
    a=[(i,j,b[i]+b[j]) for i,j in edges]+[(i,n,b[i]) for i in range(n)]
    ans=0
    for t in range(1,2*max(b,default=0)+1):
        adj=[[] for _ in range(n+1)]
        for i,j,w in a:
            if w>=t: adj[i].append(j); adj[j].append(i)
        seen=set()
        for i in range(n+1):
            if i in seen: continue
            c={i:0}; st=[i]; bip=True
            while st:
                x=st.pop()
                for y in adj[x]:
                    if y in c: bip &= c[y]!=c[x]
                    else: c[y]=1-c[x]; st.append(y)
            seen.update(c)
            ans+=len(c)-1+(plus and bip==False and n not in c)
    return ans-sum(b)

def coeff(n, edges,k,q,plus=False):
    total=Fraction()
    for b in product(range(k+1),repeat=n):
        s=sum(x>0 for x in b);e=sum(b)-s-rank_aug(n,edges,b,plus)
        total+=(q-1)**s*Fraction(q)**e
    return total

def motif(n, edges):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(edges)
    p=c=m=0
    for S in combinations(range(n),4):
        ds=sorted(dict(g.subgraph(S).degree()).values())
        p+=ds==[1,1,2,2];c+=ds==[2,2,2,2];m+=ds==[1,1,1,1]
    return 4*p+8*c+8*m,sum(nx.triangles(g).values())//3

def binom(a,j):
    return prod(a-i for i in range(j))//factorial(j)

def jets(n,edges,k,plus=False,J=4):
    out=[0]*(J+1)
    for b in product(range(k+1),repeat=n):
        s=sum(x>0 for x in b)
        if s>J: continue
        e=sum(b)-s-rank_aug(n,edges,b,plus)
        for j in range(s,J+1): out[j]+=binom(e,j-s)
    return out

def convolution(a,b,J):
    return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(J+1)]

def comp_square(a,J):
    return [sum(a[i]*binom(i,j-i)*2**(2*i-j) for i in range((j+1)//2,j+1)) for j in range(J+1)]

def diff_jet(n,edges,plus=False,J=4):
    f,h=jets(n,edges,1,plus,J),jets(n,edges,2,plus,J)
    ff=convolution(f,f,J);fs=comp_square(f,J)
    return [x+y-2*z for x,y,z in zip(ff,fs,h)]

if __name__=='__main__':
    count=0;bad=[];pluszero=[]
    for g in nx.graph_atlas_g():
        n=len(g);e=list(g.edges)
        if n>6:continue
        m,t=motif(n,e)
        assert diff_jet(n,e)==[0,0,0,0,m],(n,e,diff_jet(n,e),m)
        assert diff_jet(n,e,True)==[0,0,0,0,m-6*t],(n,e,diff_jet(n,e,True),m,t)
        if m and n<=5:
            for q in (2,3,7):
                f=coeff(n,e,1,q);d=f*f+coeff(n,e,1,q*q)-2*coeff(n,e,2,q)
                if d<=0:bad.append((n,e,q,d))
        if m-6*t==0 and t:pluszero.append((n,e))
        count+=1
    print('graphs signed jets:',count,'negative sign nonpositive D examples:',bad[:10],len(bad),'plus fourth-jet cancellations:',pluszero)
    assert not bad

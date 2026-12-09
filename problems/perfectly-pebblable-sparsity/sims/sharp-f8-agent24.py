import itertools as it
from collections import Counter
from fractions import Fraction

def comps(n, mask, adj):
    seen=0; c=0
    for v in range(n):
        if mask>>v&1 and not seen>>v&1:
            c+=1; front=1<<v; seen|=front
            while front:
                x=front&-front; front^=x; k=x.bit_length()-1
                new=adj[k]&mask&~seen; seen|=new; front|=new
    return c

def f8(G):
    n=len(G); adj=[0]*n
    for u,v in G.edges(): adj[u]|=1<<v; adj[v]|=1<<u
    return max((s.bit_count()+8*comps(n,s,adj) for s in range(1<<n)),default=0)

def exps(d, x):
    if d==0:
        if x==0: yield ()
    else:
        for k in range(x+1):
            for e in exps(d-1,x-k): yield (k,)+e

def local_cases():
    residual=Counter(); counts=Counter()
    for d in range(7):
        E=list(it.combinations(range(d),2))
        baseline=Fraction(9,2)*(d+1)-d*(d+1)//2
        for q in range(max(0,min(len(E),int(baseline-9)))+1):
            for X in it.combinations(E,q):
                miss=[sum(i in e for e in X) for i in range(d)]
                for x in range(max(0,int(baseline-9)-q)+1):
                    if baseline-q-x<=9: continue
                    for e in exps(d,x):
                        b=sum(m+z>0 for m,z in zip(miss,e))
                        if d+9-b>=baseline-q-x:
                            counts['core']+=1; continue
                        if any(baseline+q+(Fraction(9,2)-d)*k+k*(k-1)//2<=18
                               for i,j in X for k in [miss[i]+miss[j]+e[i]+e[j]]):
                            counts['pair']+=1;continue
                        counts['special']+=1
                        ds=tuple(sorted(miss))
                        if d==3 and q==2 and x==0 and ds==(1,1,2):
                            residual['cubic']+=1
                        elif d==4 and q==2 and x<=1 and ds==(0,1,1,2) and all(z==0 for m,z in zip(miss,e) if m):
                            residual['two-edge path']+=1
                        elif d==4 and q==3 and x==0 and ds in [(1,1,1,3),(1,1,2,2)]:
                            residual['quartic '+str(ds)]+=1
                        else:
                            raise AssertionError((d,q,x,X,e,miss))
    print('local exceptional patterns:',dict(counts),dict(residual))

def main():
    import networkx as nx
    local_cases(); N=0; best=None; bestgraph=None
    for G in nx.graph_atlas_g():
        n=len(G)
        if not n:continue
        f=f8(G); m=G.number_of_edges(); assert 2*(f+m)>=9*n,(G.edges(),f,m,n)
        val=Fraction(f+m,n)
        if best is None or val<best: best=val;bestgraph=G
        N+=1
    assert best==Fraction(9,2)
    print('PASS atlas graphs',N,'minimum',best,'attained on',list(bestgraph.edges()))
    for n in range(7,101):
        q=n//3; assert n+6*q>=Fraction(5,2)*n
    print('PASS squared-cycle support inequality n=7..100 (analytic proof covers all n)')
if __name__=='__main__':main()

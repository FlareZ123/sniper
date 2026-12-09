from itertools import combinations
from fractions import Fraction
import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location("existence",Path(__file__).with_name("check-intermediate-existence-agent39.py"))
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
balls=m.balls

def count(G,d,p):
    n=len(G); B=balls(G,d); P=balls(G,p); full=(1<<n)-1
    ans=0
    for mask in range(1<<n):
        U=0;ok=True;M=mask
        while M:
            bit=M&-M;M^=bit;v=bit.bit_length()-1
            if M&P[v]:ok=False;break
            U|=B[v]
        if ok and U==full:ans+=1
    return ans

def count_forced(G,d,p,F):
    n=len(G);B=balls(G,d);P=balls(G,p);S=sum(1<<v for v in F);U=0;A=(1<<n)-1
    for v in F:
        assert (S&P[v]).bit_count()==1
        U|=B[v]; A&=~P[v]
    total=0;M=A
    while True:
        W=M;Q=U;ok=True
        while W:
            bit=W&-W;W^=bit;v=bit.bit_length()-1
            if W&P[v]:ok=False;break
            Q|=B[v]
        if ok and Q==(1<<n)-1:total+=1
        if not M:break
        M=(M-1)&A
    return total

def edge(G,u,v):G[u].add(v);G[v].add(u)
def vertex(G):G.append(set());return len(G)-1
def path(G,u,n,end=None):
    seq=[u]
    for i in range(n):
        v=end if i==n-1 and end is not None else vertex(G)
        edge(G,u,v);u=v;seq.append(u)
    return seq

def construct(n,E,p):
    a=p//2;G=[set() for _ in range(n)];T=set()
    for u,v in E:T.add(path(G,u,2*a,v)[a])
    N=len(G);F=[]
    for u in range(N):
        if u not in T:F.append(path(G,u,p)[-1])
        else:
            seq=path(G,u,p)
            for k in range(1,p):F.append(path(G,seq[k],max(k,p-k)+1)[-1])
    return G,F

def matchings(E):
    ans=0
    for s in range(1<<len(E)):
        L=[v for i,e in enumerate(E) if s>>i&1 for v in e]
        ans+=len(L)==len(set(L))
    return ans

def clones(G,F,k):
    H=[s.copy() for s in G]
    for f in F:
        assert len(H[f])==1
        u=next(iter(H[f]))
        for _ in range(k-1):edge(H,u,vertex(H))
    return H

def vc_graph(n,E,s,k):
    G=[set() for _ in range(n)]
    for u in range(n):
        for _ in range(s):edge(G,u,vertex(G))
    for u,v in E:
        for _ in range(k):
            w=vertex(G);edge(G,u,w);edge(G,v,w)
    return G

def run():
    graphs=[(2,[(0,1)]),(3,[(0,1),(1,2)]),(3,[(0,1),(1,2),(0,2)]),(4,[(0,1),(1,2),(2,3),(3,0)]),(4,[(0,1),(0,2),(0,3)])]
    forced=0;vc=0;lift=0;inter=0
    for n,E in graphs:
        for p in range(2,13):
            G,F=construct(n,E,p)
            assert count_forced(G,p,p,F)==matchings(E),(n,E,p)
            forced+=1
        for s in (1,2):
            for k in (1,2):
                G=vc_graph(n,E,s,k)
                pred=sum((2**s)**mask.bit_count()*(2**k)**sum(bool(mask&(1<<u|1<<v)) for u,v in E) for mask in range(1<<n))
                assert count(G,1,0)==pred
                vc+=1
    for n,E in graphs[:2]:
        H=[set() for _ in range(n)]
        for u,v in E:edge(H,u,v)
        G=[s.copy() for s in H];F=[path(G,u,1)[-1] for u in range(n)]
        for d in (2,3):
            for p in (0,1,2):
                vals=[];xs=[]
                for k in range(1,n+2):
                    vals.append(count(clones(G,F,k),d,p));xs.append(k if p>=2 else 2**k-1)
                z=Fraction(0)
                for i,y in enumerate(vals):
                    w=Fraction(y)
                    for j,x in enumerate(xs):
                        if i!=j:w*=Fraction(-x,xs[i]-x)
                    z+=w
                assert z==count(H,d-1,p)
                lift+=1
    G=[set() for _ in range(3)];edge(G,0,1);edge(G,1,2);F=[0,2]
    for p in (0,1,2):
        for k in range(1,5):
            x=k if p>=2 else 2**k-1
            pred=0;B=balls(G,2);P=balls(G,p)
            for S in range(1<<len(G)):
                Q=0;good=True
                for v in range(len(G)):
                    if S>>v&1:
                        if (S&P[v]).bit_count()!=1:good=False;break
                        Q|=B[v]
                if good and Q==(1<<len(G))-1:pred+=x**sum(bool(S>>f&1) for f in F)
            assert count(clones(G,F,k),2,p)==pred
            inter+=1
    print('forced matching checks',forced,'vertex cover sums',vc,'radius lift interpolation',lift,'clone identity',inter)
if __name__=='__main__':run()

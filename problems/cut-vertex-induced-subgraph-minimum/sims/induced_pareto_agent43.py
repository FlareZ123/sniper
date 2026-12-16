"""Exact diagnostics for induced weighted Pareto normalization.
Only NetworkX connected vertex sets are counted; no non-induced recurrence.
"""
from fractions import Fraction
from itertools import combinations
from collections import defaultdict
from random import Random
import networkx as nx

def T(s): return s*(s+1)//2
def A(a): return 1+T(a)
def D(a): return T(a)-(a==2)
def f(s): return 1+(s+1)**2//4
def L(h,a): return T(h)+(h+1)*T(a)-(a==2),h+T(a)
def cutoff(r):return 3*r+22*A(r)

def endpoints(k,r):
    for a in range(1,r):
        b=r-a
        yield T(k)+k*(T(a)+T(b))+T(a)*T(b)+D(a)+D(b), A(a)*(k+T(b)),('S',a,b)
    if k==1:
        yield 1+2*T(r),A(r),('cycle',r);return
    for a in range(1,r+1):
        b=r+1-a;c=k-1
        V=1+f(a-1) if a<=2 else A(a)
        yield T(c-2)+(c-1)*(A(a)+A(b))+A(a)*A(b)+D(a)+D(b),V+f(a-1)*(k-2+T(b)),('N',a,b)

def induced_counts(G):
    # Enumerate vertex subsets by direct bitset flood fill.
    vs=list(G);n=len(vs);ix={v:i for i,v in enumerate(vs)}
    adj=[sum(1<<ix[w] for w in G[v]) for v in vs]
    F=0;R=[0]*n;C=[[0]*n for _ in vs]
    for s in range(1,1<<n):
        seen=s&-s;todo=seen
        while todo:
            bit=todo&-todo;todo^=bit;new=adj[bit.bit_length()-1]&s&~seen;seen|=new;todo|=new
        if seen!=s:continue
        F+=1;todo=s
        while todo:
            bit=todo&-todo;todo^=bit;i=bit.bit_length()-1;R[i]+=1
            rest=todo
            while rest:
                bit2=rest&-rest;rest^=bit2;j=bit2.bit_length()-1;C[i][j]+=1;C[j][i]+=1
    return F,dict(zip(vs,R)),{(x,y):C[i][j] if i!=j else R[i] for i,x in enumerate(vs) for j,y in enumerate(vs)}

def pair_check(G,F,R,C):
    n=len(G);cuts=set(nx.articulation_points(G));nchecks=0;norm=0;equal=0
    for x in G:
        h=1+len(cuts-{x});a=n-h;U=R[x]
        Fs,Us=L(h,a)
        assert U>=Us
        for v in G:
            if v==x:
                c0=A(a);dC=C[x,v]-c0
                assert dC>=h-1
            elif v not in cuts:
                c0=f(a-1);dC=C[x,v]-c0
                assert dC>=0
            else:
                c0=2*f(a-1);dC=C[x,v]-c0
                assert dC>=0,(list(G.edges()),x,v,h,a,C[x,v],c0)
            compressed=all(G.degree(w)!=2 for w in cuts-{x,v})
            if not compressed:continue
            if v!=x and v not in cuts:assert h<=3+2*dC,(G.edges(),x,v,h,dC)
            if v!=x and v in cuts:assert h<=4+2*dC,(G.edges(),x,v,h,dC)
            nchecks+=1
            if dC==0:equal+=1
            M=22*A(a+1)+1
            if v==x or v in cuts:
                Rs=h*A(a);Cs=A(a)
                candidates=[(Fs,Us,Rs,Cs)]
                if h>=2:
                    Fn,Un=L(h-1,a+1);Rn=A(a+1)+(h-2)*f(a) if a>=2 else 1+f(a)+(h-2)*f(a)
                    candidates.append((Fn,Un,Rn,f(a)))
            else:
                Rn=(1+f(a-1) if a<=2 else A(a))+(h-1)*f(a-1)
                candidates=[(Fs,Us,Rn,f(a-1))]
            for lam in (Fraction(0),Fraction(1,7),Fraction(1),Fraction(3,2),Fraction(2),Fraction(a),Fraction(a+1)):
                old=F+M*U+lam*(R[v]+M*C[x,v]);new=min(F0+M*U0+lam*(R0+M*C0) for F0,U0,R0,C0 in candidates)
                assert old>=new,(list(G.edges()),x,v,h,a,lam,M,old,new)
                norm+=1
    return nchecks,norm,equal

def atlas():
    total=defaultdict(set);graphs=roots=pairs=norm=equal=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        F,R,C=induced_counts(G);cuts=set(nx.articulation_points(G));graphs+=1
        for v,Rv in R.items():
            k=1+len(cuts-{v});r=len(G)-k;total[k,r].add((F,Rv));roots+=1
        p,z,e=pair_check(G,F,R,C);pairs+=p;norm+=z;equal+=e
    # The full set of rational intersections, including all endpoint formula
    # candidates, is enough to compare the lower envelopes exactly.
    bad=[];tests=0
    for (k,r),pts in total.items():
        ep={(F,R) for F,R,_ in endpoints(k,r)}
        allpts=pts|ep;lam={Fraction(0),Fraction(r+1)}
        for (F,R),(G,S) in combinations(allpts,2):
            if R!=S:
                q=Fraction(G-F,R-S)
                if 0<=q<=r+1:lam.add(q)
        for l in lam:
            z=min(F+l*R for F,R in pts);e=min(F+l*R for F,R in ep)
            if z!=e:bad.append((k,r,l,z,e))
            tests+=1
    return graphs,roots,pairs,norm,equal,tests,bad

def random_blocks(n=500):
    rng=Random(43122026);p=z=e=0
    for _ in range(n):
        G=nx.Graph();G.add_node(0)
        while len(G)<rng.randrange(3,12):
            x=rng.choice(list(G));s=rng.randrange(1,min(5,13-len(G)))
            B=[x]+list(range(len(G),len(G)+s));nx.add_path(G,B)
            if s>=2:
                G.add_edge(B[0],B[-1])
                for i,j in combinations(B,2):
                    if rng.random()<0.1:G.add_edge(i,j)
        F,R,C=induced_counts(G);pp,zz,ee=pair_check(G,F,R,C);p+=pp;z+=zz;e+=ee
    return p,z,e

def compressed_candidates(k,r):
    # The skeleton enumeration is independent of induced/edge-subgraph counts.
    from noninduced_pareto_exact_agent43 import skeletons
    for G,X in skeletons(k,r):
        edges=tuple(sorted(tuple(sorted(e)) for e in G.edges()))
        if X==0:
            F,R,_=induced_counts(G);yield F,R[0],('skeleton',len(G),edges,None,0)
        else:
            for i,j in list(nx.bridges(G)):
                G.remove_edge(i,j);P=set(nx.node_connected_component(G,0));x,y=(i,j) if i in P else (j,i)
                Q=set(G)-P;FP,RP,CP=induced_counts(G.subgraph(P));FQ,RQ,_=induced_counts(G.subgraph(Q));G.add_edge(i,j)
                U,V,C=RP[x],RQ[y],CP[x,0]
                F=FP+FQ+T(X)+X*(U+V)+U*V;R=RP[0]+C*(X+V)
                yield F,R,('skeleton',len(G),edges,(x,y),X)

def solve(k,r,lam,force=False):
    if k<1 or r<1 or lam<0:raise ValueError('k,r positive and lambda nonnegative required')
    it=compressed_candidates(k,r) if force or (1<k<cutoff(r)) else endpoints(k,r)
    best=None;out=[]
    for F,R,t in it:
        z=F+lam*R
        if best is None or z<best:best=z;out=[]
        if z==best:out.append((F,R,t))
    return best,out

if __name__=='__main__':
    import sys
    if len(sys.argv)>1:
        import argparse
        ap=argparse.ArgumentParser();ap.add_argument('k',type=int);ap.add_argument('r',type=int);ap.add_argument('lambda_',type=Fraction);ap.add_argument('--force-compressed',action='store_true');args=ap.parse_args()
        best,out=solve(args.k,args.r,args.lambda_,args.force_compressed);print('minimum',best,'winning candidates',len(out));print(*out[:20],sep='\n');sys.exit(0)
    print('atlas',atlas(),flush=True)
    print('random',random_blocks(),flush=True)
    for a in range(1,501):
        assert 2*f(a-1)<=A(a)
        for b in range(1,501):
            assert f(a)*f(b)>f(a+b)
            if a>=2:assert A(a)*f(b)>A(a+b)
    print('250000 pair-product checks PASS',flush=True)
    r=12;k=cutoff(r);lam=1
    print('example',r,k,sorted((F+lam*R,F,R,t) for F,R,t in endpoints(k,r))[:5],flush=True)

"""Exact odd-characteristic conservation diagnostics (p not 2 or 3)."""
from itertools import product, permutations, combinations
from math import comb
import numpy as np
from importlib.machinery import SourceFileLoader
from pathlib import Path
_mod2=SourceFileLoader('nearhalf_mod2',str(Path(__file__).with_name('nearhalf-mod2-agent37.py'))).load_module()
local,mate,compatible=_mod2.local,_mod2.mate,_mod2.compatible


def matrix(h,p):
    # W_A basis w_r(r)=2, w_r(-r)=-1. L_{ij}=<w_i,b_j>/6.
    L=np.eye(h,dtype=np.int64)*pow(3,-1,p)
    for i in range(h-1): L[i,i+1]=2*pow(3,-1,p)%p
    F=(L@L.T)%p
    # Section S: E u = L * (u_{r-1}-u_r)/3, with u_0=0.
    S=np.zeros((h+1,h),dtype=np.int64)
    for j in range(h):
        d=np.zeros(h,dtype=np.int64)
        for i in range(h-1,-1,-1):
            d[i]=(9*(i==j)-(2*d[i+1] if i<h-1 else 0))%p
        for i in range(h): S[i+1,j]=(S[i,j]-d[i])%p
    W=np.zeros((2*h+1,h),dtype=np.int64)
    for r in range(1,h+1):W[h+r,r-1]=2;W[h-r,r-1]=-1%p
    U=S[np.abs(np.arange(-h,h+1))]
    Z=(W@U.T-U@W.T)%p
    return F,W,U,Z


def check_triangle(h,p):
    F,W,U,Z=matrix(h,p)
    Q=local(h);n=0;bad=0
    for rr in product(Q,repeat=2):
        x,y=np.array(rr)+h
        a=sum(Z[x[j],y[j]] for j in range(3))%p
        m=np.array([[mate(h,int(v-h))+h for v in x],[mate(h,int(v-h))+h for v in y]])
        b=sum(Z[m[0,j],m[1,j]] for j in range(3))%p
        bad+=bool(a or b)
    for rr in product(Q,repeat=3):
        for t in (rr,tuple(tuple(mate(h,v) for v in row) for row in rr)):
            vals=[Z[x+h,y+h]+Z[y+h,z+h]+Z[z+h,x+h] for x,y,z in zip(*t)]
            assert sum(vals)%p==0,(h,p,rr,vals)
        n+=1
    assert bad>0,(h,p,'not a new law')
    return n,bad


def pair_cliques(h):
    import networkx as nx
    R=list(product(range(h+1),repeat=3))+sorted({r for p in range(h+1) for s in range(1,h+1) for r in permutations((p,-s,-s))})
    def comp(a,b):
        if not compatible(h,a,b):return False
        if min(a)>=0 or min(b)>=0:return True
        return max(a)+min(a) in (0,-1) or next(i for i,v in enumerate(a) if v>=0)==next(i for i,v in enumerate(b) if v>=0)
    H=nx.Graph();H.add_nodes_from(R);H.add_edges_from((a,b) for a,b in combinations(R,2) if comp(a,b))
    return list(nx.find_cliques(H))


def triangle_exclusions(h,p):
    F,W,U,Z=matrix(h,p);C=pair_cliques(h)
    tested=set();bad=[]
    for cc in C:
        for rr in combinations(sorted(cc),3):
            if rr in tested:continue
            tested.add(rr)
            if sum(Z[x+h,y+h]+Z[y+h,z+h]+Z[z+h,x+h] for x,y,z in zip(*rr))%p:bad.append(rr)
    return len(tested),bad


def direct_rank(h,k,p,extra=False):
    b=2*h+1;D=b**k;Q=local(h);basis={}
    powb=[b**i for i in range(k)]
    def idx(x):return sum((a+h)*v for a,v in zip(x,powb))
    def insert(row):
        d={}
        for v in row:d[v]=(d.get(v,0)+1)%p
        d={v:a for v,a in d.items() if a}
        while d:
            i=max(d);c=d[i]
            if i not in basis:
                c=pow(c,-1,p);basis[i]={j:(a*c)%p for j,a in d.items()};return
            for j,a in basis[i].items():
                v=(d.get(j,0)-c*a)%p
                if v:d[j]=v
                elif j in d:del d[j]
    for rr in product(Q,repeat=k):
        ps=list(zip(*rr));insert([idx(x) for x in ps]);insert([idx(tuple(mate(h,v) for v in x)) for x in ps])
    return D-len(basis)


if __name__=='__main__':
    total=0
    for h,p in [(2,7),(3,5),(4,13),(6,19),(8,5),(10,31)]:
        n,bad=check_triangle(h,p);total+=n
        ntr,ex=triangle_exclusions(h,p)
        print('exceptional',h,p,'local triples',n,'Z invalid pairs',bad,'boundary triples',ntr,'new exclusions',len(ex),flush=True)
        for r in ex[:4]:print('NO',r,flush=True)
    print('total local triples',total,flush=True)
    for h,k,p in [(1,k,p) for k in (1,2,3,4) for p in (5,7)]+[(2,k,p) for k in (1,2,3,4) for p in (5,7,11)]+[(3,k,p) for k in (1,2,3) for p in (5,7)]+[(4,k,p) for k in (1,2,3) for p in (5,13)]+[(5,k,7) for k in (1,2,3)]:
        d=direct_rank(h,k,p);assert d==h*comb(k,2),(h,k,p,d)
        print('rank',h,k,p,d,flush=True)

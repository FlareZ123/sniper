"""All degree-seven templates of order <=8, arbitrary stub count.
Python 3 + NetworkX. All numerical comparisons are exact rational."""
import networkx as nx
from fractions import Fraction as F
from collections import Counter,defaultdict
from itertools import combinations
from math import isqrt
rho=F(13127871,95851112); lam=F(13806045,95851112); cap=F(317829,333976)

def rhs(q,k): return min(rho*q+lam*(k-2),cap+F(q+k-9,8))

def invert(M):
    n=len(M); a=[list(map(F,row))+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        p=next(j for j in range(i,n) if a[j][i]); a[i],a[p]=a[p],a[i]
        c=a[i][i]; a[i]=[x/c for x in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                c=a[j][i]; a[j]=[x-c*y for x,y in zip(a[j],a[i])]
    return [row[n:] for row in a]

def lev(g):
    n=len(g); L=[[g.degree(i) if i==j else -int(g.has_edge(i,j)) for j in range(1,n)] for i in range(1,n)]
    A=[[F(0)]*n]+[[F(0)]+r for r in invert(L)]
    return {(i,j):A[i][i]+A[j][j]-2*A[i][j] for i,j in g.edges()}

def fill(caps):
    rem=F(1);out=[]
    for c in caps:
        x=min(c,rem);out.append(x);rem-=x
    assert rem==0
    return out

def estimate(g):
    w=lev(g);caps=[]
    for v in g:
        wv=sorted([w.get((v,u),w.get((u,v))) for u in g[v]],reverse=True)
        p=fill([x/(x+F(5,7)*(1-x)) for x in wv])
        pp=fill([x/(x+F(6,7)*(1-x)) for x in wv])
        caps.append(sum(x*y for x,y in zip(p,pp)))
    return 1+sum(caps)-min(caps)

def reference(g,ds):
    n=len(g); a=[F(1,d) for d in ds];Z=[[F(0)]*5 for _ in g]
    for t in g:
        vs=[v for v in g if v!=t];mp={v:i for i,v in enumerate(vs)}
        vals=[];energies=[]
        for plus in (False,True):
            L=[[F(0)]*(n-1) for _ in vs];cs={}
            for u,v in g.edges:
                c=1/(1-a[u]-a[v]+(a[t] if plus and t in (u,v) else 0))
                if t not in (u,v):
                    L[mp[u]][mp[v]]-=c;L[mp[v]][mp[u]]-=c
                if u!=t:L[mp[u]][mp[u]]+=c
                if v!=t:L[mp[v]][mp[v]]+=c
                if t in (u,v):cs[v if u==t else u]=c
            inv=invert(L)
            vals.append({u:[c*x for x in inv[mp[u]]] for u,c in cs.items()})
            energies.append([inv[i][i] for i in range(len(vs))])
        for i,v in enumerate(vs):
            p=[vals[0][u][i] for u in g[t]]; pp=[vals[1][u][i] for u in g[t]]
            Z[v][0]+=sum(x*y for x,y in zip(p,pp))
            Z[v][1]+=sum(x*x for x in p)-F(1,len(p))
            Z[v][2]+=sum(x*x for x in pp)-F(1,len(p))
            Z[v][3]+=energies[0][i]/F(5,7)
            Z[v][4]+=energies[1][i]/F(6,7)
    return Z

def sqrtup(x,D=10**9):
    assert x>=0
    y=isqrt((x.numerator*D*D)//x.denominator)
    return F(y+int(F(y*y,D*D)<x),D)

def perturb_bound(Z,ds,t):
    q=len(ds);eps=F(2*t,5*(14+t));H=eps*eps/4
    Amin=max(F(q*q,sum(ds)+t),sum(F(1,d) for d in ds)-F(t,49))
    return 1-Amin+max(j+sqrtup(vp*H*e)+sqrtup(v*H*ep)+sqrtup(H*H*e*ep) for j,v,vp,e,ep in Z)

def gen8():
    buckets=defaultdict(list)
    for g in nx.graph_atlas_g():
        if len(g)!=7:continue
        for p in range(min(dict(g.degree()).values())+2):
            for S in combinations(range(7),p):
                if any(g.degree(v)<p-(v in S) for v in g):continue
                h=g.copy();h.add_node(7);h.add_edges_from((7,u) for u in S)
                H=nx.complement(h);k0=56-2*H.number_of_edges();k=max(1,k0)
                if 8-F(64,2*H.number_of_edges()+k)<rhs(8,k):continue
                if not nx.is_connected(H) or list(nx.bridges(H)):continue
                key=nx.weisfeiler_lehman_graph_hash(h)
                if any(nx.is_isomorphic(h,g0) for g0 in buckets[key]):continue
                buckets[key].append(h)
                yield H

def check(g,counts):
    q=len(g);k0=7*q-2*g.number_of_edges();u=estimate(g);Z=None
    counts[q,'topologies']+=1
    for t in range(max(0,1-k0),100):
        k=k0+t;bound=rhs(q,k)
        if u-F(q*q,7*q+t)<bound:
            counts[q,'tail']+=1;return
        if Z is None:
            Z=reference(g,[7]*q);counts[q,'residual_topologies']+=1
        counts[q,'finite_pairs']+=1
        val=perturb_bound(Z,[7]*q,t)
        if val>=bound:
            assert q==8 and k0==0 and t==1 and nx.is_isomorphic(g,nx.complete_graph(8)),(q,k,t,val,bound)
            ds=[8]+[7]*7;Zcap=reference(nx.complete_graph(8),ds)
            exact=1-sum(F(1,d) for d in ds)+Zcap[0][0]
            assert exact==cap==bound
            counts[q,'equality_cap']+=1
    raise AssertionError('tail cutoff not found')

def main():
    counts=Counter()
    for g in nx.graph_atlas_g():
        if 3<=len(g)<=7 and nx.is_connected(g) and not list(nx.bridges(g)):check(g,counts)
    for g in gen8():check(g,counts)
    for q in range(3,9):print(q,{k[1]:v for k,v in counts.items() if k[0]==q})
    assert sum(counts[q,'topologies'] for q in range(3,8))==577
    assert counts[8,'equality_cap']==1
    print('PASS: all topology classes, all unbounded stub profiles')

if __name__=='__main__':main()

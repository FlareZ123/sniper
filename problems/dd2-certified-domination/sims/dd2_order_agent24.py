#!/usr/bin/env python3
"""Independent linear-time tree DPs and exhaustive exact-order frontier tests."""
import argparse
import networkx as nx
INF=10**8

def dd2_possible(adj):
    n=len(adj)
    if n<3: return False
    leaves=[len(a)==1 for a in adj]
    cnt=[sum(leaves[u] for u in a) for a in adj]
    return all(cnt[v]!=1 or any(not leaves[u] and cnt[u]==0 for u in a) for v,a in enumerate(adj))

def paired_min(adj):
    n=len(adj); par=[-2]*n; par[0]=-1; order=[0]; ch=[[] for _ in adj]
    for v in order:
        for u in adj[v]:
            if u!=par[v]:
                assert par[u]==-2
                par[u]=v; order.append(u); ch[v].append(u)
    assert len(order)==n
    out=[]
    for certified in (False,True):
        # dp[v] = (cost parent0/self0, parent0/self1,
        #          cost parent1/self0, parent1/self1)
        dp=[None]*n
        for v in reversed(order):
            none=0; some=INF
            z0=0; z1=z2=INF
            for u in ch[v]:
                a,b,c,d=dp[u]
                none,some=none+a,min(some+min(a,b),none+b)
                z0,z1,z2=z0+d,min(z1+d,z0+c),min(z2+min(c,d),z1+c)
            if certified:  # with an unselected parent, >=1 outside child needed
                sel0=1+min(z1,z2); sel1=1+min(z0,z2)
            else:
                sel0=sel1=1+min(z0,z1,z2)
            dp[v]=(some,sel0,min(none,some),sel1)
        out.append(min(dp[0][0],dp[0][3])) # absent parent: unselected requires selected child, selected outside=children
    return tuple(out)

def good_possible(adj):
    """Finite labels for stars and subdivided single/double stars.
    Labels 0=center,1=star leaf,2=core,3=old leaf,4=core-leaf subdiv,5=core-core subdiv.
    Parent edge absent uses index 6; counts of each neighbor type cap at 3.
    """
    nb=((1,),(0,),(4,5),(4,),(2,3),(2,))
    def valid(label,k):
        a,b=k
        if label==0: return a>=2
        if label in (1,3): return a==1
        if label==2: return (a>=2 and b==0) or (a>=1 and b==1)
        if label==4: return a==b==1
        return a==2
    n=len(adj); par=[-2]*n; par[0]=-1; order=[0]; ch=[[] for _ in adj]
    for v in order:
        for u in adj[v]:
            if u!=par[v]:
                assert par[u]==-2; par[u]=v; order.append(u); ch[v].append(u)
    assert len(order)==n
    tab=[None]*n
    for v in reversed(order):
        q=[[False]*7 for _ in range(6)]
        for lab in range(6):
            counts={(0,0)}
            for u in ch[v]:
                options=[]
                if any(row[6] for row in tab[u]): options.append((0,0))
                for i,k in enumerate(nb[lab]):
                    if tab[u][k][lab]: options.append((1,0) if i==0 else (0,1))
                counts={(min(3,a+x),min(3,b+y)) for a,b in counts for x,y in options}
                if not counts: break
            q[lab][6]=any(valid(lab,k) for k in counts)
            for i,k in enumerate(nb[lab]):
                q[lab][k]=any(valid(lab,(min(3,a+(i==0)),min(3,b+(i==1)))) for a,b in counts)
        tab[v]=q
    return any(row[6] for row in tab[0])

def fan(d,extra=0,good=False,g_extra=0):
    g=nx.Graph(); hub=0
    for i in range(d+g_extra):
        g.add_edges_from([(hub,('s',i)),(('s',i),('l',i))])
    for j in range(d+1):
        g.add_edges_from([(hub,('a',j)),(('a',j),('b',j)),(('b',j),('c',j)),(('c',j),('l2',j))])
    if good:
        for j in range(d): g.add_edge(('c',j),('strong',j))
    for k in range(extra): g.add_edge(('c',0),('extra',k))
    return nx.convert_node_labels_to_integers(g)

def adjacency(t):
    return [list(t[v]) for v in range(len(t))]

def main(lo,hi,good):
    for d in range(1,151):
        for extra in range(6):
            f=fan(d,extra); a=adjacency(f)
            assert len(f)==6*d+5+extra and dd2_possible(a)
            assert paired_min(a)==(2*d+2,3*d+2)
    print('900 extremal and padded family tests PASS',flush=True)
    for d in range(1,21):
        for extra in range(4):
            for g_extra in (0,1,7):
                for mode in (False,True):
                    f=fan(d,extra,mode,g_extra); a=adjacency(f); g=2*d+2+g_extra
                    assert paired_min(a)==(g,g+d)
                    assert len(f)==2*g+(3 if mode else 2)*d+1+extra
                    if mode: assert good_possible(a)
    print('480 arbitrary feasible-triple family tests PASS',flush=True)
    from dd2_gap_agent24 import optimum, decompositions
    total=0
    for n in range(lo,hi+1):
        cnt=valid=eq=geq=ngood=0; mx=gmx=0
        for t in nx.nonisomorphic_trees(n):
            cnt+=1; a=adjacency(t); dd2=dd2_possible(a)
            if n<=10:
                assert dd2==(optimum(t,'dd2')<10**12)
                assert paired_min(a)==tuple(optimum(t,k) for k in ('ordinary','certified'))
            if n<=9:
                assert good_possible(a)==any(decompositions(t)),(n,t.edges())
            if not dd2: continue
            valid+=1; g,c=paired_min(a); d=c-g
            assert d<=max(0,(g-2)//2)
            assert d<=max(0,(n-5)//6),(n,g,c,t.edges())
            assert n>=2*c+1
            if good and d>0 and good_possible(a):
                ngood+=1; gmx=max(gmx,d)
                assert n>=2*g+3*d+1 and n>=7*d+5
                if n==7*d+5:
                    assert nx.is_isomorphic(t,fan(d,good=True)); geq+=1
            if d>0 and n==6*d+5:
                assert nx.is_isomorphic(t,fan(d)); eq+=1
            mx=max(mx,d)
        assert mx==max(0,(n-5)//6)
        if n>=11 and (n-5)%6==0: assert eq==1
        if good:
            assert gmx==max(0,(n-5)//7)
            if n>=12 and (n-5)%7==0: assert geq==1
        print(n,cnt,valid,mx,eq,'good:',ngood,gmx,geq,flush=True); total+=cnt
    print('PASS',total,'trees',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--lo',type=int,default=3); p.add_argument('--hi',type=int,default=17); p.add_argument('--good',action='store_true'); a=p.parse_args();main(a.lo,a.hi,a.good)

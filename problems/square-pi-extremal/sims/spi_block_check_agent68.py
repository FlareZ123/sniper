import networkx as nx
from collections import Counter
from spi_review_agent68 import distances, deficit, spi

def test():
    cnt=Counter();tight=[]
    for H in nx.graph_atlas_g():
        t=len(H)
        if t<3 or not nx.is_biconnected(H):continue
        es=list(H.edges());r=len(es)-t+1;g,d=distances(t,es)
        k2=(t==r+3 and sorted(map(len,g))==[2]*(r+1)+[r+1]*2 and nx.is_bipartite(H))
        cyc=all(len(s)==2 for s in g)
        marked=0
        for u,v in es:
            x=sum(d[u][i]<d[v][i] for i in range(t));y=sum(d[u][i]>d[v][i] for i in range(t));z=t-x-y
            if (z==0 and min(x,y)==2) or (z==1 and min(x,y)==1):marked+=1
            else:
                assert ((t-1)**2+1-x*x-y*y)-(2*t-6)>=2*(t-5)
        if not (k2 or cyc):assert marked<=2*r,(t,es,r,marked)
        f=8*r*t-4*r*(r+5)
        D=len(es)*((t-1)**2+1)-spi(t,es)
        assert D>=f,(t,r,D,f,es)
        assert (D==f)==k2,(t,r,D,f,es)
        for rho in range(t):
            A,B,C=deficit(t,es,rho)
            assert B-8*r>=-6*A
            assert A*t*t+B*t+C==D
            cnt['root']+=1
        cnt['blocks']+=1
    print(dict(cnt))
if __name__=='__main__':test()

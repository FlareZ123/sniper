"""Exact finite checks of the A87 crossing-edge resistance envelopes."""
from fractions import Fraction as F
import random
from audit_two_port_transport_agent43 import inverse, grounded_laplacian, lap_inv, connected
from cap21_profiles109 import Complement

def hh_graph(degrees,rng):
    n=len(degrees);rem=list(degrees);edges=[]
    while True:
        live=[i for i,x in enumerate(rem) if x>0]
        if not live:return edges
        v=max(live,key=lambda i:(rem[i],rng.random()));q=rem[v];rem[v]=0
        choices=sorted((i for i in range(n) if i!=v and rem[i]>0),
                       key=lambda i:(-rem[i],rng.random()))
        if q>len(choices):return None
        for u in choices[:q]:
            rem[u]-=1
            if rem[u]<0:return None
            edges.append(tuple(sorted((u,v))))

def bipartite(dl,dr,rng):
    if sum(dl)!=sum(dr):return None
    if not all(sum(sorted(dl,reverse=True)[:k])<=sum(min(k,x) for x in dr)
               for k in range(1,len(dl)+1)):return None
    rem=list(dr);out=[]
    for u in sorted(range(len(dl)),key=lambda i:(-dl[i],rng.random())):
        choices=sorted(range(len(dr)),key=lambda j:(-rem[j],rng.random()))
        if dl[u]>sum(x>0 for x in rem):return None
        for j in [j for j in choices if rem[j]>0][:dl[u]]:
            rem[j]-=1;out.append((u,j))
    return out if not any(rem) else None

def composition(total,n,rng):
    a=[0]*n
    for _ in range(total):a[rng.randrange(n)]+=1
    return a

def trial(rng,K,k):
    ma,mb=9,11;b0=rng.randrange(min(k-1,K)+1);t=k-b0
    ba=composition(K-b0,ma,rng);bb=composition(K,mb,rng)
    flags=[0]*ma
    for i in rng.sample(range(ma),t):flags[i]=1
    da=[8-ba[i]-flags[i] for i in range(ma)];db=[8-x for x in bb]
    if min(da+db)<0:return None
    ea=hh_graph(da,rng);eb=hh_graph(db,rng)
    if ea is None or eb is None or not connected(ma,ea) or not connected(mb,eb):return None
    cross=bipartite([b0]+ba,bb,rng)
    if cross is None:return None
    A=ea+[(i,ma) for i,f in enumerate(flags) if f]
    Bglobal=[(ma+1+u,ma+1+v) for u,v in eb]
    X=[(ma if u==ma else u,ma+1+v) for u,v in cross]
    edges=A+B+X;n=ma+1+mb;root=ma
    if not connected(n,edges):return None
    deg=[0]*n
    for u,v in edges:deg[u]+=1;deg[v]+=1
    if deg[root]!=k or any(deg[i]!=8 for i in range(n) if i!=root):return None
    L,vs,ix=grounded_laplacian(n,edges,root);G0=inverse(L)
    G=[[F(0)]*n for _ in range(n)]
    for u in vs:
        for v in vs:G[u][v]=G0[ix[u]][ix[v]]
    GA=lap_inv(ma+1,A,root);GB=lap_inv(mb,eb,0)
    # Independently validate the profile proof's Complement energy/edge upper bounds.
    HA=lap_inv(ma,ea,0);HB=lap_inv(mb,eb,0)
    CA=Complement(ma,tuple(ba[i]+flags[i] for i in range(ma)))
    CB=Complement(mb,tuple(2+x for x in bb))
    def exact_energy(G,x):
        return sum((x[i]*G[i][j]*x[j] for i in range(len(x)) for j in range(len(x))),F(0))
    for m,comp,Glocal in ((ma,CA,HA),(mb,CB,HB)):
        for _ in range(2):
            x=[F(rng.randrange(-2,3)) for _ in range(m-1)]
            x.append(-sum(x))
            if comp.energy(x)<exact_energy(Glocal,x):
                return ("COMPLEMENT_ENERGY",K,k,m,x,comp.energy(x),exact_energy(Glocal,x))
    # Check the exact rooted/unrooted vectors used by Shore.energies for every target.
    for v in range(ma+1):
        h0=F(v==root)-F(b0,K)
        x=[F(i==v)-F(ba[i],K)+h0*flags[i]/t for i in range(ma)]
        exact=h0*h0/t+exact_energy(HA,x)
        upper=h0*h0/t+CA.energy(x)
        if upper<exact:return ("SHORE_ENERGY_A",K,k,v,exact,upper)
    for v in range(mb):
        x=[F(i==v)-F(bb[i],K) for i in range(mb)]
        exact=exact_energy(HB,x);upper=CB.energy(x)
        if upper<exact:return ("SHORE_ENERGY_B",K,k,v,exact,upper)
    for u,v in ea:
        actual=HA[u][u]+HA[v][v]-2*HA[u][v]
        if CA.edge(u,v)<actual:return ("COMPLEMENT_EDGE_A",K,k,(u,v),actual,CA.edge(u,v))
    for u,v in eb:
        actual=HB[u][u]+HB[v][v]-2*HB[u][v]
        if CB.edge(u,v)<actual:return ("COMPLEMENT_EDGE_B",K,k,(u,v),actual,CB.edge(u,v))
    bA=ba+[b0]
    def local_energy(G,b,port):
        xi=[F(i==port)-F(x,K) for i,x in enumerate(b)]
        return sum((xi[i]*G[i][j]*xi[j] for i in range(len(b))
                    for j in range(len(b))),F(0))
    for u,v in X:
        bu=b0 if u==root else ba[u];du=k if u==root else 8
        bv=bb[v-(ma+1)]
        eloA=(1-F(bu,K))**2/(F(du)+bu-F(2*bu*bu,K))
        eloB=(1-F(bv,K))**2/(F(8)+bv-F(2*bv*bv,K))
        lower=F(1,K)+eloA+eloB
        actual=G[u][u]+G[v][v]-2*G[u][v]
        if actual<lower:return ("lower",K,k,(u,v),actual,lower)
        EA=local_energy(GA,bA,u);EB=local_energy(GB,bb,v-(ma+1))
        H=F(1,K-1)+F(K*K,(K-1)**2)*(EA+EB)
        upper=H/(1+H)
        if actual>upper:return ("upper",K,k,(u,v),actual,upper)
    # A134 exclusive-neighbor lower envelope for every internal ordinary edge.
    for u,v in ea:
        bu,bv=ba[u],ba[v];au,av=flags[u],flags[v]
        du,dv=8-bu-au,8-bv-av
        z=(abs(bu-bv)+abs(au-av)+abs(du-dv))//2
        lower=F(8+z,4*(9+z))
        actual=G[u][u]+G[v][v]-2*G[u][v]
        if actual<lower:return ("INTERNAL_A",K,k,(u,v),z,actual,lower)
    for u0,v0 in eb:
        u,v=ma+1+u0,ma+1+v0
        bu,bv=bb[u0],bb[v0];du,dv=8-bu,8-bv
        z=(abs(bu-bv)+abs(du-dv))//2
        lower=F(8+z,4*(9+z))
        actual=G[u][u]+G[v][v]-2*G[u][v]
        if actual<lower:return ("INTERNAL_B",K,k,(u,v),z,actual,lower)
    root_edges=[(u,v) for u,v in edges if u==root or v==root]
    root_res=[G[u][u]+G[v][v]-2*G[u][v] for u,v in root_edges]
    if any(x<F(k+6,8*k-1) for x in root_res):
        return ("ROOT_EDGE",K,k,root_res,F(k+6,8*k-1))
    if k==2 and len(root_res)==2 and root_res[0]!=root_res[1]:
        return ("ROOT_EQUALITY",root_res)
    if k==2:
        rn=[v if u==root else u for u,v in edges if u==root or v==root]
        if len(rn)!=2 or rn[0]==rn[1]:return ("ROOT_NEIGHBORS",rn)
        deleted=[(u-(u>root),v-(v>root)) for u,v in edges if u!=root and v!=root]
        a,b=[v-(v>root) for v in rn]
        if not connected(n-1,deleted):return ("ROOT_DELETION_DISCONNECTED",rn)
        ground=next(i for i in range(n-1) if i not in (a,b))\n        Ld,vd,ixd=grounded_laplacian(n-1,deleted,ground);Gd=inverse(Ld)
        rdel=Gd[ixd[a]][ixd[a]]+Gd[ixd[b]][ixd[b]]-2*Gd[ixd[a]][ixd[b]]
        expected=(1+rdel)/(2+rdel)
        if root_res[0]!=expected:return ("ROOT_PAIR_FORMULA",root_res[0],expected,rdel)
    return True

def main():
    rng=random.Random(434343);counts={};repeated=0
    for K in (4,6):
      for k in (2,4,6):
        valid=attempts=0
        while valid<50 and attempts<20000:
            attempts+=1;r=trial(rng,K,k)
            if r is None:continue
            if r is not True:raise AssertionError(r)
            valid+=1
        assert valid==50,(K,k,valid,attempts)
        counts[(K,k)]=valid
    print("CROSSING_ENVELOPES",counts,"exact full-graph checks PASS",flush=True)

if __name__=="__main__":main()

"""Independent exact audit of Agent109's arbitrary-size two-port transport."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
import random
from cap21_prefix_catalog109 import complement_graphs

def inverse(a):
    n=len(a);x=[[F(v) for v in row]+[F(i==j) for j in range(n)] for i,row in enumerate(a)]
    for j in range(n):
        p=next(i for i in range(j,n) if x[i][j]);x[j],x[p]=x[p],x[j]
        q=x[j][j];x[j]=[z/q for z in x[j]]
        for i in range(n):
            if i!=j and x[i][j]:
                q=x[i][j];x[i]=[u-q*v for u,v in zip(x[i],x[j])]
    return [r[n:] for r in x]

def grounded_laplacian(n,edges,ground):
    vs=[i for i in range(n) if i!=ground];ix={v:i for i,v in enumerate(vs)}
    L=[[0]*len(vs) for _ in vs]
    for u,v in edges:
        if u!=ground:L[ix[u]][ix[u]]+=1
        if v!=ground:L[ix[v]][ix[v]]+=1
        if u!=ground and v!=ground:L[ix[u]][ix[v]]-=1;L[ix[v]][ix[u]]-=1
    return L,vs,ix

def lap_inv(n,edges,ground):
    L,vs,ix=grounded_laplacian(n,edges,ground);G0=inverse(L)
    G=[[F(0)]*n for _ in range(n)]
    for u in vs:
        for v in vs:G[u][v]=G0[ix[u]][ix[v]]
    return G

def connected(n,edges):
    adj=[[] for _ in range(n)]
    for u,v in edges:adj[u].append(v);adj[v].append(u)
    seen={0};st=[0]
    while st:
        for v in adj[st.pop()]:
            if v not in seen:seen.add(v);st.append(v)
    return len(seen)==n

def rand_connected(n,rng):
    es=set()
    for i in range(1,n):es.add(tuple(sorted((i,rng.randrange(i)))))
    for i,j in combinations(range(n),2):
        if rng.random()<.3:es.add((i,j))
    return tuple(sorted(es))

def full_j0(n,edges,root):
    G=lap_inv(n,edges,root)
    return sum((G[u][u]-G[v][u])**2 for u,v in edges
               for u,v in ((u,v),(v,u)) if u!=root)

def local_stats(n,edges,ground,p1,p2,rooted):
    G=lap_inv(n,edges,ground);t=[G[i][p1]-G[i][p2] for i in range(n)]
    R=t[p1]-t[p2];adj=[[] for _ in range(n)]
    for u,v in edges:adj[u].append(v);adj[v].append(u)
    if rooted:
        a0=a1=a2=F(0)
        for v in range(n):
            if v==ground:continue
            p=[G[v][v]-G[w][v] for w in adj[v]];q=[t[v]-t[w] for w in adj[v]]
            a0+=sum((z*z for z in p),F(0))
            a1+=t[v]*sum((x*y for x,y in zip(p,q)),F(0))
            a2+=t[v]**2*(sum((z*z for z in q),F(0))+(v==p1)+(v==p2))
        return dict(R=R,A0=a0,A1=a1,A2=a2,h=t[p2])
    b0=F(1);b1=b2=b3=b4=b5=F(0)
    for v in range(n):
        p=[G[v][v]-G[w][v] for w in adj[v]];q=[t[v]-t[w] for w in adj[v]]
        cross=(v==p1)+(v==p2);ell=sum((x*y for x,y in zip(p,q)),F(0))+(v==p2)
        c=sum((z*z for z in q),F(0))+cross
        b0+=sum((z*z for z in p),F(0));b1+=ell;b2+=ell*t[v]
        b3+=c;b4+=c*t[v];b5+=c*t[v]**2
    return dict(R=R,B0=b0,B1=b1,B2=b2,B3=b3,B4=b4,B5=b5)

def check_transport(nA,ea,nB,eb,a1,a2,b1,b2):
    if a1==a2 and b1==b2:return False
    edges=tuple(ea)+tuple((nA+u,nA+v) for u,v in eb)+((a1,nA+b1),(a2,nA+b2))
    assert len(set(tuple(sorted(e)) for e in edges))==len(edges) and connected(nA+nB,edges)
    z=full_j0(nA+nB,edges,0);aa=local_stats(nA,ea,0,a1,a2,True)
    bb=local_stats(nB,eb,b2,b1,b2,False);D=2+aa['R']+bb['R'];s=1-aa['h']
    v=aa['A0']+bb['B0']-2*(aa['A1']+s*bb['B1']+bb['B2'])/D
    v+=(aa['A2']+s*s*bb['B3']+2*s*bb['B4']+bb['B5'])/D**2
    assert v==z,(nA,nB,(a1,a2,b1,b2),z,v,aa,bb)
    return True

def canonical(edges,n,colors,degrees):
    groups={}
    for i in range(n):groups.setdefault((colors[i],degrees[i]),[]).append(i)
    best=None
    for choice in product(*(tuple(permutations(g)) for g in groups.values())):
        p=list(range(n))
        for old,new in zip(groups.values(),choice):
            for u,v in zip(old,new):p[u]=v
        rep=tuple(sorted((min(p[u],p[v]),max(p[u],p[v])) for u,v in edges))
        if best is None or rep<best:best=rep
    return best

def brute_orbits(n,degrees,colors):
    ps=list(combinations(range(n),2));out=set()
    for mask in range(1<<len(ps)):
        es=tuple(ps[j] for j in range(len(ps)) if mask>>j&1);d=[0]*n
        for u,v in es:d[u]+=1;d[v]+=1
        if tuple(d)==tuple(degrees):out.add(canonical(es,n,colors,degrees))
    return out

def check_inverse_enclosure(rng):
    Q=2**24;count=0
    for n in range(2,9):
      for _ in range(30):
        es=rand_connected(n,rng);L,vs,ix=grounded_laplacian(n,es,0);G=inverse(L);m=n-1
        P=[[round(Q*float(G[i][j])) for j in range(m)] for i in range(m)]
        E=[[sum(L[i][k]*P[k][j] for k in range(m))-Q*(i==j) for j in range(m)] for i in range(m)]
        eps=m*m*max(abs(z) for row in E for z in row)
        for i in range(m):
          for j in range(m):assert abs(F(P[i][j])-Q*G[i][j])<=eps and 0<=G[i][j]<=m
        count+=1
    print("INVERSE_RESIDUAL_ENCLOSURE",count,"exact checks PASS",flush=True)

def check_catalogue():
    for n,d,c in [(5,(2,)*5,(0,0,1,1,1)),(6,(2,)*6,(0,0,0,1,1,1)),(6,(1,1,2,2,2,2),(0,0,1,1,2,2))]:
        brute=brute_orbits(n,d,c);got={canonical(es,n,c,d) for es in complement_graphs(d,c)}
        assert got==brute,(n,d,c,len(got),len(brute))
        print("CATALOGUE",n,d,"orbits",len(brute),"PASS",flush=True)

def main():
    rng=random.Random(10920261215);count=ra=rb=0
    for nA in range(2,7):
      for nB in range(2,7):
       for _ in range(50):
        ea=rand_connected(nA,rng);eb=rand_connected(nB,rng)
        a1=rng.randrange(nA);a2=rng.randrange(nA);b1=rng.randrange(nB);b2=rng.randrange(nB)
        if a1==a2 and b1==b2:continue
        check_transport(nA,ea,nB,eb,a1,a2,b1,b2);count+=1;ra+=a1==a2;rb+=b1==b2
    print("TRANSPORT",count,"exact arbitrary-shore comparisons PASS",flush=True)
    print("REPEATED_PORTS",ra,rb,flush=True)
    check_inverse_enclosure(rng);check_catalogue()

if __name__=="__main__":main()

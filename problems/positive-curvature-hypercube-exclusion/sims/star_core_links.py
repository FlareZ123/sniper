"""Deterministic finite-field diagnostics for the star-core realization theorem.
Dependency: networkx 3.x. Run: python star_core_links.py
This is a witness check, not a premise of the analytic theorem.
"""
from itertools import combinations
from random import Random
import networkx as nx


def det(a,b,p): return (a[0]*b[1]-a[1]*b[0])%p

def add(a,b,p,s=1): return ((a[0]+s*b[0])%p,(a[1]+s*b[1])%p)

def mul(k,a,p): return (k*a[0]%p,k*a[1]%p)

def direction(a,p):
    assert a!=(0,0)
    return (a[1]*pow(a[0],-1,p))%p if a[0] else p

def simple_orbits(v,p):
    return {min(a,mul(-1,a,p)) for a in v}

def qualifies(g):
    high={v for v in g if g.degree(v)>=3}
    core=g.subgraph(high)
    for comp in nx.connected_components(core):
        h=core.subgraph(comp)
        if len(h)>1 and (h.number_of_edges()!=len(h)-1 or max(dict(h.degree()).values())!=len(h)-1):
            return False
    return all(len(set(g[a])&set(g[b]))<=2 for a,b in combinations(g,2))

def chains(g):
    s={v for v in g if g.degree(v)>=3}
    for cc in nx.connected_components(g):
        if not (cc&s):
            s.add(min(cc,key=lambda v:(g.degree(v),v)))
    seen=set(); paths=[]
    for a in sorted(s):
        for b in sorted(g[a]):
            if frozenset((a,b)) in seen: continue
            seen.add(frozenset((a,b)))
            path=[a,b]
            while path[-1] not in s and g.degree(path[-1])==2:
                c=next(v for v in g[path[-1]] if v!=path[-2]);seen.add(frozenset((path[-1],c)));path.append(c)
            if len(path)==2 and path[-1] in s: continue
            if path[-1] in s and path[0]>path[-1]: path.reverse()
            paths.append(path)
    assert len(seen)==g.number_of_edges()
    return s,paths

def realize(g,p,rng):
    assert qualifies(g)
    s,paths=chains(g)
    short=[path for path in paths if len(path)==3 and path[-1] in s]
    rest=[path for path in paths if path not in short]
    core=g.subgraph(s)
    components=[sorted(c) for c in nx.connected_components(core)]
    group={v:i for i,c in enumerate(components) for v in c}
    for _ in range(1000):
        u={};raw={};by_pair={}
        for a,w,b in short: by_pair.setdefault((a,b),[]).append(w)
        for i,c in enumerate(components):
            center=max(c,key=lambda v:core.degree(v))
            # Local star with det(center,leaf)=1, then independent SL2 transform.
            a=rng.randrange(1,p);b=rng.randrange(p);d=rng.randrange(p);e=(1+b*d)*pow(a,-1,p)%p
            M=lambda x:((a*x[0]+b*x[1])%p,(d*x[0]+e*x[1])%p)
            u[center]=M((1,0))
            for v in c:
                if v!=center:u[v]=M((rng.randrange(p),1))
        for (a,b),ws in by_pair.items():
            # Two leaves in one star already share its center; use sum.
            assert len(ws)<=2
            if group[a]==group[b] and len(set(core[a])&set(core[b])):
                assert len(ws)==1
            for k,w in enumerate(ws): raw[w]=add(u[a],u[b],p,1 if k==0 else -1)
        raw.update(u)
        if any(x==(0,0) for x in raw.values()):continue
        if len({direction(x,p) for x in raw.values()})!=len(raw):continue
        for a,w,b in short:u[w]=mul(pow(det(u[a],u[b],p),-1,p),raw[w],p)
        break
    else: raise AssertionError('generic star assignment not found')
    def extension(a):
        x,y=u[a]
        v0=(0,pow(x,-1,p)) if x else (-pow(y,-1,p)%p,0)
        occupied={direction(x,p) for x in u.values()}
        for _ in range(1000):
            w=add(v0,mul(rng.randrange(p),u[a],p),p)
            if direction(w,p) not in occupied:return w
        raise AssertionError('pendant extension not found')
    for path in rest:
        if path[-1] not in s:
            for a,w in zip(path,path[1:]):u[w]=extension(a)
        else:
            assert len(path)>=4
            for a,w in zip(path[:-4],path[1:-3]):u[w]=extension(a)
            a,w,z,b=path[-4:]
            sign=1 if (1+det(u[a],u[b],p))%p else -1
            occupied={direction(x,p) for x in u.values()}
            for _ in range(1000):
                v=extension(a);t=add(v,u[b],p,sign)
                if t!=(0,0) and direction(t,p) not in occupied:
                    u[w]=v;u[z]=mul(pow(det(v,u[b],p),-1,p),t,p);break
            else:raise AssertionError('three-edge extension not found')
    assert set(u)==set(g)
    assert len({direction(x,p) for x in u.values()})==len(g)
    assert all(det(u[a],u[b],p) in (1,p-1) for a,b in g.edges())
    return u


def lift(g,u,p,rng):
    # Use a shear to make first coordinates nonzero before signed-link lifting.
    for k in range(p):
        if all((a+k*b)%p for a,b in u.values()):break
    else:raise AssertionError('no affine chart')
    u={v:((a+k*b)%p,b) for v,(a,b) in u.items()}
    m={v:b*pow(a,-1,p)%p for v,(a,b) in u.items()}
    if nx.is_bipartite(g):
        color=nx.bipartite.color(g)
        Y={v:(2 if color[v]==0 else -2)*a*a%p for v,(a,b) in u.items()}
    else:
        if p%4==3:return False
        I=next(x for x in range(p) if x*x%p==p-1)
        Y={v:2*I*a*a%p for v,(a,b) in u.items()}
    assert all((m[a]-m[b])**2*Y[a]*Y[b]%p==p-4 for a,b in g.edges())
    for _ in range(1000):
        T=rng.randrange(p);r={v:(1+T*m[v])%p for v in g}
        if not all(r.values()):continue
        M={v:m[v]*pow(r[v],-1,p)%p for v in g};y={v:Y[v]*r[v]**2%p for v in g}
        point={('a',):(1,0)};block={};inc=[]
        for v in g:
            point[('v',v)]=((-1-M[v]*y[v])%p,y[v]);block[('a',v)]=(1,M[v]);inc.extend([(('a',),('a',v)),(('v',v),('a',v))])
        ok=True
        for a,b in g.edges():
            d=(M[b]-M[a])%p;R=d*y[a]*pow(2,-1,p)%p
            if R==1:ok=False;break
            point[('z',a,b)]=((M[a]+M[b])*pow(d,-1,p)%p,-2*pow(d,-1,p)%p)
            block[('e',a,b)]=((R+1)*pow(R-1,-1,p)%p,(M[a]*R+M[b])*pow(R-1,-1,p)%p)
            inc.extend([(('z',a,b),('a',a)),(('z',a,b),('a',b)),(('z',a,b),('e',a,b)),(('v',a),('e',a,b)),(('v',b),('e',a,b))])
        if not ok:continue
        if (0,0) in point.values() or (0,0) in block.values():continue
        if len(simple_orbits(point.values(),p))!=len(point) or len(simple_orbits(block.values(),p))!=len(block):continue
        assert all(sum(a*b for a,b in zip(point[i],block[j]))%p in (1,p-1) for i,j in inc)
        return True
    raise AssertionError('signed-link lift not found')


def main():
    rng=Random(55041204);atlas=nx.graph_atlas_g();good=[g for g in atlas if qualifies(g)]
    print('atlas graphs',len(atlas),'qualified',len(good),'bipartite',sum(nx.is_bipartite(g) for g in good))
    for p in (10007,10009):
        count=0;skips=0
        for g in good:
            u=realize(g,p,rng)
            if lift(g,u,p,rng):count+=1
            else:skips+=1;assert not nx.is_bipartite(g) and p%4==3
        print('prime',p,'determinant witnesses',len(good),'H witnesses',count,'nonbipartite sign exclusions',skips)
    # Larger disjoint star cores, cross-core length-two paths, loops and long paths.
    g=nx.Graph();g.add_edges_from([(0,1),(0,2),(0,3),(4,5),(4,6),(4,7),(8,9)])
    def path(a,b,n):
        x=max(g.nodes,default=-1)+1;seq=[a,*range(x,x+n-1),b];nx.add_path(g,seq)
    for a,b in [(1,2),(2,3),(5,6),(0,1),(0,1),(1,5),(1,5),(2,6),(3,7),(8,9),(8,9)]:path(a,b,2)
    for a,b,n in [(0,0,3),(4,4,4),(1,7,3),(3,8,7),(6,9,5),(5,5,6)]:path(a,b,n)
    for v in list(range(10)):
        while g.degree(v)<3:
            g.add_edge(v,max(g)+1)
    assert qualifies(g)
    for p in (10007,10009):
        u=realize(g,p,rng);assert lift(g,u,p,rng)==(p%4==1 or nx.is_bipartite(g))
    print('larger mixed-star witness',len(g),'vertices',g.number_of_edges(),'edges PASS')
if __name__=='__main__':main()

from fractions import Fraction as Q
from functools import lru_cache
import networkx as nx

C=Q(1361,2000); B=Q(83,200)
U2=Q(319,125); V3=Q(9611,3750); U3=Q(25447,7500); V4=Q(207091,60000)
F3=Q(22801,10000)

def fd(d):
    if d in (0,1): return Q(0)
    if d==2: return Q(1)
    if d==3: return F3
    return (C*d*(d+1)*(2*d+1)/6-B)/(d+1)

def f(x):
    if x<=Q(1,2): return Q(0)
    if x<=1: return 2*x-1
    if x<=Q(9,8): return 1+U2*(x-1)
    if x<=Q(3,2): return 1+U2/8+V3*(x-Q(9,8))
    if x<=Q(8,5): return F3+U3*(x-Q(3,2))
    if x<=2: return F3+U3/10+V4*(x-Q(8,5))
    d=int(2*x)
    return fd(d)+(2*x-d)*(fd(d+1)-fd(d))

def exact_checks():
    assert f(Q(3,2))==F3 and f(Q(2))==4
    assert 2<=U2<=V3<=U3<=V4<=2*(fd(5)-fd(4))
    assert U3-V3==2*B and 2*(fd(5)-fd(4))-V4>=2*B
    assert F3+Q(3,2)*V3==9*C and 4+2*V4>=16*C
    assert 1+U2-2*B==4*C
    assert 3+B>=5*C and 4*F3+B>=14*C
    for d in range(5,1001):
        assert (d+1)*fd(d)-d*fd(d-1)==C*d*d
        assert 2*(fd(d+1)-2*fd(d)+fd(d-1))>=2*B
        if d%2==0: assert fd(d)<=Q(d*d,4)
    assert 4*C*(2*6+1)<=6*6 and 4*C/3-4*B/(5*6*7)>=2*B

def calc(G):
    n=len(G); G=nx.convert_node_labels_to_integers(G)
    adj=[sum(1<<w for w in G[v]) for v in range(n)]
    def bits(s):
        while s:
            b=s&-s; yield b.bit_length()-1; s-=b
    @lru_cache(None)
    def edges(s): return sum((adj[v]&s).bit_count() for v in bits(s))//2
    @lru_cache(None)
    def loads(s):
        if not s: return ()
        t=s; low=None; union=0; m=edges(s)
        while t:
            dens=Q(m-edges(s^t),t.bit_count())
            if low is None or dens<low: low=dens;union=t
            elif dens==low: union|=t
            t=(t-1)&s
        return tuple(sorted([(v,low) for v in bits(union)]+list(loads(s^union))))
    @lru_cache(None)
    def opt(s):
        if not s: return 0
        return min((adj[v]&s).bit_count()**2+opt(s^(1<<v)) for v in bits(s))
    @lru_cache(None)
    def worst(s):
        if not s:return 0
        d=min((adj[v]&s).bit_count() for v in bits(s))
        return d*d+max(worst(s^(1<<v)) for v in bits(s) if (adj[v]&s).bit_count()==d)
    def comps(s):
        while s:
            a=s&-s; cur=a; front=a
            while front:
                nei=0
                for v in bits(front):nei|=adj[v]
                front=nei&s&~cur;cur|=front
            yield cur;s^=cur
    def credit(s):
        n=s.bit_count(); m=edges(s)
        return n>=3 and (m==n*(n-1)//2 or all((adj[v]&s).bit_count()==2 for v in bits(s)))
    def psi(s): return sum(f(x) for v,x in loads(s))+B*sum(credit(t) for t in comps(s))
    def prune(s):
        l=0
        while s:
            d=min((adj[v]&s).bit_count() for v in bits(s))
            if d>=2:break
            v=next(v for v in bits(s) if (adj[v]&s).bit_count()==d);s^=1<<v;l+=d
        return s,l
    full=(1<<n)-1;core,l=prune(full)
    assert C*worst(full)<=opt(full),(G.edges(),worst(full),opt(full))
    assert C*worst(core)<=psi(core)<=opt(core)
    batches=0
    for s in comps(core):
        d=min((adj[v]&s).bit_count() for v in bits(s))
        if credit(s): continue
        for v in bits(s):
            if (adj[v]&s).bit_count()!=d:continue
            child,l=prune(s^(1<<v)); assert psi(s)-psi(child)>=C*(d*d+l)
            if d>=3:
                for t in comps(child):
                    assert min(x for _,x in loads(t))>=Q(d-1,2)+Q(1,2*(d+1))
            batches+=1
    return batches

def circulant(d,L):
    k=d-1;n=k*L;A=list(range(1,d//2))+[k]
    adj=[{(v+s)%n for a in A for s in (a,-a)} for v in range(n)]
    rem=set(range(n));deg=[d]*n;D=0
    for r in range(k):
        for v in range(r,n,k):
            assert deg[v]==min(deg[w] for w in rem)
            D+=deg[v]**2;rem.remove(v)
            for w in adj[v]&rem:deg[w]-=1
    U=sum(sum(w<v for w in adj[v])**2 for v in range(n))
    assert D==L*k*d*(2*d-1)//6+2*k
    assert U==n*(d//2)**2+2*(sum(j*j for j in range(2,d//2+1))+d//2)
    return D,U

if __name__=='__main__':
    exact_checks();print('rational checks PASS')
    gs=nx.graph_atlas_g();batches=sum(calc(g) for g in gs)
    print(len(gs),'atlas graphs;',batches,'initial component batches PASS')
    for d in range(4,26,2):
        for L in range(3,8):circulant(d,L)
    D,U=circulant(32,18); assert 7*D-9*U==20
    print('55 family instances and finite witness PASS',D,U,7*D-9*U)

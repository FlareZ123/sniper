"""Independent exact checks of non-induced sharp root strip and global classification.
Python 3 + networkx. Connected spanning edge counts use partition-Mobius inversion,
not the author's least-vertex component recurrence. The finite checks are not proof.
"""
from functools import lru_cache
from fractions import Fraction
from math import factorial
import random
import networkx as nx


def T(a): return a*(a+1)//2

def u(a): return (1<<a)-1 if a<=4 else T(a)+a+1

def D(a): return a if a<=4 else T(a)

def theta(a): return (1<<(a-1))-1 if a<=4 else a

def L(k,r): return k+u(r),T(k)+k*u(r)+D(r)

def fork(k,r):
    # root-edge and mass r-1 canonical piece share the marked root
    R,F=L(k,r-1)
    return 2*R,F+1+R

def E(c,r,a):
    b=r-a
    return T(c-2)+(c-1)*(2+u(a)+u(b))+(1+u(a))*(1+u(b))+D(a)+D(b)

def decorate(g,v,a):
    new=list(range(len(g),len(g)+a))
    if a<=4: g.add_edges_from((v,x) for x in new)
    else: nx.add_cycle(g,[v]+new)

def rooted_chain(k,r,cyclic4=False):
    g=nx.path_graph(k)
    if cyclic4:
        nx.add_cycle(g,[k-1]+list(range(k,k+r)))
    else: decorate(g,k-1,r)
    return g

def rooted_fork(k,r):
    g=rooted_chain(k,r-1)
    g.add_edge(0,len(g))
    return g

def global_chain(c,r,a):
    g=nx.path_graph(c)
    decorate(g,0,a); decorate(g,c-1,r-a)
    return g

def rooted_iso(g,v,h):
    g=g.copy();h=h.copy()
    nx.set_node_attributes(g,False,'root');g.nodes[v]['root']=True
    nx.set_node_attributes(h,False,'root');h.nodes[0]['root']=True
    return nx.is_isomorphic(g,h,node_match=lambda a,b:a['root']==b['root'])

@lru_cache(None)
def partitions(mask):
    if not mask: return ((),)
    bit=mask & -mask; rest=mask^bit
    out=[]; s=rest
    while True:
        for p in partitions(rest^s): out.append((s|bit,)+p)
        if s==0: break
        s=(s-1)&rest
    return tuple(out)

@lru_cache(None)
def block_counts(n,edges):
    edges=tuple((1<<v)|(1<<w) for v,w in edges)
    ec=[sum((m&e)==e for e in edges) for m in range(1<<n)]
    f=[0]*(1<<n)
    for m in range(1,1<<n):
        f[m]=sum((-1)**(len(p)-1)*factorial(len(p)-1)*(1<<sum(ec[b] for b in p))
                 for p in partitions(m))
        assert f[m]>=0
    return tuple(f)

def direct(g):
    n=len(g); ix={v:i for i,v in enumerate(g)}
    es=tuple(sorted(tuple(sorted((ix[v],ix[w]))) for v,w in g.edges()))
    f=block_counts(n,es)
    return sum(f),{v:sum(f[m] for m in range(1,1<<n) if (m>>i)&1) for v,i in ix.items()}

def block_dp(g,root):
    # Exact decomposition over the block-incidence tree, with all subgraphs
    # of each block counted by the independent partition formula.
    blocks=[tuple(sorted(b)) for b in nx.biconnected_components(g)]
    adj={v:[] for v in g}
    for j,b in enumerate(blocks):
        for v in b: adj[v].append(j)
    def visit(v,parent):
        R=1; off=0
        for j in adj[v]:
            if j==parent: continue
            b=(v,)+tuple(w for w in blocks[j] if w!=v)
            if len(b)>9: raise ValueError('block too large for exact diagnostic')
            es=tuple((i,k) for i in range(len(b)) for k in range(i+1,len(b)) if g.has_edge(b[i],b[k]))
            f=block_counts(len(b),es)
            pairs=[(1,1)]+[visit(w,j) for w in b[1:]]
            wgt=[1]*(1<<len(b))
            for m in range(1,len(wgt)):
                bit=m&-m; wgt[m]=wgt[m^bit]*pairs[bit.bit_length()-1][0]
            B_R=sum(f[m]*wgt[m] for m in range(1,len(wgt),2))
            B_F=sum(f[m]*wgt[m] for m in range(1,len(wgt)))+sum(y-x for x,y in pairs)
            R*=B_R;off+=B_F-B_R
        return R,R+off
    return visit(root,-1)


def check(g,v,F,R,strict=True):
    cuts=set(nx.articulation_points(g));k=1+len(cuts-{v});r=len(g)-k
    R0,F0=L(k,r)
    assert R>=R0,(g.edges(),v,k,r,R,R0)
    if strict and R==R0:
        assert rooted_iso(g,v,rooted_chain(k,r)) or (r==4 and rooted_iso(g,v,rooted_chain(k,r,True)))
    q=theta(r)
    val=F+q*R;target=F0+q*R0
    assert val>=target
    if strict and val==target:
        assert rooted_iso(g,v,rooted_chain(k,r)) or (2<=r<=4 and rooted_iso(g,v,rooted_fork(k,r)))
    if strict and F+(q+1)*R==F0+(q+1)*R0:
        assert rooted_iso(g,v,rooted_chain(k,r))
    if r>=5:
        R1,F1=fork(k,r);lo=r-1;hi=r
        cross=Fraction(F0-F1,R1-R0)
        points=[Fraction(lo),Fraction(hi)]
        if lo<=cross<=hi: points.append(cross)
        for z in points:
            val=F+z*R;target=min(F0+z*R0,F1+z*R1)
            assert val>=target,(k,r,z,val,target)
            if strict and val==target:
                assert rooted_iso(g,v,rooted_chain(k,r)) or rooted_iso(g,v,rooted_fork(k,r)),(k,r,z)
    c=len(cuts);rr=len(g)-c
    if c:
        minE=min(E(c,rr,a) for a in range(1,rr//2+1))
        assert F>=minE,(c,rr,F,minE)
        if strict and F==minE:
            assert any(E(c,rr,a)==F and nx.is_isomorphic(g,global_chain(c,rr,a)) for a in range(1,rr//2+1))
    elif len(g)>=3:
        assert F>=len(g)**2+1
        if strict and F==len(g)**2+1: assert nx.is_isomorphic(g,nx.cycle_graph(len(g)))


def check_arithmetic():
    # Independent exhaustive integer tests of the strip proof inequalities;
    # the analytic proof covers unbounded r and k.
    pairs=0;tops=0;forks=0
    for r in range(5,501):
        for a in range(1,r):
            b=r-a;g=u(r)-u(a)-u(b);gap=u(a)*u(b)-g;off=D(r)-D(a)-D(b)
            assert gap>=off>=0 and gap>0
            if min(a,b)>=2: assert g<=(r-1)*min(u(a),u(b))
            else: assert g==r
            pairs+=1
        for t in range(1,min(20,r)+1):
            if t==1:
                assert 2*r*(r-1)>=(t+1)*(T(r)+1)
            else:
                assert (r-1)*(t*r+T(t)+t*(t-1))>=(t+1)*(T(r)+1)
            tops+=1
        w=u(r-1);B=w-r;delta=D(r)-D(1)-D(r-1);K=1+r*B-delta
        for k in {1,max(1,K-1),K,K+1,2*K,10*K}:
            R0,F0=L(k,r);R1,F1=fork(k,r)
            assert R1-R0==k-1+B
            z=Fraction(F0-F1,R1-R0)
            assert z==r-Fraction((r+1)*B-delta,k-1+B)
            assert (z>=r-1)==(k>=K)
            forks+=1
    return pairs,tops,forks


def main():
    graphs=roots=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g): continue
        graphs+=1;F,Rs=direct(g)
        for v,R in Rs.items():
            check(g,v,F,R)
            assert block_dp(g,v)==(R,F)
            roots+=1
    print('atlas',graphs,'connected graphs,',roots,'roots; independent Mobius counts and exact equality PASS')
    rng=random.Random(437195)
    nrandom=0
    for rep in range(1200):
        g=nx.Graph();g.add_node(0)
        for _ in range(rng.randrange(1,10)):
            v=rng.choice(list(g));m=rng.randrange(2,7);new=list(range(len(g),len(g)+m-1));B=[v]+new
            if m==2:g.add_edge(*B)
            else:
                nx.add_cycle(g,B)
                for i in range(m):
                    for j in range(i+2,m):
                        if rng.random()<0.12:g.add_edge(B[i],B[j])
        v=rng.choice(list(g));R,F=block_dp(g,v);check(g,v,F,R,strict=False);nrandom+=1
    print('random block graphs',nrandom,'PASS')
    # Large finite-size crossover examples, exactly counted by block DP.
    large=0
    for r in range(5,9):
        B=u(r-1)-r;d=D(r)-1-D(r-1);K=1+r*B-d
        for k in (K-1,K,K+1,2*K):
            for fn,counts in ((rooted_chain,L),(rooted_fork,fork)):
                g=fn(k,r);R,F=block_dp(g,0)
                assert (R,F)==counts(k,r)
                check(g,0,F,R,strict=False);large+=1
    print('large crossover graphs',large,'PASS')
    print('arithmetic pairs, top-block estimates, crossover identities',check_arithmetic(),'PASS')

if __name__=='__main__':
    main()

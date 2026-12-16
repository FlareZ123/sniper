"""Independent exact diagnostics for bridge concentration and two-marked counts.
Run next to noninduced_sharp_agent43.py. These checks are not proof premises.
"""
from noninduced_sharp_agent43 import *
from itertools import combinations
from fractions import Fraction

def A(a): return 1+u(a)
def f(s): return 1<<s if s<=3 else 1+(s+3)**2//4

def split(k,r,a):
    b=r-a
    return A(a)*(k+u(b)),T(k)+k*(u(a)+u(b))+u(a)*u(b)+D(a)+D(b)

def noncut(k,r,a):
    b=r+1-a;c=k-1
    V=1+f(a-1) if a<=4 else A(a)
    R=V+f(a-1)*(c-1+u(b))
    F=T(c-2)+(c-1)*(A(a)+A(b))+A(a)*A(b)+D(a)+D(b)
    return R,F

def joint_pair(g,x,v):
    def total(h):
        ans=0
        for S in nx.connected_components(h):
            gg=h.subgraph(S);ans+=block_dp(gg,next(iter(S)))[1]
        return ans
    return total(g)-total(g.subgraph(set(g)-{x}))-total(g.subgraph(set(g)-{v}))+total(g.subgraph(set(g)-{x,v}))

def check_pair(g,x,v,C):
    cuts=set(nx.articulation_points(g));s=len(set(g)-cuts-{x,v});a=len(set(g)-cuts-{x})
    assert C>=f(s),(list(g.edges),x,v,C,f(s))
    if v in cuts:assert C>=A(a),(list(g.edges),x,v,C,A(a))
    else:assert C>=f(a-1)

def atlas_pair():
    p=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2 or not nx.is_connected(g):continue
        es=tuple(sorted(tuple(sorted(e)) for e in g.edges()));counts=block_counts(n,es)
        for x,v in combinations(g,2):
            mask=(1<<x)|(1<<v);C=sum(counts[S] for S in range(1,1<<n) if (S&mask)==mask)
            check_pair(g,x,v,C);check_pair(g,v,x,C);p+=2
    return p

def random_pairs():
    rng=random.Random(437197);p=0
    for _ in range(800):
        g=nx.Graph();g.add_node(0)
        for i in range(rng.randrange(1,10)):
            y=rng.choice(list(g));m=rng.randrange(2,7);B=[y]+list(range(len(g),len(g)+m-1))
            if m==2:g.add_edge(*B)
            else:
                nx.add_cycle(g,B)
                for i,j in combinations(B,2):
                    if rng.random()<0.1:g.add_edge(i,j)
        x,v=rng.sample(list(g),2);check_pair(g,x,v,joint_pair(g,x,v));p+=1
    return p

def compress(g,v):
    g=g.copy()
    while True:
        w=next((x for x in nx.articulation_points(g) if x!=v and g.degree(x)==2),None)
        if w is None:break
        a,b=g[w];g.remove_node(w);assert not g.has_edge(a,b);g.add_edge(a,b)
    return nx.convert_node_labels_to_integers(g,first_label=0,ordering='sorted',label_attribute='old')

def compositions(n,m):
    if m==1:yield (n,);return
    for x in range(n+1):
        for q in compositions(n-x,m-1):yield (x,)+q

def subdiv(g,edges,xs):
    g=g.copy()
    for (a,b),x in zip(edges,xs):
        if x:
            g.remove_edge(a,b);nx.add_path(g,[a]+list(range(len(g),len(g)+x))+[b])
    return g

def concentration():
    rng=random.Random(437198);gcount=allocs=0
    pool=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7 and nx.is_connected(g)]
    for _ in range(250):
        G=rng.choice(pool);v=rng.choice(list(G));g=compress(G,v);v=next(x for x in g if g.nodes[x]['old']==v)
        edges=list(nx.bridges(g));cuts=set(nx.articulation_points(g));r=len(g)-(1+len(cuts-{v}));assert len(g)<=4*r-1
        if len(edges)<2 or len(edges)>6:continue
        gcount+=1;X=4
        vals=[]
        for xs in compositions(X,len(edges)):
            h=subdiv(g,edges,xs);R,F=block_dp(h,v);vals.append((xs,F,R));allocs+=1
        for lam in (Fraction(0),Fraction(1,7),Fraction(1),Fraction(8)):
            m=min(F+lam*R for xs,F,R in vals)
            assert any(F+lam*R==m and max(xs)==X for xs,F,R in vals)
            if lam>0:assert all(F+lam*R>m or max(xs)==X for xs,F,R in vals)
    return gcount,allocs

def find_noncut_winner():
    for r in range(5,151):
        for k in (10,20,50,100,200,500,1000,2000,5000):
            S=min((sum(split(k,r,a)),a) for a in range(1,r))
            N=min((sum(noncut(k,r,a)),a) for a in range(1,r+1))
            if N[0]<S[0] and N[1]>=5 and N[0]<sum(L(k,r)):
                return (k,r,1,N,S,sum(L(k,r)),noncut(k,r,N[1]))
    return None

def check_stability(g,x,v,C,U,R,F):
    cuts=set(nx.articulation_points(g));h=1+len(cuts-{x});a=len(g)-h
    assert a>=1
    cut=v==x or v in cuts
    baseC=A(a) if cut else f(a-1)
    baseR=h*A(a) if cut else (1+baseC if a<=4 else A(a))+(h-1)*baseC
    baseU,baseF=L(h,a);dU=U-baseU;dC=C-baseC
    assert dU>=0 and dC>=0
    compressed=all(g.degree(w)!=2 for w in cuts-{x,v})
    if compressed:
        assert h<=dC+(1 if x==v else 8 if cut else 7),(list(g.edges),x,v,h,dC)
    if dC==0:
        if a<=4:
            assert baseR-R<=8*dU,(list(g.edges),x,v,a,h,baseR-R,dU)
        elif cut:
            assert dU==0 and baseR==R and F==baseF
        else:
            assert baseR-R==dU and F>=baseF
    # Direct joint comparison when compressed and enough exterior multiplier.
    if compressed:
        lam=Fraction(5,3);M=max(9*A(a),9*max(a,7))+1
        assert F+M*U+lam*(R+M*C)>=baseF+M*baseU+lam*(baseR+M*baseC)

def atlas_stability():
    p=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2 or not nx.is_connected(g):continue
        es=tuple(sorted(tuple(sorted(e)) for e in g.edges()));counts=block_counts(n,es)
        F,Rs=direct(g)
        for x in g:
            for v in g:
                # x=v is interpreted as the cut-root case in the graph with
                # an external bridge, even if x is noncut in P itself.
                mask=(1<<x)|(1<<v);C=sum(counts[S] for S in range(1,1<<n) if (S&mask)==mask)
                check_stability(g,x,v,C,Rs[x],Rs[v],F);p+=1
    return p

def optimizer_atlas():
    import noninduced_pareto_exact_agent43 as exact
    from collections import defaultdict
    pts=defaultdict(set)
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g):continue
        F,Rs=direct(g);cuts=set(nx.articulation_points(g))
        for v,R in Rs.items():
            k=1+len(cuts-{v});r=len(g)-k;pts[k,r].add((F,R))
    N=0
    for (k,r),aa in pts.items():
        bb=list(exact.compressed_candidates(k,r));assert bb
        for lam in (Fraction(0),Fraction(1,7),Fraction(1,2),Fraction(1),Fraction(3),Fraction(7),Fraction(20)):
            assert min(F+lam*R for F,R in aa)==min(F+lam*R for F,R,_ in bb),(k,r,lam)
            N+=1
    return len(pts),N

if __name__=='__main__':
    print('atlas ordered pair bounds',atlas_pair(),'PASS',flush=True)
    print('random pair bounds',random_pairs(),'PASS',flush=True)
    print('skeleton concentration',concentration(),'PASS',flush=True)
    for a in range(1,501):
        for b in range(501):
            assert f(a)*f(b)>=f(a+b) and A(a)*f(b)>=A(a+b)
    print('product bounds 250500 PASS',flush=True)
    print('explicit noncut winner among endpoint candidates',find_noncut_winner(),flush=True)
    print('atlas marked stability and equality',atlas_stability(),'PASS',flush=True)
    r=18;k=2000
    print('certified eventual regime witness',k,r,'cutoff',3*r+9*max(A(r),max(7,r)),
        'best noncut',min((sum(noncut(k,r,a)),a,noncut(k,r,a)) for a in range(1,r+1)),
        'best cut',min((sum(split(k,r,a)),a,split(k,r,a)) for a in range(1,r)),
        'one ended',sum(L(k,r)),flush=True)
    print('independent exact optimizer',optimizer_atlas(),'PASS',flush=True)

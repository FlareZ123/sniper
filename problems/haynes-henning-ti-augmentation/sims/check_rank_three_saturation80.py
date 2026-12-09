#!/usr/bin/env python3
"""Finite literal checks for the rank-three saturation manuscript (NetworkX)."""
import random
import networkx as nx

def bits(m):
    while m:
        z=m&-m
        yield z.bit_length()-1
        m^=z
def one(m): return m&-m

def rank3(v, es):
    edges=[sum(1<<x for x in list(bits(e))[:3]) for e in es]
    assert all(e.bit_count()==3 for e in edges)
    p=0
    while edges:
        d=[sum(bool(e>>x&1) for e in edges) for x in range(v)]
        x=max(range(v),key=d.__getitem__)
        if d[x]<3: break
        p|=1<<x
        edges=[e for e in edges if not e>>x&1]
    by={}
    for x in range(v):
        inc=tuple(i for i,e in enumerate(edges) if e>>x&1)
        if len(inc)==2:by.setdefault(inc,[]).append(x)
        assert len(inc)<=2
    alive=set(range(len(edges)))
    matches=[]
    for (i,j),xs in by.items():
        if len(xs)>1 and i in alive and j in alive:
            matches.append((i,j,xs[0]))
            alive.remove(i);alive.remove(j)
    simple={z:xs[0] for z,xs in by.items() if z[0] in alive and z[1] in alive}
    nbr={i:{} for i in alive}
    for (i,j),x in simple.items():
        nbr[i][j]=x;nbr[j][i]=x
    mates={}
    for i,j in simple:
        if i not in mates and j not in mates:
            mates[i]=j;mates[j]=i
    while True:
        augment=None
        for i,j in list(mates.items()):
            if i>=j:continue
            for z in nbr[i]:
                if z in mates:continue
                for t in nbr[j]:
                    if t not in mates and t!=z:
                        augment=(i,j,z,t);break
                if augment:break
            if augment:break
        if not augment:break
        i,j,z,t=augment
        mates[i]=z;mates[z]=i;mates[j]=t;mates[t]=j
    for i,j in mates.items():
        if i<j:matches.append((i,j,nbr[i][j]))
    used=set()
    for i,j,x in matches:
        assert i not in used and j not in used
        used|={i,j};p|=1<<x
    for i,e in enumerate(edges):
        if i not in used:p|=one(e)
    assert all(p&e for e in es)
    assert 4*p.bit_count()<=v+len(es),(v,es,p)
    return p

def maximal_independent(adj, allowed):
    J=0
    while allowed:
        z=one(allowed);x=z.bit_length()-1
        J|=z;allowed&=~(adj[x]|z)
    return J
def costs(adj,J):
    n=len(adj);full=(1<<n)-1;T=full^J
    assert J and T.bit_count()>=2
    assert all(not(adj[x]&J) for x in bits(J))
    D=sum(not(adj[x]&J) for x in bits(T))
    B=sum(not(adj[x]&T) for x in bits(T))
    return 2*D+B,D,B
def max_indep(adj):
    n=len(adj)
    h=nx.Graph()
    h.add_nodes_from(range(n))
    h.add_edges_from((i,j) for i in range(n) for j in range(i+1,n) if not adj[i]>>j&1)
    return max((sum(1<<x for x in cl) for cl in nx.find_cliques(h)),key=lambda J:(J.bit_count(),-costs(adj,J)[2]))

def general_construct(adj,I):
    n=len(adj);full=(1<<n)-1
    comp=full^I
    B=sum(1<<x for x in bits(comp) if not adj[x]&comp)
    C=comp^B
    i=I.bit_count();b=B.bit_count();c=C.bit_count();h=i-b
    assert h>=0
    if not B:return [I],(0,0,0,0)
    conflicts=[0]*n
    for y in bits(comp):
        E=adj[y]&I
        assert E
        for x in bits(E):conflicts[x]|=E^(1<<x)
    available=I;S=0
    while available:
        x=max(bits(available),key=lambda x:adj[x].bit_count())
        S|=1<<x;available&=~(conflicts[x]|(1<<x))
    b0=sum(1<<y for y in bits(B) if not adj[y]&S)
    c0=sum(1<<y for y in bits(C) if not adj[y]&S)
    U=0
    for y in bits(b0):U|=adj[y]&I
    W=I^(S|U)
    assert not (S&U)
    A0=maximal_independent(adj,c0)
    J1=S|b0|A0
    L1=costs(adj,J1)[0]
    assert L1<=2*W.bit_count()+min((C^c0).bit_count(),h)
    us=list(bits(U));index={x:k for k,x in enumerate(us)}
    es=[sum(1<<index[x] for x in bits(adj[y]&I)) for y in bits(b0)]
    P0=rank3(len(us),es)
    P=S|sum(1<<us[x] for x in bits(P0))
    assert P&I==P
    b_sat=sum(1<<y for y in bits(B) if adj[y]&I&~P==0)
    c_sat=sum(1<<y for y in bits(C) if adj[y]&I&~P==0)
    A1=maximal_independent(adj,c_sat)
    J2=(I^P)|b_sat|A1
    L2=costs(adj,J2)[0]
    assert L2<=2*P.bit_count()+min(c0.bit_count(),h)
    e=sum(adj[x].bit_count()-3 for x in bits(S))
    assert b0.bit_count()+c0.bit_count()<=b+c-3*S.bit_count()-e
    assert L1+4*L2<=3*n-2*b-2*e
    L=min(b,L1,L2)
    assert 7*L<=3*n-2*e,(n,b,L1,L2,e)
    if c==0:
        assert min((L1+1)//2,(L2+1)//2)<=n//5
    return [I,J1,J2],(b,L1,L2,e)

def nxadj(G):
    n=len(G);return [sum(1<<v for v in G[u]) for u in range(n)]
def quotient_expand(a, es, weights):
    start=[];n=0
    for z in weights:start.append(sum(1<<j for j in range(n,n+z)));n+=z
    adj=[0]*(n+len(es))
    for k,e in enumerate(es):
        y=n+k;ne=0
        for x in bits(e):ne|=start[x]
        adj[y]=ne
        for x in bits(ne):adj[x]|=1<<y
    return adj,start
def rank2(v,es):
    es=list(es);P=0
    while es:
        d=[sum(bool(e>>x&1) for e in es) for x in range(v)]
        x=max(range(v),key=d.__getitem__)
        if d[x]<=1:break
        P|=1<<x
        es=[e for e in es if not e>>x&1]
    for e in es:P|=one(e)
    return P
def mixed_construct(a,es,weights,order=None):
    adj,start=quotient_expand(a,es,weights)
    if min(e.bit_count() for e in adj)<3:return None
    a_orig=sum(weights);fulla=(1<<a)-1
    L=sum(1<<x for x in range(a) if (1<<x) in es)
    conflicts=[0]*a
    for e in es:
        for x in bits(e):conflicts[x]|=e^(1<<x)
    available=fulla;S=0
    if order is None:order=range(a)
    for x in order:
        if available>>x&1:
            S|=1<<x;available&=~(conflicts[x]|(1<<x))
    b0=[e for e in es if not e&S];U=0
    for e in b0:U|=e
    W=fulla^(S|U)
    def expand(M):return sum(start[x] for x in bits(M))
    def reps(M):return sum(one(start[x]) for x in bits(M))
    J1=expand(S|W)^reps((L&S)|W)
    J1|=sum(1<<(a_orig+y) for y,e in enumerate(es) if not e&S)
    assert costs(adj,J1)[1:]==(W.bit_count()+(L&S).bit_count(),0)
    def sat(P):
        R=reps(P)
        J=((1<<a_orig)-1)^R
        J|=sum(1<<(a_orig+y) for y in range(len(es)) if adj[a_orig+y]&~R==0)
        return J
    P2=S|U
    P3=S|(L&~S)|rank2(a,[e for e in b0 if not e&L])
    J2,J3=sat(P2),sat(P3)
    v1=(costs(adj,J1)[0]+1)//2;v2=(costs(adj,J2)[0]+1)//2;v3=(costs(adj,J3)[0]+1)//2
    assert v2<=P2.bit_count() and v3<=P3.bit_count()
    assert min(v1,v2,v3)<=(2*a+len(es)+L.bit_count()-(S&~L).bit_count())//6
    if all(e.bit_count()>=3 for e in es):
        us=list(bits(U));ix={x:k for k,x in enumerate(us)}
        P4=S|sum(1<<us[x] for x in bits(rank3(len(us),[sum(1<<ix[x] for x in bits(e)) for e in b0])))
        J4=sat(P4)
        assert min(v1,(costs(adj,J4)[0]+1)//2)<=(a+len(es))//5
    return True

def main():
    atlas=0;random_count=0
    for G in nx.graph_atlas_g():
        if len(G)<4 or min(dict(G.degree()).values())<3:continue
        adj=nxadj(G);general_construct(adj,max_indep(adj));atlas+=1
    rng=random.Random(80122026)
    for n in range(6,23):
        for k in range(120):
            p=rng.choice([.2,.3,.4,.5,.65,.8])
            G=nx.fast_gnp_random_graph(n,p,seed=rng.randrange(1<<32))
            for x in range(n):
                while G.degree(x)<3:
                    y=rng.choice([v for v in range(n) if v!=x and not G.has_edge(x,v)])
                    G.add_edge(x,y)
            adj=nxadj(G);general_construct(adj,max_indep(adj));random_count+=1
    rng=random.Random(80122027)
    mixed=rankthree=bip=0
    for k in range(6000):
        a=rng.randrange(1,13);b=rng.randrange(3,19)
        weights=[rng.randrange(1,6) for i in range(a)]
        es=[rng.randrange(1,1<<a) for j in range(b)]
        order=list(range(a));rng.shuffle(order)
        if mixed_construct(a,es,weights,order):mixed+=1
        if a>=3:
            es2=[sum(1<<x for x in rng.sample(range(a),rng.randrange(3,a+1))) for j in range(b)]
            if mixed_construct(a,es2,[1]*a,order):bip+=1
            rank3(a,es2);rankthree+=1
    print("PASS",atlas,random_count,mixed,bip,rankthree)
if __name__=="__main__":main()

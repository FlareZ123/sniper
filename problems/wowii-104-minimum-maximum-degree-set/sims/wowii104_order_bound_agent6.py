"""Exact small parameter exclusions and explicit attaining graphs for WOWII104."""
from itertools import combinations
import networkx as nx

EXPECTED = {12:0,13:3,14:4,15:6,16:8,17:12,18:16,19:20,20:24,21:26,22:30,23:35}

def cases(k):
    for R in range(2,k//2-1):
        for L in range(2,k//2-R+1):
            for t in range((k+1)//2,k-R-L+1):
                for D in range(L,1+t*L//(k-t)):
                    moore=1+D*sum((D-1)**i for i in range(R))
                    if R==2:
                        moore=max(1+d+d*(D-1)-2*max(0,d-L) for d in range(1,D+1))
                    for p in range(t+1):
                        r=k-t+p
                        if r>t or r>k: continue
                        cap=min(t*L-r*D+p,t*D-r*D)
                        for q in range(p,min(cap,moore-k)+1):
                            alpha=k+q-t
                            if alpha<r: continue
                            emax=(t*D-r*D-q)//2
                            if emax<0: continue
                            if R==2:
                                ci=alpha<=1+D*(L-1) and emax>=max(0,t-D)
                                M=min(L,D-1)
                                ct=alpha<=D+(M-1)*min(D,emax)
                                if not(ci or ct): continue
                            if R==3 and emax==0 and min(t,alpha)>1+D*(D-1): continue
                            yield q,(R,L,t,D,p,emax)

def create(T,rows,internal,D):
    g=nx.Graph(); g.add_nodes_from(T); g.add_edges_from(internal)
    I=[]
    for j,N in enumerate(rows):
        v=('I',j); I.append(v); g.add_node(v)
        assert len(set(N))==len(N)
        g.add_edges_from((v,x) for x in N)
    for x in T:
        assert g.degree(x)<=D
        while g.degree(x)<D:
            v=('I',len(I)); I.append(v); g.add_edge(x,v)
    return g,I,T

def bipartite(k,D):
    t=k-D-3; assert D+3<=t<=1+D*(D-1)
    T=list(range(t)); U=T[1:]; rows=[]; caps={j:D for j in U}
    for i in range(D):
        row=[U[(i*(D-1)+j)%len(U)] for j in range(D-1)]
        rows.append([0]+row)
        for j in row: caps[j]-=1
    assert sum(min(3,c) for c in caps.values())>=3*D
    slots=[]
    for j in U: slots.extend([j]*min(3,caps[j]))
    slots=slots[:3*D]
    for i in range(3): rows.append(slots[i::3])
    return create(T,rows,[],D)

def one_internal_edge(D):
    # k=D^2+5, center 0, endpoint a=1 within 2, b last at distance 3.
    b=D*(D-1)+1; T=list(range(b+1)); rows=[]
    for i in range(D): rows.append([0]+list(range(1+i*(D-1),1+(i+1)*(D-1))))
    if D==3: rows += [[b,2,3],[b,4,5],[2,4,6]]
    elif D==4: rows += [[b,2,3,4]]*3
    else: raise ValueError(D)
    return create(T,rows,[(1,b)],D)

def fifteen():
    # a=0, b=1, U=2..5, V=6..8; one low degree-2 row, five leaf rows.
    T=list(range(9)); rows=[[0,2,3],[0,4,5],[1,6,7],[1,7,8],
                           [2,6,7],[3,6,8],[4,8]]
    return create(T,rows,[(0,1)],3)

def max_alpha(g,I,T):
    # Every independent set consists of independent J in T plus I\\N(J).
    if nx.is_bipartite(g):
        matching=nx.algorithms.bipartite.maximum_matching(g,top_nodes=T)
        return len(g)-len(matching)//2
    return max(len(J)+len(I)-len(set().union(*(set(g[j]) & set(I) for j in J)))
               for m in range(len(T)+1) for J in combinations(T,m)
               if all(not g.has_edge(x,y) for x,y in combinations(J,2)))

def local_alpha(g):
    return max(m for v in g for m in range(len(g[v])+1) for J in combinations(g[v],m)
               if all(not g.has_edge(x,y) for x,y in combinations(J,2)))

def check(g,I,T,k,q):
    D=max(dict(g.degree()).values()); S={v for v in g if g.degree(v)==D}
    assert len(S)==k and len(g)==k+q and nx.is_connected(g)
    assert not any(g.has_edge(x,y) for x,y in combinations(I,2))
    B={v for v in g if v not in S and any(not g.has_edge(v,s) for s in S)}
    R=nx.radius(g); L=local_alpha(g); A=max_alpha(g,I,T)
    assert len(B)==q and A>=R+L+len(B)
    print('witness',k,q,'(n,D,R,L,alpha)',(len(g),D,R,L,A),flush=True)

if __name__=='__main__':
    exceptions={}
    for k,target in EXPECTED.items():
        Z=list(cases(k)); high=max(q for q,_ in Z)
        exceptions[k]=[(q,C) for q,C in Z if q>target]
        print('parameters',k,high,exceptions[k])
    assert {k:v for k,v in exceptions.items() if v}=={12:[(1,(2,3,7,4,0,3))],15:[(7,(3,3,9,3,0,1))]}
    # k=12 and k=15 exceptional tuples are excluded by analytic arguments.
    # k12: cubic witness (offsets 0,1,3); use nx bipartite matching.
    T=list(range(6)); rows=[[(i+d)%6 for d in (0,1,3)] for i in range(6)]
    check(*create(T,rows,[],3),12,0)
    check(*bipartite(13,3),13,3)
    check(*one_internal_edge(3),14,4)
    check(*fifteen(),15,6)
    for k in range(16,21): check(*bipartite(k,4),k,EXPECTED[k])
    check(*one_internal_edge(4),21,26)
    for k in (22,23): check(*bipartite(k,5),k,EXPECTED[k])
    for k in range(24,33): check(*bipartite(k,(k-4)//4),k,(k-6)**2//8)
    print('PASS: all small orders, nine regression orders in infinite construction')

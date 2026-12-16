"""Finite diagnostics for the six-layer weighted biclique-seed theorem.
The theorem is analytic; no finite search is used as a proof premise.
"""
from collections import defaultdict, deque
from itertools import combinations
from math import comb
from random import Random

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def weight(p,q,terms,red):
    return sum(c*(C(p-1,a-1)*C(q,b) if red else C(p,a)*C(q-1,b-1)) for a,b,c in terms)

def graph_from_aux(layers,edge_lists):
    # Auxiliary vertex is (layer number, local index). Original vertex is an edge.
    es=[[],[]]; incidence=defaultdict(lambda:[[],[]])
    for k,edges in enumerate(edge_lists):
        c=k%2  # 0 red, 1 blue
        for i,j in edges:
            u,v=(k,i),((k+1)%6,j)
            z=len(es[c]);es[c].append((u,v))
            incidence[u][c].append(z);incidence[v][c].append(z)
    adj=[set() for _ in es[0]]
    for R,B in incidence.values():
        for r in R:adj[r].update(B)
    return es,incidence,adj

def check_localization(layers,edge_lists,terms):
    es,inc,adj=graph_from_aux(layers,edge_lists)
    degree=[[0]*len(es[c]) for c in (0,1)];nt=0
    for a,b,c in terms:
        for A in combinations(range(len(es[0])),a):
            common=set.intersection(*(adj[r] for r in A))
            for B in combinations(sorted(common),b):
                ends=set(es[0][A[0]])
                for r in A:ends.intersection_update(es[0][r])
                for z in B:ends.intersection_update(es[1][z])
                assert len(ends)==1, (a,b,A,B,ends)
                nt+=1
                for r in A:degree[0][r]+=c
                for z in B:degree[1][z]+=c
    for side in (0,1):
        for i,(u,v) in enumerate(es[side]):
            x=sum(weight(len(inc[w][0]),len(inc[w][1]),terms,side==0) for w in (u,v))
            assert x==degree[side][i],(side,i,x,degree[side][i])
    return len(es[0])+len(es[1]),nt

def ramp(row,t,delta_num=1,delta_den=10):
    m=len(row);E=sum(row);g=max(1,(delta_num*m)//(100*delta_den*t))
    # In the theorem g=floor(delta*m/(100*t)); for a small test use max(1,..).
    base,rem=divmod(E-g*t*(t-1)//2,t)
    return [base+g*j+(j>=t-rem) for j in range(t)]

def realize(row,col):
    # Integral max flow, using augmenting paths (small diagnostics only).
    m,t=len(row),len(col);s=m+t;z=s+1;n=z+1
    cap=[{} for _ in range(n)]
    def add(u,v,x):cap[u][v]=x;cap[v][u]=0
    for i,r in enumerate(row):
        add(s,i,r)
        for j in range(t):add(i,m+j,1)
    for j,c in enumerate(col):add(m+j,z,c)
    total=0
    while True:
        parent={s:-1};q=deque([s])
        while q and z not in parent:
            u=q.popleft()
            for v,w in cap[u].items():
                if w and v not in parent:parent[v]=u;q.append(v)
        if z not in parent:break
        v=z;flow=10**30
        while v!=s:u=parent[v];flow=min(flow,cap[u][v]);v=u
        v=z
        while v!=s:u=parent[v];cap[u][v]-=flow;cap[v][u]+=flow;v=u
        total+=flow
    assert total==sum(row)==sum(col)
    E=[(i,j) for i in range(m) for j in range(t) if cap[m+j][i]==1]
    rr=[0]*m;cc=[0]*t
    for i,j in E:rr[i]+=1;cc[j]+=1
    assert rr==row and cc==col
    return E

def direct_gale(row,col):
    assert sum(row)==sum(col)
    c=sorted(col,reverse=True);p=0
    for k in range(1,len(col)+1):
        p+=c[k-1];assert p<=sum(min(x,k) for x in row)

rng=Random(17059);vertices=copies=0
for k in range(50):
    layers=[rng.randint(2,4) for _ in range(6)]
    edge_lists=[[(i,j) for i in range(layers[s]) for j in range(layers[(s+1)%6]) if rng.random()<.85] for s in range(6)]
    v,c=check_localization(layers,edge_lists,[(2,2,1),(2,3,3),(3,2,7),(3,3,2)])
    vertices+=v;copies+=c
print('PASS literal localization and weighted incidence',vertices,'vertices',copies,'selections')
# A deliberately alternating cycle violates localization.
# Directly evaluate the four auxiliary edges of an alternating 4-cycle.
reds=[(0,1),(2,3)];blues=[(1,2),(3,0)]
assert all(set(e)&set(f) for e in reds for f in blues)
assert not set.intersection(*(set(e) for e in reds+blues))
print('PASS alternating-cycle negative control')
# Exact degree realization and ramp diagnostics. For these small cases use q-like
# densities; analytic theorem proves graphicality also for its smaller p density.
for t in (10,15,20):
    m=7*t
    row=[rng.randint((3*t+4)//5,7*t//10) for _ in range(m)]
    col=ramp(row,t)
    direct_gale(row,col);assert all(x<y for x,y in zip(col,col[1:]));realize(row,col)
print('PASS three exact integral flow realizations')
# Test simultaneous injective grid selection, both pure and mixed occupancies.
for terms in [[(2,2,1)],[(2,3,1)],[(2,3,3),(3,2,7)],[(2,4,2),(3,3,1),(4,2,5)]]:
    seen=[set(),set()];selected=[]
    for p in range(30,70):
        for q in range(80,120):
            w=[weight(p,q,terms,True),weight(p,q,terms,False)]
            if any(w[k] in seen[k] for k in (0,1)):continue
            for k in (0,1):seen[k].add(w[k])
            selected.append((p,q))
    assert len(selected)>800
    print('grid',terms,'selected',len(selected),'of 1600')
print('PASS six-layer weighted seed component checks')

from itertools import combinations, product
import networkx as nx

def check(g, L, patterns):
    n=len(g); D=dict(nx.all_pairs_shortest_path_length(g)); Q=[[D[i][j]//L for j in range(n)] for i in range(n)]
    M=max(len(S) for k in range(1,n+1) for S in combinations(range(n),k) if all(Q[i][j]>=1 for i,j in combinations(S,2)))-1
    tested=eq=0
    for p in (3,4,5):
        if p>n: continue
        for S in combinations(range(n),p):
            mat=[[Q[i][j] for j in S] for i in S]
            for weights, C, pairproducts in patterns[p]:
                f=sum(w*mat[i][j] for i,j,w in pairproducts)
                tested+=1
                assert f<=M*C,(L,mat,weights,M,C,f)
                if M==0 or f!=M*C: continue
                eq+=1
                if p==3:
                    assert sum(mat[i][j] for i,j in combinations(range(3),2))==2*M
                    for i,j in combinations(range(3),2):
                        if weights[i]*weights[j]>min(weights[i]*weights[j] for i,j in combinations(range(3),2)):
                            assert mat[i][j]==M
                    continue
                a,b=next((i,j) for i,j in combinations(range(p),2) if mat[i][j]==M)
                xi=mat[a]
                assert all(mat[i][j]==abs(xi[i]-xi[j]) for i,j in combinations(range(p),2)),(L,mat,weights,M)
                assert len(set(xi))<=3
                levels=sorted(set(xi)); R=sum(weights)
                for z in levels[:-1]:
                    left=sum(weights[i] for i in range(p) if xi[i]<=z)
                    assert left*(R-left)==C
    return tested,eq

patterns={}
for p in (3,4,5):
    patterns[p]=[]
    for w in product((1,2),repeat=p):
        R=sum(w); C=max(sum(w[i] for i in range(p) if mask>>i&1)*(R-sum(w[i] for i in range(p) if mask>>i&1)) for mask in range(1<<p))
        patterns[p].append((w,C,[(i,j,w[i]*w[j]) for i,j in combinations(range(p),2)]))
nt=ne=ng=0
for g in nx.graph_atlas_g():
    if len(g)<3 or not nx.is_connected(g): continue
    for L in (2,3):
        t,e=check(g,L,patterns);nt+=t;ne+=e
    ng+=1
print('PASS connected graphs',ng,'weighted floor comparisons',nt,'positive-M equalities',ne)

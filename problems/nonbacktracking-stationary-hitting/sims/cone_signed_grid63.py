"""Exact signed-tile census for the prime-37 eigenvalue-one residue.

Pure standard-library integer arithmetic. See the accompanying proof for the
reduction to a connected support component and degree-3/4 tile incidence.
"""
from itertools import product, combinations
from functools import lru_cache
from collections import Counter

P=37

def null_basis(A,p):
    n=len(A[0]); M=[list(r) for r in A]; piv=[]; i=0
    for j in range(n):
        u=next((k for k in range(i,len(M)) if M[k][j]%p),None)
        if u is None:continue
        M[i],M[u]=M[u],M[i]
        v=pow(M[i][j]%p,-1,p);M[i]=[x*v%p for x in M[i]]
        for k in range(len(M)):
            if k!=i:
                v=M[k][j]%p;M[k]=[(x-v*y)%p for x,y in zip(M[k],M[i])]
        piv.append(j);i+=1
    basis=[]
    for j in range(n):
        if j in piv:continue
        x=[0]*n;x[j]=1
        for k,l in enumerate(piv):x[l]=-M[k][j]%p
        basis.append(x)
    return basis

def local_census():
    hits=Counter();total=0
    for n in range(1,6):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            total+=1;A=[[0]*n for _ in range(n)];es=[]
            for k,(i,j) in enumerate(edges):
                if mask>>k&1:A[i][j]=A[j][i]=1;es.append((i,j))
            basis=null_basis([[A[i][j]-(i==j) for j in range(n)] for i in range(n)]+[[1]*n],P)
            if not all(any(x[j] for x in basis) for j in range(n)):continue
            assert n==4 and len(es)==2 and len({v for e in es for v in e})==4
            assert len(basis)==1
            x=basis[0];assert set(x)=={1,P-1} and x.count(1)==2
            assert all(x[i]==x[j] for i,j in es)
            hits[n]+=1
    assert total==1099 and hits=={4:3}
    print('local support:',total,'labeled graphs,',dict(hits),'survivors (2K2)')

def sizes(n):
    return [tuple([3]*a+[4]*b) for b in range(n//4+1) for a in range(n//3+1) if 3*a+4*b==n]
@lru_cache(None)
def row_options(deg,cols):
    return tuple(x for x in product(*(range(0,3,2) if deg==c==4 else range(2) for c in cols)) if sum(x)==deg)

def matrices(rows,cols):
    def rec(k,rem,mat):
        if k==len(rows):
            if any(rem):return
            if any(cols[j]==cols[j+1] and tuple(r[j] for r in mat)<tuple(r[j+1] for r in mat) for j in range(len(cols)-1)):return
            yield tuple(mat);return
        for x in row_options(rows[k],cols):
            if k and rows[k]==rows[k-1] and x>mat[-1]:continue
            if any(a>b for a,b in zip(x,rem)):continue
            remain=tuple(a-b for a,b in zip(rem,x))
            if any(r>sum(2 if rows[l]==cols[j]==4 else 1 for l in range(k+1,len(rows))) for j,r in enumerate(remain)):continue
            yield from rec(k+1,remain,mat+[x])
    yield from rec(0,cols,[])

def tile_data(M,rows,cols):
    R=[[] for _ in rows];C=[[] for _ in cols];forced={};nv=0
    adj=[set() for _ in range(len(rows)+len(cols))]
    for i,r in enumerate(M):
        for j,k in enumerate(r):
            T=list(range(nv,nv+k));nv+=k;R[i].extend(T);C[j].extend(T)
            if k:adj[i].add(len(rows)+j);adj[len(rows)+j].add(i)
            if k==2:forced[T[0]]=T[1];forced[T[1]]=T[0]
    reach={0};todo=[0]
    while todo:
        v=todo.pop()
        for w in adj[v]-reach:reach.add(w);todo.append(w)
    if len(reach)!=len(adj):return
    return R,C,forced

def match4(T,forced):
    if len(T)==3:return [()]
    a,b,c,d=T
    return [m for m in [((a,b),(c,d)),((a,c),(b,d)),((a,d),(b,c))] if all((u not in forced or forced[u]==v) and (v not in forced or forced[v]==u) for u,v in m)]

def structures(M,rows,cols):
    res=tile_data(M,rows,cols)
    if res is None:return
    R,C,forced=res;n=sum(rows)
    for opp in product(*(match4(T,forced) for T in R+C)):
        X=[[0]*n for _ in range(n)];F=[set() for _ in range(n)];matched={};valid=True
        for T,op,sign in zip(R+C,opp,[1]*len(R)+[-1]*len(C)):
            opposites={tuple(sorted(e)) for e in op}
            for a,b in op:
                if (a in matched and matched[a]!=b) or (b in matched and matched[b]!=a):valid=False;break
                matched[a]=b;matched[b]=a
            if not valid:break
            for a,b in combinations(T,2):
                F[a].add(b);F[b].add(a)
                if (a,b) not in opposites:
                    if X[a][b]!=0:valid=False;break
                    X[a][b]=X[b][a]=sign
            if not valid:break
        if not valid:continue
        assert all(r.count(1)==r.count(-1)==2 for r in X)
        assert all(len(F[v])==4+(v in matched) for v in range(n))
        yield X,F,matched,opp

def free_matchings(X,F,matched):
    n=len(X);r=[tuple(X[v][j]-sum(X[w][j] for w in F[v]) for j in range(n)) for v in range(n)]
    if any(any(r[v]) for v in matched):return
    free=[v for v in range(n) if v not in matched]
    outside=[v for v in free if not any(r[v])];inter=[v for v in free if any(r[v])]
    cand={v:[w for w in inter if w!=v and w not in F[v] and
             not any(X[u][v]*X[u][w]==-1 for u in range(n)) and
             r[v]==tuple(X[w]) and r[w]==tuple(X[v])] for v in inter}
    if any(not c for c in cand.values()):return
    def rec(left,edges):
        if not left:yield tuple(edges);return
        v=min(left)
        for w in cand[v]:
            if w in left:yield from rec(left-{v,w},edges+[(v,w)])
    for es in rec(set(inter),[]):yield outside,es

def component_census():
    good=[];counts=[]
    for n in range(5,19):
        ct=Counter()
        for rows in sizes(n):
            for cols in sizes(n):
                if rows>cols:continue
                for M in matrices(rows,cols):
                    ct['matrix']+=1
                    for X,F,matched,opp in structures(M,rows,cols):
                        ct['structure']+=1
                        for outside,es in free_matchings(X,F,matched):
                            ct['internal']+=1
                            good.append((n,rows,cols,M,opp,tuple(outside),es))
        counts.append((n,ct['matrix'],ct['structure'],ct['internal']))
    expected=[(5,0,0,0),(6,0,0,0),(7,0,0,0),(8,1,1,1),(9,1,1,1),(10,1,1,0),(11,0,0,0),(12,3,29,1),(13,1,1,0),(14,2,2,0),(15,6,32,0),(16,24,47,0),(17,15,14,0),(18,40,298,0)]
    assert counts==expected,counts
    assert [g[0] for g in good]==[8,9,12]
    print('component counts (n, matrices, structures, internal completions):',counts)
    for g in good:print('completion:',g)
    possible=[g for g in good if g[0]==18 or g[-2]]
    assert len(possible)==1
    g=possible[0];assert g[0]==9 and g[3]==((1,1,1),)*3 and len(g[-2])==9
    return g

def grid_parity():
    n=0
    for f in product(range(2),repeat=9):
        r=[sum(f[3*i+j] for j in range(3)) for i in range(3)]
        c=[sum(f[3*i+j] for i in range(3)) for j in range(3)]
        if any(f[3*i+j] and r[i]!=c[j] for i,j in product(range(3),repeat=2)):continue
        assert sum((r[i]-c[j])**2 for i,j in product(range(3),repeat=2))%4==0
        n+=1
    assert n==59,n
    print('balanced grid subsets:',n,'all squared norms divisible by 4; 9*34=306 is not')

if __name__=='__main__':
    local_census();component_census();grid_parity()

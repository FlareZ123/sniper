from itertools import combinations
from random import Random

rng=Random(20261204)

def threshold(adj):
    m=(1<<len(adj))-1
    while m:
        for i in range(len(adj)):
            if m>>i&1 and adj[i]&m in (0,m^(1<<i)):
                m^=1<<i; break
        else: return False
    return True

def split(adj):
    n=len(adj); d=[a.bit_count() for a in adj]
    for t in range(n+1):
        c=sum(1<<i for i in range(n) if d[i]>=t)
        z=((1<<n)-1)^c
        if all((adj[i]&c)==(c^(1<<i)) if c>>i&1 else (adj[i]&z)==0 for i in range(n)):
            return c,t
    raise AssertionError('no canonical split')

def graph_cycles(adj):
    n=len(adj)
    for k in range(5,n+1):
        for S in combinations(range(n),k):
            mask=sum(1<<i for i in S)
            if all((adj[i]&mask).bit_count()==2 for i in S):
                seen=0; todo=1<<S[0]
                while todo:
                    x=todo&-todo; todo^=x
                    if seen&x: continue
                    seen|=x; todo|=adj[x.bit_length()-1]&mask&~seen
                if seen==mask: return True
    return False

def inspect(n,E):
    C=[]; T=[]
    for v in range(n):
        V=[u for u in range(n) if u!=v]; A=[0]*(n-1)
        for i,j in combinations(range(n-1),2):
            if tuple(sorted((v,V[i],V[j]))) in E:
                A[i]|=1<<j; A[j]|=1<<i
        if not threshold(A): return False
        c,t=split(A); C.append(sum(1<<u for i,u in enumerate(V) if c>>i&1)); T.append(t)
    G=[0]*n
    for u,v in combinations(range(n),2):
        uv=bool(C[u]>>v&1); vu=bool(C[v]>>u&1)
        if uv and not vu: assert T[u]<T[v]
        if vu and not uv: assert T[v]<T[u]
        if uv or vu: G[u]|=1<<v; G[v]|=1<<u
    assert not graph_cycles(G)
    assert not graph_cycles([((1<<n)-1)^(1<<i)^g for i,g in enumerate(G)])
    for u,v,w in combinations(range(n),3):
        count=(G[u]>>v&1)+(G[u]>>w&1)+(G[v]>>w&1)
        if count==0: assert (u,v,w) not in E
        if count==3: assert (u,v,w) in E
    return True

def exhaustive(n):
    V=list(combinations(range(n),3)); count=0
    # Enumerate only assignments that never create an alternating rectangle.
    I={e:i for i,e in enumerate(V)}; clauses=[]
    for a in range(n):
        for x,y,z,w in combinations([u for u in range(n) if u!=a],4):
            mat=[[(x,y),(z,w)],[(x,z),(y,w)],[(x,w),(y,z)]]
            mat=[[I[tuple(sorted((a,*e)))] for e in p] for p in mat]
            for i,j in combinations(range(3),2):
                for bit in (0,1): clauses.append(tuple([(p,bit) for p in mat[i]]+[(p,1-bit) for p in mat[j]]))
    by=[[] for _ in V]
    for cl in clauses: by[max(x for x,b in cl)].append(cl)
    A=[0]*len(V)
    def dfs(i):
        nonlocal count
        if i==len(V):
            assert inspect(n,{e for j,e in enumerate(V) if A[j]}); count+=1; return
        for b in (0,1):
            A[i]=b
            if not any(all(A[x]==y for x,y in cl) for cl in by[i]): dfs(i+1)
    dfs(0); return count

if __name__=='__main__':
    for n in range(3,7): print('exhaustive valid 3-graphs',n,exhaustive(n),flush=True)
    # Valid 3-graphs on larger sets: mutate threshold-link instances, retain valid states.
    checks=0
    for n in range(7,11):
        V=list(combinations(range(n),3)); E=set()
        for j in range(3000):
            e=rng.choice(V); E.symmetric_difference_update({e})
            if inspect(n,E): checks+=1
            else: E.symmetric_difference_update({e})
            if j%700==699: E=set(V)-E
    print('larger accepted mutations:',checks,flush=True)
    print('PASS',flush=True)

from itertools import combinations, product

def components(n,edges):
    p=list(range(n))
    def find(x):
        while x!=p[x]:
            p[x]=p[p[x]];x=p[x]
        return x
    for u,v in edges:
        a,b=find(u),find(v);p[a]=b
    return [find(i) for i in range(n)]

def blocks(M,r,cross):
    es=list(product(range(M),range(M,2*M))) if cross else list(combinations(range(M),2))
    n=2*M if cross else M
    if n*r%2:return []
    out=[]
    for E in combinations(es,n*r//2):
        d=[0]*n
        for u,v in E:d[u]+=1;d[v]+=1
        if d==[r]*n:out.append(E)
    return out

def aux(q,r,M,ns,F):
    old=[i*M+j for i in range(q) for j in range(ns[i])]
    comp=components(q*M,F)
    roots={comp[v] for v in old}
    nodes={('c',a):j for j,a in enumerate(sorted(roots))}
    nn=len(nodes)
    for i in range(q):
        if ns[i]<M:nodes['n',i]=nn;nn+=1
    deg={v:[0]*q for v in old}
    eij=[[0]*q for _ in range(q)]
    for u,v in F:
        deg[u][v//M]+=1;deg[v][u//M]+=1
        eij[u//M][v//M]+=1;eij[v//M][u//M]+=1
    E=[]
    for v in old:
        for j,d in enumerate(deg[v]):
            assert 0<=d<=r
            if d<r:E.append((nodes['c',comp[v]],nodes['n',j]))
    for i in range(q):
        for j in range(i+1,q):
            if r*(M-ns[i]-ns[j])+eij[i][j]>0:
                E.append((nodes['n',i],nodes['n',j]))
    return len(set(components(nn,E)))

def run(q,r,M):
    B=[]
    for i in range(q):
        for j in range(i,q):
            if i==j:
                B.append([tuple((i*M+u,i*M+v) for u,v in E) for E in blocks(M,r,False)])
            else:
                B.append([tuple((i*M+u,j*M+v-M) for u,v in E) for E in blocks(M,r,True)])
    ns0=list(product(range(M+1),repeat=q))
    oldsets=[{i*M+j for i in range(q) for j in range(ns[i])} for ns in ns0]
    mins={};nh=0
    for bs in product(*B):
        E=tuple(sorted(e for block in bs for e in block))
        k=len(set(components(q*M,E)));nh+=1
        for ns,old in zip(ns0,oldsets):
            F=tuple(e for e in E if e[0] in old and e[1] in old)
            key=ns,F
            if k<mins.get(key,q*M+1):mins[key]=k
    for (ns,F),k in mins.items():
        a=aux(q,r,M,ns,F)
        assert a==k,(q,r,M,ns,F,a,k)
    print(q,r,M,nh,len(mins),'PASS',flush=True)

if __name__=='__main__':
    for q,r,M in [(2,1,2),(2,1,4),(2,2,3),(2,2,4),(2,3,4),(3,1,2),(3,2,3),(4,1,2)]:
        run(q,r,M)

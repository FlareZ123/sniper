"""Exact finite regression for corank-two subdivision classification.
Pure Python; compares all support subsets up to cap with literal cographic
deletion and endpoint-rank tests, plus independent PSD closure exchange.
"""
from itertools import combinations, product
from random import Random

def graph(sizes):
    q=len(sizes)
    cls=[i for i,s in enumerate(sizes) for _ in range(s)]
    def adj(i,j):
        if i==j:return True
        if q==4:return (i-j)%4!=2
        return not (i//2==j//2 and min(i,j)%2==0 and abs(i-j)==1)
    E=[(u,v) for u,v in combinations(range(len(cls)),2) if adj(cls[u],cls[v])]
    return cls,E,adj

def starforest(edges):
    deg={}
    for u,v in edges:
        deg[u]=deg.get(u,0)+1;deg[v]=deg.get(v,0)+1
    return all(deg[u]==1 or deg[v]==1 for u,v in edges)

def predicted(sizes,cls,edges,adj):
    q=len(sizes)
    if q==3:
        for i in range(2):
            B=[(u,v) for u,v in edges if cls[u] in (i,2) and cls[v] in (i,2)]
            if sizes[i]+1>=4 and not starforest(B):return False
        return True
    for i in range(q):
        B=[(u,v) for u,v in edges if cls[u]==cls[v]==i]
        if B and (any(sizes[j]>=2 and adj(i,j) for j in range(q) if j!=i) or not starforest(B)):
            return False
    cross=[(u,v) for u,v in edges if cls[u]!=cls[v]]
    if q>=5:return not cross
    inside={u for e in edges if cls[e[0]]==cls[e[1]] for u in e}
    if any(u in inside or v in inside for u,v in cross):return False
    partners=[set() for _ in sizes];counts={}
    for u,v in cross:
        i,j=cls[u],cls[v]
        partners[i].add(j);partners[j].add(i)
        counts[i,j]=counts.get((i,j),0)+1
    return all(s<2 or len(partners[i])<=1 for i,s in enumerate(sizes)) and all(
        k<=1 or sizes[i]==1 or sizes[j]==1 for (i,j),k in counts.items())

def comps(A,edges):
    adj={}
    for u,v in edges:
        adj[u]=adj.get(u,0)|(1<<v);adj[v]=adj.get(v,0)|(1<<u)
    c=0
    while A:
        todo=A&-A;A^=todo;c+=1
        while todo:
            b=todo&-todo;todo^=b
            more=adj.get(b.bit_length()-1,0)&A
            todo|=more;A^=more
    return c

def submasks(x):
    m=x
    while m:
        yield m
        m=(m-1)&x

def prepare(sizes):
    cls,E,adj=graph(sizes);n=len(cls);q=len(sizes)
    cm=[sum(1<<u for u,c in enumerate(cls) if c==i) for i in range(q)]
    def rank(A):return min(2,sum(bool(A&m) for m in cm))
    forts=[]
    for A in range(1,1<<n):
        cnt=[(A&m).bit_count() for m in cm]
        if sum(x>0 for x in cnt)<3 and 1 in cnt:continue
        ee=[e for e in E if A>>e[0]&1 and A>>e[1]&1]
        forts.append((A,ee,comps(A,ee),rank(A)))
    return cls,E,adj,rank,forts

def literal(sizes,prepared,F):
    cls,E,adj,rank,forts=prepared
    for A,ee,c,r in forts:
        local=[e for e in F if A>>e[0]&1 and A>>e[1]&1]
        if not local:continue
        for mask in submasks((1<<len(local))-1):
            J=[e for i,e in enumerate(local) if mask>>i&1]
            vs=0
            for u,v in J:vs|=(1<<u)|(1<<v)
            C=comps(A,[e for e in ee if e not in J])==c
            D=rank(A&~vs)+vs.bit_count()-r>=len(J)+1
            # This tests the new one-sided criterion. For the other direction,
            # direct D-independence of a cographic dependent J is checked.
            if C and not D:return False
            if not C and D:
                indep=True
                for m in submasks(mask):
                    U=0
                    for i,(u,v) in enumerate(local):
                        if m>>i&1:U|=(1<<u)|(1<<v)
                    if rank(A&~U)+U.bit_count()-r<m.bit_count()+1:
                        indep=False;break
                assert not indep,("bond",sizes,F,A,J)
    return True

def exchange(n,E):
    adj=[0]*n
    for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
    full=(1<<n)-1
    def close(S):
        while True:
            W=full^S;added=0
            while W:
                C=W&-W;todo=C;W^=C
                while todo:
                    b=todo&-todo;todo^=b
                    add=adj[b.bit_length()-1]&W
                    W^=add;todo|=add;C|=add
                for u in range(n):
                    if S>>u&1:
                        x=adj[u]&C
                        if x and x&(x-1)==0:added|=x
            if not added:return S
            S|=added
    cl=[close(s) for s in range(1<<n)]
    for s,c in enumerate(cl):
        if c!=s:continue
        for x in range(n):
            if s>>x&1:continue
            for y in range(n):
                if not(s>>y&1) and cl[s|1<<x]>>y&1 and not(cl[s|1<<y]>>x&1):
                    return False
    return True

def subdiv(n,E,F):
    new=[]
    for e in E:
        if e not in F:new.append(e)
        else:
            u,v=e;new.extend([(u,n),(v,n)]);n+=1
    return n,new

def main():
    rng=Random(1689);cases=0;direct=0
    sizes_list=[(1,1,1),(2,2,1),(3,2,1),(4,1,1),
                (1,1,1,1),(2,1,1,1),(2,2,1,1),(2,1,2,1),
                (2,2,2,1),(2,2,2,2),(3,1,1,1),(3,1,3,1),
                (4,1,1,1),(3,2,1,1),(3,2,2,1),
                (1,1,1,1,1),(2,1,1,1,1),(2,2,1,1,1),
                (2,1,2,1,1),(3,1,1,1,1),(3,2,1,1,1),
                (1,1,1,1,1,1),(2,2,1,1,1,1),(2,1,2,1,1,1)]
    for sizes in sizes_list:
        P=prepare(sizes);cls,E,adj,_,_=P
        for k in range(min(3,len(E))+1):
            for F in combinations(E,k):
                p=predicted(sizes,cls,F,adj);a=literal(sizes,P,F)
                assert a==p,(sizes,F,p,a)
                cases+=1
        for k in range(50):
            F=tuple(rng.sample(E,rng.randrange(min(8,len(E))+1)))
            p=predicted(sizes,cls,F,adj);a=literal(sizes,P,F)
            assert a==p,(sizes,F,p,a)
            cases+=1
        for _ in range(6):
            F=tuple(rng.sample(E,rng.randrange(min(4,len(E))+1)))
            p=predicted(sizes,cls,F,adj)
            n,H=subdiv(len(cls),E,F)
            assert exchange(n,H)==p,(sizes,F,p)
            direct+=1
    print("PASS",cases,"support classifications;",direct,"literal closure exchanges")
if __name__=="__main__":main()

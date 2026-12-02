from itertools import permutations
from random import Random
from positive_subdivision_agent11 import cycles
P=1009

def tensor(t,r):
    z=[1]
    for a in t:z=[v*pow(a,j,P)%P for v in z for j in range(r)]
    return z

def representatives(F,r):
    piv={};R=[]
    for t in F:
        v=tensor(t,r)
        for i in sorted(piv):
            if v[i]:
                k=v[i];v=[(a-k*b)%P for a,b in zip(v,piv[i])]
        if any(v):
            i=next(i for i,a in enumerate(v) if a);k=pow(v[i],-1,P);piv[i]=[a*k%P for a in v];R.append(t)
    return R

def path_families(A,E):
    K=len(A);out={v:[] for L in A for v in L}
    for u,v in E:out[u].append(v)
    F={(u,v):[] for u,v in permutations(A[0],2)}
    for u in A[0]:
        def dfs(a,t):
            if len(t)==K-1:
                for v in out[a]:
                    if v!=u:F[u,v].append(tuple(t))
            else:
                for b in out[a]:dfs(b,t+[b])
        dfs(u,[])
    return F

def long_from_families(A,F):
    r=len(A[0]);K=len(A)
    for k in range(2,r+1):
        for J in permutations(A[0],k):
            if J[0]!=min(J):continue
            pair=list(zip(J,J[1:]+J[:1]))
            def dfs(i,used):
                if i==k:return True
                for t in F[pair[i]]:
                    if not set(t)&used and dfs(i+1,used|set(t)):return True
                return False
            if dfs(0,set()):return True
    return False

def run():
    rng=Random(11);graphs=queries=0;maxrep={};maxorig={};complete=0
    for K,r,iters in [(4,2,400),(4,3,250),(3,4,200),(5,2,100),(3,3,150)]:
        for it in range(iters):
            sizes=[r]+[rng.randint(r,r+3) for _ in range(K-1)];A=[];n=0
            for s in sizes:A.append(list(range(n,n+s)));n+=s
            p=rng.random();E=[(u,v) for i in range(K) for u in A[i] for v in A[(i+1)%K] if rng.random()<p]
            F=path_families(A,E);R={uv:representatives(f,r) for uv,f in F.items()}
            assert all(len(R[uv])<=r**(K-1) for uv in F)
            key=(K,r);maxrep[key]=max(maxrep.get(key,0),max(map(len,R.values())));maxorig[key]=max(maxorig.get(key,0),max(map(len,F.values())))
            for uv,f in F.items():
                for _ in range(8):
                    Q=set().union(*(rng.sample(L,rng.randrange(r)) for L in A[1:]))
                    assert any(not set(t)&Q for t in f)==any(not set(t)&Q for t in R[uv]);queries+=1
            if it<20 and n<=18:
                a=any(len(c)>K for c in cycles(n,E));b=long_from_families(A,R);assert a==b;complete+=1
            else:assert long_from_families(A,F)==long_from_families(A,R)
            graphs+=1
    print('PASS',graphs,'rings,',queries,'avoidance queries,',complete,'independent full cycle comparisons')
    print('max path family / basis:',[(k,maxorig[k],maxrep[k]) for k in sorted(maxrep)])
if __name__=='__main__':run()

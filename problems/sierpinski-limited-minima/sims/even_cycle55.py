from itertools import product
from collections import defaultdict

def edges(m,n):
    for h in range(n):
        for w in product(range(m), repeat=h):
            for i in range(m):
                j=(i+1)%m
                yield w+(i,)+(j,)*(n-h-1), w+(j,)+(i,)*(n-h-1)

def selected_pattern(m,i,p,t,clean,other=1):
    s=1 if (p-i)%m==1 else -1
    assert (p-i)%m in (1,m-1)
    if clean or t==1:
        start=-1 if clean or other==1 else 0
        run=[t]*4+[1-t]*2+([t]*2+[1-t]*2)*((m-6)//4)
    else:
        start=0
        run=[0]*3+[1]*3+([0]*2+[1]*2)*((m-6)//4)
    assert len(run)==m
    return {(i+s*(start+j))%m for j,v in enumerate(run) if v}

def construct(m,n,k=1):
    if (k==2 and m%3==0) or (k==1 and m%4==0):
        q=3 if k==2 else 4
        co=[0]*n; co[-1]=1; total=1
        for h in range(n-2,-1,-1): co[h]=total%q;total+=co[h]
        return {w for w in product(range(m),repeat=n) if sum(a*b for a,b in zip(w,co))%q < (1 if k==2 else 2)}
    assert k==1 and m%4==2 and m>=6 and n>=2
    active=defaultdict(dict)
    if n>=3:
        for u,v in edges(m,n-2):
            h=next(h for h in range(n-2) if u[h]!=v[h])
            a=v[h]; b=u[h]
            assert a not in active[u] and b not in active[v]
            active[u][a]=1;active[v][b]=0
    D=set()
    for g in product(range(m),repeat=n-2):
        A=active[g]; clean=set(A)
        if not A: phase=0
        else:
            i=g[-1];l=(i-1)%m;r=(i+1)%m
            assert set(A) in ({l,r},{l,i,r}) and A[l]!=A[r]
            if i in A: p=l if A[l]!=A[i] else r
            else: p=l if A[l]==0 else r
            phase=(i if (p-i)%m==1 else p)%2
        mate={}
        for j in range(phase,m+phase,2):
            x=j%m;y=(j+1)%m;mate[x]=y;mate[y]=x
        t=dict(A)
        for j in range(m):
            p=mate[j]
            if j in t:
                if p in t:assert t[j]!=t[p]
                else:t[p]=1-t[j]
        for j in clean:
            if t[j]!=0:continue
            u=(j-1)%m if mate[j]==(j+1)%m else (j+1)%m
            if u in clean:assert t[u]==0
            else:
                if u in t:assert t[u]==1
                else:t[u]=1;t[mate[u]]=0
        for j in range(m):
            if j not in t:t[j]=1;t[mate[j]]=0
        for j in range(m):
            p=mate[j];u=(j-1)%m if p==(j+1)%m else (j+1)%m
            other=0 if u in clean and t[u]==0 else 1
            D.update(g+(j,x) for x in selected_pattern(m,j,p,t[j],j in clean,other))
    return D

def verify(m,n,k,D):
    V=set(product(range(m),repeat=n));nbr={w:set() for w in V}
    for u,v in edges(m,n):
        assert u in V and v in V
        nbr[u].add(v);nbr[v].add(u)
    for w in V:
        assert (len(nbr[w]-D)<=k if w in D else bool(nbr[w]&D)),(m,n,k,w)
    if k==1 and m%4==2:
        target=((m+1)*m**(n-1))//2 - m*(m**(n-2)-1)//(m-1)
    else: target=m**n//(3 if k==2 else 2)
    assert len(D)==target,(m,n,k,len(D),target)
    return len(V),len(D)

if __name__=='__main__':
    for m in (4,6,8,10,12,14,18,22):
        for n in range(2,5):
            if m**n>300000:continue
            print(m,n,1,verify(m,n,1,construct(m,n)),flush=True)
    for m in (3,6,9,12,15):
        for n in range(1,5):print(m,n,2,verify(m,n,2,construct(m,n,2)),flush=True)

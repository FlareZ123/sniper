# Independent B8 exact recursive certificate for Celoria graph dissimilarity.
from collections import Counter
from itertools import combinations

F1=((0,1),(0,8),(1,2),(1,6),(2,3),(2,5),(3,4),(6,7),(8,9),(8,12),(9,10),(10,11))
F2=((0,1),(0,6),(0,12),(1,2),(2,3),(2,5),(3,4),(6,7),(6,10),(7,8),(8,9),(10,11))

def plus(*args):
    p=Counter()
    for a in args:p.update(a)
    return p

def shift(p,k):
    return Counter({tuple(a+b for a,b in zip(m,k)):v for m,v in p.items()})

def mul(p,q):
    out=Counter()
    for a,x in p.items():
        for b,y in q.items():out[tuple(u+v for u,v in zip(a,b))]+=x*y
    return out

def tree_profiles(edges,n=13):
    N=[set() for _ in range(n)]
    for a,b in edges:N[a].add(b);N[b].add(a)
    d=list(map(len,N))
    visited=set()
    def poly(v,parent):
        assert v not in visited
        visited.add(v)
        white=Counter({(0,0,0):1});black=Counter({(1,0,0):1})
        for w in N[v]-{parent}:
            q0,q1=poly(w,v)
            white=mul(white,plus(shift(q0,(0,0,1)),q1))
            black=mul(black,plus(q0,shift(q1,(0,1,0))))
        return white,black
    p=plus(*poly(0,-1));assert len(visited)==n and len(edges)==n-1
    assert sum(p.values())==2**n
    stars=Counter();undom=Counter()
    for v in range(n):
        for s in range(1,d[v]+1):
            for L in combinations(N[v],s):
                j=s+1; a=s;b=n-1+a-d[v]-sum(d[u] for u in L)
                if s!=1 or v<L[0]:stars[(j,a,b)]+=1
                if s>=2:
                    j=s;a=0;b=n-1-sum(d[u] for u in L)
                    undom[(j,a,b)]+=1
    joint=Counter()
    def add(j,a,b,c,u,count):
        if count==0:return
        assert count>0
        w=n-j;e=j*(j-1)//2-a;f=w*(w-1)//2-b;x=j*w-(n-1-a-b)
        r=(j,c,e-j+c,u,x-w+u,f)
        assert min(r)>=0
        joint[r]+=count
    for (j,a,b),count in p.items():
        if j==0:add(j,a,b,0,n,count)
        elif j==1:add(j,a,b,1,n-1-b,count)
        else:
            k1=stars[(j,a,b)];k2=undom[(j,a,b)]
            add(j,a,b,2,0,k1);add(j,a,b,1,1,k2);add(j,a,b,1,0,count-k1-k2)
    assert sum(joint.values())==2**n
    marg=Counter()
    for row,count in joint.items():
        for i,k in enumerate(row[1:]):marg[(row[0],i,k)]+=count
    types=Counter((d[v],tuple(sorted(d[w] for w in N[v]))) for v in range(n))
    return p,stars,undom,joint,marg,types

if __name__=='__main__':
    a,b=tree_profiles(F1),tree_profiles(F2)
    for k,(x,y) in enumerate(zip(a,b)):
        assert x==y,(k,x-y,y-x)
    print('tree polynomial terms:',len(a[0]),'star correction terms:',len(a[1]),'neighbor correction terms:',len(a[2]))
    print('joint bins:',len(a[3]),'marginal bins:',len(a[4]),'positive:',sum(k[2]>0 for k in a[4]),'total colorings:',sum(a[3].values()))
    print('local degree types:',sorted(a[5].items()))
    print('PASS exact recursive polynomial identity and corrections; no color-set enumeration')

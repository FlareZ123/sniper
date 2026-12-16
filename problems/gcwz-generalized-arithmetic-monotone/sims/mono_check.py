# Independent full-coordinate and compressed-graph regression tests.
from math import gcd
from random import Random
from collections import defaultdict

def ceildiv(x,y):return -((-x)//y)

def D(a,h,d,k,s,m):
    p=max(0,-m,ceildiv(m-a*s,k-1),ceildiv(a*s-k*m,k-1))
    return p+max(0,d*s+h*m,m,-d*s-(h-1)*m)

def states(a,h,d,k,q,r):
    l=0
    while True:
        W=r+a*l
        L=ceildiv(W,k);U=min(W,(q-d*l)//h)
        if L>U:break
        for y in range(L,U+1):yield l,y
        l+=1

def dist(a,h,d,k,x,y):
    if x[0]>y[0]:x,y=y,x
    return D(a,h,d,k,y[0]-x[0],y[1]-x[1])

def adjeq(a,h,d,k,q,r):
    groups=defaultdict(list)
    for l,y in states(a,h,d,k,q,r):groups[q-d*l-(h-1)*y].append((l,y))
    if not groups:return None,None
    lengths=sorted(groups);ad=eq=0
    for G in groups.values():
        if len(G)>1:
            G.sort();eq=max(eq,max(dist(a,h,d,k,G[i],G[i+1]) for i in range(len(G)-1)))
        else:
            l,y=G[0];W=r+a*l
            if k>=3 and y>=2 and y+2<=W<=k*y-2:eq=max(eq,2)
    for u,v in zip(lengths,lengths[1:]):ad=max(ad,min(dist(a,h,d,k,x,y) for x in groups[u] for y in groups[v]))
    return ad,eq

def pred(a,h,d,k):
    return max(ceildiv(a*(h-1)+k*d,gcd(d,h-1)*(k-1)),h*ceildiv(a,k)+d)

def facts(n,g):
    if len(g)==1:
        return [(n//g[0],)] if n>=0 and n%g[0]==0 else []
    return [z+(i,) for i in range(n//g[-1]+1) for z in facts(n-i*g[-1],g[:-1])]

def distance(z,w):
    return max(sum(z),sum(w))-sum(min(x,y) for x,y in zip(z,w))

def full(n,g):
    groups=defaultdict(list)
    for z in facts(n,g):groups[sum(z)].append(z)
    if not groups:return None,None
    ks=sorted(groups);ad=eq=0
    for G in groups.values():
        if len(G)<2:continue
        ds=[10**9]*len(G);ds[0]=0;done=[False]*len(G)
        for _ in G:
            i=min((i for i in range(len(G)) if not done[i]),key=ds.__getitem__)
            done[i]=True;eq=max(eq,ds[i])
            for j in range(len(G)):
                if not done[j]:ds[j]=min(ds[j],distance(G[i],G[j]))
    for x,y in zip(ks,ks[1:]):ad=max(ad,min(distance(z,w) for z in groups[x] for w in groups[y]))
    return ad,eq

def eq_formula(a,h,d,k,q,r):
    if q<h*ceildiv(r,k):return None
    e=h-1;g=gcd(e,d);s=e//g;b=d//g
    l=max(0,ceildiv(a*s+k*b-(k-1)*r,a*(k-1)))
    if q>=d*l+h*(ceildiv(r+a*(l+s),k)+b):return ceildiv(a*s+k*b,k-1)
    if k>=3:
        l=max(0,ceildiv(4-r,a));W=r+a*l;y=max(2,ceildiv(W+2,k))
        if q>=d*l+h*y:return 2
    return 0

if __name__=='__main__':
    rng=Random(68057)
    c=0
    for _ in range(12000):
        a=rng.randrange(3,10);k=rng.randrange(2,a);h=rng.randrange(2,9);d=rng.randrange(1,10)
        if gcd(a,d)!=1:continue
        q=rng.randrange(0,100);r=rng.randrange(a)
        ad,eq=adjeq(a,h,d,k,q,r)
        assert eq==eq_formula(a,h,d,k,q,r)
        if ad is not None:assert max(ad,eq)<=pred(a,h,d,k)
        c+=1
    print('compressed random tests',c,flush=True)
    c=0
    for _ in range(7000):
        a=rng.randrange(3,10);k=rng.randrange(2,min(a,6));h=rng.randrange(2,7);d=rng.randrange(1,9)
        if gcd(a,d)!=1:continue
        q=rng.randrange(0,30);r=rng.randrange(a);n=q*a+r*d
        g=[a]+[h*a+i*d for i in range(1,k+1)]
        v=full(n,g);w=adjeq(a,h,d,k,q,r)
        assert v==w
        assert v[1]==eq_formula(a,h,d,k,q,r)
        if v[0] is not None:assert max(v)<=pred(a,h,d,k)
        c+=1
    print('full random tests',c,flush=True)
    c=0
    for a in range(3,60):
        for h in range(2,20):
            for d in range(1,40):
                if gcd(a,d)!=1 or gcd(h-1,d)!=1:continue
                B=a*(h-1)+d;E=B+d;y=(-a*pow(B,-1,E))%E;w=(B*(E-y)-a)//E;x=E+1-y-w
                assert x>=2 and y>=1 and w>=1 and x*a+y*(h*a+d)+w*(h*a+2*d)==E*(h*a+d)
                assert max(distance((x,y,w),(d,0,B)),distance((x,y,w),(0,E,0)))<=E
                c+=1
    print('primitive bridge tests',c,flush=True)

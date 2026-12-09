# Independent classical-Pruefer enumeration and arbitrary-anchor regression.
from itertools import product
from collections import Counter
from heapq import heapify, heappop, heappush
from math import prod
from random import Random

def trees(n):
    for seq in product(range(n+1),repeat=n-1):
        deg=[1]*(n+1)
        for i in seq: deg[i]+=1
        h=[i for i in range(n+1) if deg[i]==1];heapify(h)
        adj=[[] for _ in deg]
        for i in seq:
            j=heappop(h);adj[i].append(j);adj[j].append(i);deg[i]-=1
            if deg[i]==1:heappush(h,i)
        u,v=h;adj[u].append(v);adj[v].append(u)
        par=[-1]*(n+1);par[0]=0;todo=[0]
        for i in todo:
            for j in adj[i]:
                if par[j]<0:par[j]=i;todo.append(j)
        yield par,todo,adj

def prod_weights(n):
    p=Counter({(1,0,0,0,0):1})
    for i in range(1,n):
        w=[(1,0,0,0,i),(0,1,0,0,0)]+[(0,0,j<=i,j>i,j-1) for j in range(1,n+1)]
        r=Counter()
        for m,c in p.items():
            for v in w:r[tuple(a+b for a,b in zip(m,v))]+=c
        p=r
    return p

def proper_mask(n,par,todo):
    mini=list(range(n+1))
    for i in todo[:0:-1]:mini[par[i]]=min(mini[par[i]],mini[i])
    return [mini[i]==i for i in range(n+1)]

def rp_encode(n,par):
    todo=set(range(1,n+1));out=[]
    while todo:
        i=min(todo)
        while par[i] in todo:i=par[i]
        out.append(i);todo.remove(i)
    return out

def root_of(i,par):
    while par[i]:i=par[i]
    return i

def review(n):
    edge=Counter();rp=Counter();count=0
    for par,todo,adj in trees(n):
        roots=adj[0];special=root_of(1,par)
        proper=proper_mask(n,par,todo);prop=sum(proper[1:]);k=len(roots)
        sel=rp_encode(n,par);assert sel[0]==special
        used=set();baseq=0;rootexp={};bcount=0;acount=0
        for t,(v,w) in enumerate(zip(sel,sel[1:])):
            i=n-t-1;l=min(set(range(1,n+1))-used);s=par[w]
            assert s==v or s==0 or s in used
            assert (v==l)==proper[v]
            good=sorted(used|{l});bad=sorted(set(range(1,n+1))-set(good))
            assert len(bad)==i
            if s==0:
                assert proper[v];rootexp[w]=i
            else:
                assert (s in good)==proper[v]
                j=(bad+good).index(s);baseq+=j
                bcount+=int(s in good);acount+=int(s in bad)
            used.add(v)
        assert proper[sel[-1]] and acount==n-prop and bcount==prop-k
        des=sum(par[i]>i for i in range(1,n+1) if par[i])
        asc=n-k-des
        eq=sum(n-par[i] for i in range(1,n+1) if par[i])
        other=sorted(set(roots)-{special})
        assert set(rootexp)==set(other)
        for colors in product((False,True),repeat=k-1):
            X=[r for r,c in zip(other,colors) if c];nx=1+len(X);ny=k-nx
            edge[(nx,ny,des,asc,eq+sum(n+1-r for r in X))]+=1
            rp[(nx,ny,acount,bcount,baseq+sum(rootexp[r] for r in X))]+=1
            count+=1
    target=prod_weights(n)
    assert edge==target==rp
    print(n,count,len(target),flush=True)

def terms(D,Z,a,b):
    S=sum(Z);p=0;K=[];H=[]
    for i in range(len(Z)):
        H.append(D[i]+a*p+b*(S-p));p+=Z[i]
        K.append(D[i]+a*p+b*(S-p))
    return K,H

def A(D,Z,a,b,x,h):
    K,H=terms(D,Z,a,b)
    return x*prod(K[:h])*prod(H[h+1:])

def F(D,Z,a,b):
    K,H=terms(D,Z,a,b)
    return prod(K)-a*sum(z*prod(K[:i])*prod(H[i+1:]) for i,z in enumerate(Z))

def direct(D,Z,a,b,x):
    n=len(Z);f=0;an=[0]*n
    for par,todo,adj in trees(n):
        rts=adj[0]
        edge=prod(Z[par[i]-1]*(a if par[i]<i else b) for i in range(1,n+1) if par[i])
        f+=edge*prod(D[r-1] for r in rts)
        for h in range(1,n+1):
            rt=root_of(h,par);an[h-1]+=x*edge*prod(D[r-1] for r in rts if r!=rt)
    return f,an

def check_anchors():
    rng=Random(235);total=0
    for n in range(1,7):
        for trial in range(10 if n<6 else 3):
            D=[rng.randint(-3,4) for _ in range(n)];Z=[rng.randint(-3,4) for _ in range(n)]
            U=[rng.randint(-3,4) for _ in range(n)];V=[d-u for d,u in zip(D,U)]
            a,b,x=[rng.randint(-2,4) for _ in range(3)]
            f,an=direct(D,Z,a,b,x)
            assert f==F(D,Z,a,b)
            for h in range(n):
                assert an[h]==A(D,Z,a,b,x,h)
                conv=0
                for bits in product((False,True),repeat=n-1):
                    bits=list(bits);bits.insert(h,True)
                    I=[i for i in range(n) if bits[i]];J=[i for i in range(n) if not bits[i]]
                    conv+=A([U[i] for i in I],[Z[i] for i in I],a,b,x,I.index(h))*F([V[j] for j in J],[Z[j] for j in J],a,b)
                assert conv==an[h]
                total+=1
        print("anchor",n,total,flush=True)

if __name__=="__main__":
    for n in range(1,7):review(n)
    check_anchors()

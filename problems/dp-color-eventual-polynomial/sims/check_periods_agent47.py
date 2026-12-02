#!/usr/bin/env python3
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd

def put(E,u,v,s,m):
    assert u!=v
    if u>v: u,v,s=v,u,-s
    s%=m
    assert (u,v) not in E or E[u,v]==s
    E[u,v]=s

def get(E,u,v,m):
    if u==v:return 0
    return E[u,v] if u<v else -E[v,u]%m

def graph(E):
    A=defaultdict(set)
    for u,v in E:A[u].add(v);A[v].add(u)
    return A

def triangles(E):
    A=graph(E)
    return [(u,v,w) for u,v in E for w in A[u]&A[v] if w>v]

def gain(E,C,m):
    return sum(get(E,u,v,m) for u,v in zip(C,C[1:]+C[:1]))%m

def linear(m):
    L=4*m;c=L+4;E={};T=[]
    for j in range(4):
        put(E,j,(j+1)%4,int(j==3),m)
        if j<3:T.append((j,j+1))
    for i in range(L):
        a=i+4;b=(i+1)%L+4;j=i%4;j1=(j+1)%4;s=int(j==3)
        put(E,a,b,s,m);put(E,a,j,0,m);put(E,a,j1,s,m);put(E,c,a,i//4,m)
        T.append((a,j))
    T.append((c,4))
    return E,T

def squares(E,m):
    A=graph(E);c=Counter()
    for u in A:
        for v in A[u]:
            if v<=u:continue
            for w in A[v]:
                if w<=u or w==v:continue
                for z in A[w]&A[u]:
                    if z<=v or z==w:continue
                    t=gain(E,[u,v,w,z],m)
                    c[t]+=1
    return c

def walk_join(*paths):
    out=list(paths[0])
    for path in paths[1:]:
        assert out[-1]==path[0];out.extend(path[1:])
    return out

def logarithmic(m):
    k=m.bit_length();v=list(range(k+1));x=list(range(k+1,2*k+1));y=list(range(2*k+1,3*k+1))
    nv=3*k+1;E={};tree=[];F=[];walks=[]
    for i in range(k):
        for a,b,s in [(v[i],x[i],0),(x[i],v[i+1],0),(v[i],y[i],0),(y[i],v[i+1],2**i)]:put(E,a,b,s,m)
        tree.extend([(v[i],x[i]),(x[i],v[i+1]),(v[i],y[i])])
    put(E,v[k],v[0],0,m)
    def path(a):
        return [z for i in range(k) for z in (v[i],y[i] if a>>i&1 else x[i])]+[v[k]]
    for i in range(k-1):
        gi=[v[i+1],x[i],v[i],y[i],v[i+1]]
        gj=[v[i+1],y[i+1],v[i+2],x[i+1],v[i+1]]
        walks.append(walk_join(gi,gi,gj[::-1]))
    walks.extend([path(0)+[v[0]],path(m)+[v[0]]])
    for walk in walks:
        L=len(walk)-1;assert walk[0]==walk[-1]
        a=list(range(nv,nv+L));c=nv+L;nv+=L+1;prefix=0
        for i in range(L):
            j=(i+1)%L;u,w=walk[i:i+2];s=get(E,u,w,m)
            put(E,u,a[i],0,m);put(E,a[i],w,s,m);put(E,a[i],a[j],s,m);put(E,c,a[i],prefix,m)
            tree.append((u,a[i]));F.extend([tuple(sorted(t)) for t in [(u,w,a[i]),(a[i],a[j],w),(c,a[i],a[j])]])
            prefix=(prefix+s)%m
        assert prefix==0;tree.append((c,a[0]))
    assert len(set(F))==len(F)==48*k-30
    assert nv==20*k-8 and len(E)==68*k-39 and len(tree)==nv-1
    assert all(get(E,a,b,m)==0 for a,b in tree)
    assert all(gain(E,list(f),m)==0 for f in F)
    faces=[(i,) for i in range(nv)]+sorted(E)+F;ix={f:i for i,f in enumerate(faces)};G={}
    for i,f in enumerate(faces):
        for t in range(1,len(f)):
            for z in combinations(f,t):put(G,ix[z],i,get(E,min(z),min(f),m),m)
    assert len(faces)==136*k-77 and len(G)==424*k-258
    assert len(triangles(G))==6*len(F)
    assert all(gain(G,list(t),m)==0 for t in triangles(G))
    for r in range(1,m):
        P=path(r);C=[]
        for u,w in zip(P,P[1:]+P[:1]):C.extend([ix[(u,)],ix[tuple(sorted((u,w)))]])
        assert len(set(C))==len(C) and gain(G,C,m)==r
    return len(faces),len(G)

def check_tree(T,n):
    A=defaultdict(set)
    for u,v in T:A[u].add(v);A[v].add(u)
    seen={0};todo=[0]
    for u in todo:
        for v in A[u]-seen:seen.add(v);todo.append(v)
    assert len(T)==n-1 and len(seen)==n

if __name__=='__main__':
    for m in range(2,129):
        E,T=linear(m);assert len(graph(E))==4*m+5 and len(E)==16*m+4
        check_tree(T,4*m+5)
        tri=triangles(E);assert len(tri)==12*m and all(gain(E,list(t),m)==0 for t in tri)
        C=squares(E,m)
        # Orientation-independent divisibility tests.
        for l in range(1,m):
            if m%l==0:
                assert sum(c for a,c in C.items() if a and a%l==0)==8*m*(m//l-1)+(l==1),(m,l,C)
        for r in range(1,m):assert gain(E,[4*m+4,4,0,4*r+4],m)==(-r)%m
        logarithmic(m)
    print('PASS: direct 4m+5 graph and square-gain formula, logarithmic face graph and every residue cycle, m=2..128.')

#!/usr/bin/env python3
"""Exact oriented-triangulation diagnostics for the critical odd-degree slit family."""
from collections import Counter


def decorate(faces,codes,N):
    out=[];n=N
    for f,k in zip(faces,codes):
        x=n;n+=1
        for i in range(3):
            a,b=f[i],f[(i+1)%3]
            if k>1 and f[k-2] in (a,b):
                y=n;n+=1;out.extend([(a,b,y),(b,x,y),(x,a,y)])
            else:out.append((a,b,x))
    return out,n


def links(F,n):
    succ=[{} for _ in range(n)];adj=[set() for _ in range(n)]
    for f in F:
        assert len(set(f))==3
        for i,u in enumerate(f):
            a,b=f[(i+1)%3],f[(i+2)%3]
            assert a not in succ[u];succ[u][a]=b;adj[u].update((a,b))
    for u in range(n):
        assert set(succ[u])==set(succ[u].values())==adj[u]
        v0=min(adj[u]);v=v0;t=set()
        while v not in t:t.add(v);v=succ[u][v]
        assert v==v0 and t==adj[u]
    return succ,adj


def sphere(F,n):
    su,ad=links(F,n)
    ed=Counter((min(u,v),max(u,v)) for f in F for u,v in zip(f,f[1:]+f[:1]))
    assert all(k==2 for k in ed.values())
    assert n-len(ed)+len(F)==2
    seen={0};todo=[0]
    for u in todo:
        for v in ad[u]-seen:seen.add(v);todo.append(v)
    assert len(seen)==n
    return su,ad


def signature(path,succ):
    out=[]
    for a,b,c in zip(path,path[1:],path[2:]):
        k=0;v=succ[b][a]
        while v!=c:k+=1;v=succ[b][v]
        out.append(k)
    return tuple(out)


def induced(p,ad):
    return len(set(p))==len(p) and all((v in ad[u])==(j==i+1) for i,u in enumerate(p) for j,v in enumerate(p) if j>i)


def module(a):
    assert a>=7
    P,Q=4*a,4*a+1;F=[];codes=[]
    for i in range(a):
        F.append((P,i,(i+1)%a));codes.append(1)
    for r in range(3):
        for i in range(a):
            u,v=r*a+i,(r+1)*a+i;up,vp=r*a+(i+1)%a,(r+1)*a+(i+1)%a
            F.extend([(u,v,vp),(u,vp,up)])
            codes.extend([3 if r==2 else 1,2 if r==0 else 1])
    for i in range(a):
        F.append((Q,3*a+(i+1)%a,3*a+i));codes.append(1)
    F,n=decorate(F,codes,Q+1)
    su,ad=sphere(F,n)
    cut=(P,0,a+1,2*a+1,2*a,3*a,Q)
    port=(2*a+2,3*a+3,3*a+4,3*a+5,3*a+6,2*a+6,a+6)
    assert induced(cut,ad) and induced(port,ad) and set(cut).isdisjoint(port)
    assert signature(cut,su)==signature(port,su)==(6,3,3,7,6)
    assert Counter(map(len,ad))==Counter({13:4*a,2*a:2,3:10*a,5:2*a})
    return F,n,cut,port


def glue(G,n,p,H,m,q):
    """Glue oriented sphere slits with equal internal degrees/signatures.

    Name each internal path vertex twice, once on each link arc. Identify
    opposite arc names in the second sphere. Endpoints share one name.
    """
    sg,ag=sphere(G,n);sh,ah=sphere(H,m)
    assert len(p)==len(q) and induced(p,ag) and induced(q,ah)
    assert [len(ag[x]) for x in p[1:-1]]==[len(ah[x]) for x in q[1:-1]]
    assert signature(p,sg)==signature(q,sh)
    names={}
    def newid(key):
        if key not in names:names[key]=len(names)
        return names[key]
    def cut(F,s,path,side):
        idx={v:i for i,v in enumerate(path)};left={}
        for i,v in enumerate(path[1:-1],1):
            x=path[i-1];arc=set()
            while x!=path[i+1]:
                y=s[v][x];arc.add((x,y));x=y
            left[v]=arc
        def name(f,j):
            v=f[j]
            if v not in idx:return newid(('old',side,v))
            i=idx[v]
            if i==0 or i==len(path)-1:return newid(('end',i))
            edge=(f[(j+1)%3],f[(j+2)%3])
            return newid(('seam',i,(0 if edge in left[v] else 1)^side))
        return [tuple(name(f,j) for j in range(3)) for f in F]
    F=cut(G,sg,p,0)+cut(H,sh,q,1);N=len(names)
    s,a=sphere(F,N)
    assert N==n+m-2
    for i,v in enumerate(p):
        if i in (0,len(p)-1):assert len(a[names['end',i]])==len(ag[v])+len(ah[q[i]])
        else:
            assert all(len(a[names['seam',i,b]])==len(ag[v]) for b in (0,1))
    return F,N,lambda v:names['old',1,v]


def chain(sizes):
    G,n,_,p=module(7);cnt=Counter({13:28,14:2,3:70,5:14})
    for a in sizes:
        H,m,q,out=module(a)
        G,n,relabel=glue(G,n,p,H,m,q);p=tuple(relabel(v) for v in out)
        su,ad=sphere(G,n)
        cnt[13]+=4*a-2;cnt[2*a+13]+=2;cnt[3]+=10*a;cnt[5]+=2*a
        assert Counter(map(len,ad))==cnt
        assert induced(p,ad) and signature(p,su)==(6,3,3,7,6)
    return n,len(G),cnt


if __name__=='__main__':
    for a in range(7,51):module(a)
    for sizes in ([7]*12,[7,8,9,10,11,12]*3,list(range(7,31)),[50,7,40,8,31,9]):
        n,f,c=chain(sizes);print('chain',len(sizes),'V',n,'F',f,'degree counts',dict(sorted(c.items())))
    print('PASS: 44 modules, 60 slit gluings; exact link, Euler, degree and port checks')

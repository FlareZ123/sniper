#!/usr/bin/env python3
from skew_fourfront_agent5 import EDGES,trace
from itertools import product

def graph(rs,c):
    edges=[]; specs=[]; n=0;z=[]
    for i,(a,b) in enumerate(rs):
        keep=[x for x in range(13) if i==len(rs)-1 or x not in (2,12)]
        d={x:n+j for j,x in enumerate(keep)};n+=len(d)
        p=list(range(n,n+2*a));n+=2*a
        q=list(range(n,n+2*b));n+=2*b
        if i==len(rs)-1:z=list(range(n,n+2*c));n+=2*c
        for x,y in EDGES:
            if x in d and y in d and (x,y) not in [(0,8),(3,4),(2,12)]:edges.append((d[x],d[y],-2 if (x,y)==(0,1) else 1))
        for path in ([d[0]]+p+[d[8]],[d[3]]+q+[d[4]]):edges.extend((u,v,1) for u,v in zip(path,path[1:]))
        if i==len(rs)-1:
            path=[d[2]]+z+[d[12]];edges.extend((u,v,1) for u,v in zip(path,path[1:]))
        if specs: edges.append((specs[-1][0][3],d[7],1))
        specs.append((d,p,q))
    A=[0]*n
    for u,v,w in edges:A[u]|=1<<v;A[v]|=1<<u
    return A,specs,z,edges

def expected(specs,z):
    a=[];b=[]
    for i,(d,p,q) in enumerate(specs):
        a += [[d[x]] for x in (5,1,8)]+[[x] for x in p[::2][::-1]]+[[d[10]]]+[[x] for x in q[1::2][::-1]]+[[d[3]]]
        if i==len(specs)-1:a+=[[u,v] for u,v in zip(z[::2],z[1::2][::-1])]+[[d[2],d[12]]]
        b.append([[x] for x in q[::2]]+[[d[4]],[d[0]]]+[[x] for x in p[1::2]]+[[d[x]] for x in (6,11,7)])
    return list(map(frozenset,a+[y for block in b[::-1] for y in block]))

def check(rs,c):
    A,specs,z,edges=graph(rs,c);m=len(rs);n=len(A)
    ss=trace(A,[d[9] for d,p,q in specs]);ff=trace(A,[d[0] for d,p,q in specs])
    assert n==11*m+2+2*sum(a+b for a,b in rs)+2*c
    assert ss==expected(specs,z),(rs,c,ss,expected(specs,z))
    assert len(ss)==n-m-1-c
    assert len(ff)<=max(c+7,max(max(a+5,b+3) for a,b in rs)),(rs,c,len(ff))
    for d,p,q in specs:
        x={d[0]:1,d[4]:-1,d[6]:-1,d[9]:-1,d[10]:1}
        x.update((v,1) for v in p[1::2]);x.update((v,-1) for v in q[::2]);az=[0]*n
        for u,v,w in edges:az[u]+=w*x.get(v,0);az[v]-=w*x.get(u,0)
        assert not any(az),(rs,c,az)
    return len(ss),len(ff)
if __name__=='__main__':
    count=0
    for m in range(1,4):
        for rs in product([(2,2),(2,5),(5,2),(5,5)],repeat=m):
            for c in (0,1,4,9):check(rs,c);count+=1
    for m in range(1,9):
        for T in (7,8,12,20,40):
            L,t=check([(T-5,T-3)]*m,T-7);count+=1
            assert L-t>=4*m*T-6*m-6
    print(f'{count} exact prescribed-k sharp schedule and kernel certificates PASS')

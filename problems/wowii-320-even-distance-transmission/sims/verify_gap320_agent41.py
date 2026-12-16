"""Exact checks for the sharp near-maximal total-domination gap theorem."""
from collections import deque
from argparse import ArgumentParser

TYPES=[(0,1),(0,2),(0,3),(1,1),(1,2),(1,3),(2,2),(2,3),(3,3)]

def gap(n, edges):
    g=[[] for _ in range(n)]
    for i,j in edges:
        g[i].append(j);g[j].append(i)
    t=[];m=[]
    for i in range(n):
        d=[-1]*n;d[i]=0;todo=deque([i])
        while todo:
            j=todo.popleft()
            for k in g[j]:
                if d[k]<0:d[k]=d[j]+1;todo.append(k)
        assert min(d)>=0
        t.append(sum(d));m.append(sum(x%2 for x in d))
    return min(t)-n+min(m)

def graph2(counts, joined=False):
    q=sum(counts);e=[(0,1)] if joined else [];i=2
    for (x,y),c in zip(TYPES,counts):
        for _ in range(c):
            e.append((i,i+1))
            for j,mask in ((i,x),(i+1,y)):
                for h in range(2):
                    if (mask>>h)&1:e.append((j,h))
            i+=2
    assert all(any(h in (a,b) and max(a,b)>=2 for a,b in e) for h in [0,1]),(counts,joined)
    return 2*q+2,e

def constructions(q):
    yield 1,[0,0,0,0,0,0,0,q,0],True
    yield 2,[0,0,0,0,0,0,0,q,0],False
    for x in range(q):
        yield (3 if x==0 else x+min(3,x+1)),[0,0,0,0,x,0,0,0,q-x],False
    yield 4,[0,0,0,0,0,1,q-1,0,0],False
    for t in range(1,q+1):
        yield min(2*q,2*t+2),[0,0,t,0,0,0,0,0,q-t],False
    for t in range(1,q-1):
        yield q+t+2,[0,0,t,0,q-t,0,0,0,0],False
    for t in range(1,q//2+1):
        yield 2*q+2*t,[t,q-t,0,0,0,0,0,0,0],True
    for k in range(q+1,2*q-1):
        r=k-q-1
        if r==1:continue
        s=r%2;t=(r-3*s)//2
        assert t>=0 and 2*(s+t)<q
        yield 2*k,[s,s,0,t,q-2*(s+t),0,t,0,0],False
    h=(q-1)//2
    for s in range(h+1):
        t=h-s
        yield 4*q-2+2*s,[s,s,0,t,q-2*h,0,t,0,0],False
    if q>=5:
        c=2 if q%2 else 3;t=(q-c-1)//2
        assert t>=1
        yield 2*q+1,[0,0,c,t,1,0,t,0,0],False
    if q==3:yield 7,[0,1,0,1,0,0,0,0,1],False
    if q==4:yield 9,[0,1,0,1,1,0,0,0,1],False
    for b in range((q+1)//2,q-1):
        s=b
        yield 4*q-1-2*b,[s-b,b,0,q-s-1,0,1,0,0,0],False
    b=q//2
    for s in range(b,q-1):
        yield 2*q+2*s-1,[s-b,b,0,q-s-1,0,1,0,0,0],False
    if q%2:
        a=(q-1)//2
        yield 4*q-3,[a,a,0,0,0,0,0,0,1],False

def apex(q,t):
    e=[]
    for j in range(q):
        u=2*j+1;v=u+1
        e.extend([(u,v),(0,u)])
        if j>=t:e.append((0,v))
    return 2*q+1,e

def compositions(n,k):
    if k==1:yield (n,);return
    for j in range(n+1):
        for tail in compositions(n-j,k-1):yield (j,)+tail

def quick_profile(counts,joined):
    q=sum(counts);h=0;p=1 if joined else 99
    for (x,y),c in zip(TYPES,counts):
        if not c:continue
        h |= x|y
        if x==3 or y==3:p=min(p,2)
        elif x|y==3:p=min(p,3)
    if p==99 or h!=3:return None
    D=[]
    for x,y in TYPES:
        for a,b in [(x,y),(y,x)]:
            u=1 if a&1 else 2 if b&1 else 99
            v=1 if a&2 else 2 if b&2 else 99
            D.append((min(u,v+p),min(v,u+p)))
    totals=[];odds=[]
    for h in [0,1]:
        totals.append(p+sum(c*(D[2*j][h]+D[2*j+1][h]) for j,c in enumerate(counts)))
        odds.append(p%2+sum(c*((D[2*j][h]%2)+(D[2*j+1][h]%2)) for j,c in enumerate(counts)))
    for i,c in enumerate(counts):
        if not c:continue
        for x,y in D[2*i:2*i+2]:
            t=1+x+y;m=1+x%2+y%2
            for j,k in enumerate(counts):
                k-=int(i==j)
                if k<=0:continue
                for u,v in D[2*j:2*j+2]:
                    d=min(x+u,y+v);t+=k*d;m+=k*(d%2)
            totals.append(t);odds.append(m)
    return min(totals)-(2*q+2)+min(odds)

def expected(q):
    em=5*q-(3 if q%2 else 4);om=4*q-(3 if q%2 else 5)
    return set(range(2,em+1,2))|set(range(1,om+1,2))

def main():
    ap=ArgumentParser();ap.add_argument('--q',type=int,default=25);ap.add_argument('--profiles',type=int,default=6);ap.add_argument('--atlas',action='store_true');args=ap.parse_args()
    count=0
    for q in range(2,args.q+1):
        seen=set()
        for d,c,e in constructions(q):
            n,edges=graph2(c,e);actual=gap(n,edges)
            assert actual==d,(q,d,c,e,actual)
            assert quick_profile(c,e)==actual,(q,c,e,actual)
            seen.add(d);count+=1
        assert seen==expected(q),(q,seen^expected(q))
        for t in range(q+1):
            n,edges=apex(q,t);actual=gap(n,edges)
            want=1 if t==0 else 2*q-1 if t==q else 2*t
            assert actual==want,(q,t,actual,want)
    print('parametric constructions:',count,'exact BFS gap checks, through q=',args.q)
    count=0
    for q in range(2,args.profiles+1):
        seen=set()
        for c in compositions(q,len(TYPES)):
            for e in [False,True]:
                d=quick_profile(c,e)
                if d is None:continue
                assert d in expected(q),(q,d,c,e)
                if q<=4:assert gap(*graph2(c,e))==d
                seen.add(d);count+=1
        assert seen==expected(q),(q,seen^expected(q))
    print('two-hub profiles:',count,'exact checks, through q=',args.profiles)
    if args.atlas:
        import networkx as nx
        N=0
        for g in nx.graph_atlas_g():
            n=len(g)
            if n<4 or not nx.is_connected(g):continue
            masks=[sum(1<<j for j in g[i]) for i in range(n)]
            def is_min_tds(S):
                p=0
                for a in masks:
                    x=a&S
                    if not x:return False
                    if x&(x-1)==0:p|=x
                return p==S
            upper=max(s.bit_count() for s in range(1,1<<n) if is_min_tds(s))
            d=gap(n,g.edges())
            apex_eq=any(all(g.subgraph(set(g)-{v}).degree(i)==1 for i in set(g)-{v}) for v in g)
            assert (upper==n-1)==apex_eq,(n,upper,d)
            if n>=7 and n%2:assert upper!=n-2
            if n>=6 and n%2==0 and upper==n-2:assert d in expected((n-2)//2)
            N+=1
        print('independent atlas:',N,'connected classes of orders 4..7, high extremal constraints hold')
if __name__=='__main__':main()

"""Generate every possible anchored 11-vertex remainder up to relabeling.
Stdlib only. Print the 13 candidate edge lists in the format expected by
m3_heavy_agent22.cpp. Diagnostics go to stderr.
"""
from functools import lru_cache
from itertools import combinations
import sys

@lru_cache(None)
def rooted(n):
    if n==1:return ((),)
    opts=[(m,t) for m in range(1,n) for t in rooted(m)]
    out=[]
    def rec(rem,i,cur):
        if rem==0:out.append(tuple(cur));return
        if len(cur)==3:return
        for j in range(i,len(opts)):
            m,t=opts[j]
            if m>rem:break
            rec(rem-m,j,cur+[t])
    rec(n-1,0,[])
    return tuple(out)

def tree_edges(t):
    es=[];n=0
    def go(t,parent):
        nonlocal n
        u=n;n+=1
        if parent is not None:es.append((parent,u))
        for c in t:go(c,u)
    go(t,None)
    return n,tuple(es)

def poly(n,es):
    adj=[0]*n
    for u,v in es:adj[u]|=1<<v;adj[v]|=1<<u
    p=[0]*(n+1)
    def go(mask,d):
        p[d]+=1
        while mask:
            bit=mask&-mask;mask-=bit;u=bit.bit_length()-1
            go(mask&~adj[u],d+1)
    go((1<<n)-1,0)
    return tuple(p)

def multiply(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return tuple(c)

def components():
    opts=[]
    for n in range(1,10):
        graphs=set()
        for t in rooted(n):
            _,es=tree_edges(t);deg=[0]*n
            for u,v in es:deg[u]+=1;deg[v]+=1
            if max(deg,default=0)>3:continue
            missing=[(u,v) for u,v in combinations(range(n),2) if (u,v) not in es]
            def go(i,cur):
                graphs.add(tuple(sorted(es+tuple(cur))))
                if len(es)+len(cur)==8:return
                for j in range(i,len(missing)):
                    u,v=missing[j]
                    if deg[u]==3 or deg[v]==3:continue
                    deg[u]+=1;deg[v]+=1;go(j+1,cur+[(u,v)]);deg[u]-=1;deg[v]-=1
            go(0,[])
        for es in sorted(graphs):
            p=poly(n,es)
            if any(p[6:]):continue
            opts.append((n,len(es),es,p))
        print('connected',n,len(graphs),'kept',sum(x[0]==n for x in opts),file=sys.stderr)
    return opts

def remainders():
    opts=components();out=set()
    def rec(n,e,i,es,p):
        if n==11:
            if 7<=e<=8 and len(p)>4 and p[4]>=95 and not any(p[6:]):out.add(es)
            return
        for j in range(i,len(opts)):
            m,d,g,q=opts[j]
            if n+m>11:break
            if e+d>8:continue
            z=multiply(p,q)
            if any(z[6:]):continue
            rec(n+m,e+d,j,es+tuple((u+n,v+n) for u,v in g),z)
    rec(0,0,0,(),(1,))
    assert len(out)==13
    return sorted(out)

if __name__=='__main__':
    out=remainders()
    print(len(out))
    for es in out:print(len(es),*(z for a in es for z in a))

#!/usr/bin/env python3
"""Independent exact rooted-tree DP. No floating-point arithmetic."""
def gamma(adj,d,p):
    n=len(adj)
    def dfs(v,par):
        states={(0,-1):1,(d+1,0):0}
        for w in adj[v]:
            if w==par:continue
            child=dfs(w,v); ns={}
            for (a,b),c in states.items():
                for (u,z),k in child.items():
                    u=min(d+1,u+1); z=z+1 if z>=0 else -1
                    if a+u<=p:continue
                    b1=-1 if b>=0 and b+u<=d else b
                    z1=-1 if z>=0 and z+a<=d else z
                    key=(min(a,u),max(b1,z1))
                    if key[1]>=d:continue
                    ns[key]=min(ns.get(key,n+1),c+k)
            states=ns
        return states
    return min(c for (a,b),c in dfs(0,-1).items() if b==-1)
def violate(n,k,d):
    a=n+d+1-d*k
    return a<0 or a*a<4*n
def attach(adj,v,l):
    for i in range(l):
        w=len(adj);adj.append([v]);adj[v].append(w);v=w
    return v
def shortened(d,b,s):
    g=[[]]
    for i in range(b):
        h=attach(g,0,1)
        for j in range(s):attach(g,h,d-1 if i==0 else d)
    return g
def clustered(d,p,c,s):
    q=(p-2)//4;g=[[]]
    for i in range(c):
        h=attach(g,0,q+1)
        for j in range(s):attach(g,h,d-q)
    return g
if __name__=='__main__':
    count=0
    for d in range(3,10):
        for p in range(3,d+1):
            for b in range(2,12):
                for s in range(1,5):
                    g=shortened(d,b,s);n=1+b*(1+d*s)-s;k=(b-1)*s+1
                    assert len(g)==n and gamma(g,d,p)==k,(d,p,b,s)
                    count+=1
            g=shortened(d,2*d+1,2)
            assert violate(len(g),4*d+1,d)
    assert count==1120
    print('shortened family',count,'checks')
    count=0
    for d in range(6,16):
        for p in range(6,d+1):
            for c in range(2,7):
                for s in range(1,4):
                    g=clustered(d,p,c,s)
                    assert gamma(g,d,p)==(c-1)*s+1,(d,p,c,s)
                    count+=1
    assert count==825
    print('clustered family',count,'checks')
    assert gamma(shortened(3,4,2),3,3)==7 and violate(27,7,3)

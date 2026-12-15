#!/usr/bin/env python3
"""Finite arithmetic/equality checks for the radius-two component bound."""
from itertools import combinations

def check_costs():
    count=0
    for j in range(1,30):
        for k in range(j,60):
            if k<2: continue
            eta=k-j
            for q in range(min(j,eta)+1):
                if j==1 and k==2 and q:continue
                for rho in range(8):
                    if j==1 and rho:continue
                    w=j-2+2*eta+3*rho-q
                    assert w>=0
                    act=k if j==1 else 2*eta
                    assert act<=2*w
                    if w==0:assert (j,k,rho,q)==(2,2,0,0)
                    count+=1
    print("checked",count,"connector cost profiles")
    for v in range(2,50):
        for e in range(v-1,min(v*(v-1)//2,100)+1):
            for ell in range(v+1):
                w=2*e-ell+int(v==2 and ell==2)
                act=0 if v==2 else (2 if v==3 and e==2 else v)
                assert w>=1 and act<=2*w
    for d in range(100):
        assert 3*(d+1)+3*(2*(d+1))-3-d==8*d+6
    assert 5+8*6+6*3==71 and (71+1)//3==24

def endpoints(g,start,length):
    out=set()
    def dfs(v,seen,r):
        if not r:
            out.add(v); return
        for w in g[v]-seen:dfs(w,seen|{w},r-1)
    dfs(start,{start},length)
    return out

def connected(g):
    seen={0}; todo=[0]
    while todo:
        for v in g[todo.pop()]-seen:
            seen.add(v);todo.append(v)
    return len(seen)==len(g)

def check_zero():
    survivors=[]
    for n in range(2,7):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            C=[set() for _ in range(n)]
            for i,(u,v) in enumerate(edges):
                if mask>>i&1:C[u].add(v);C[v].add(u)
            # Marks 0,1, with distinct hubs; every B has a port.
            if not all(C[u]&{0,1} for u in range(2,n)):continue
            if len(C[0])<1 or len(C[1])<1 or any(len(C[u])<2 for u in range(2,n)):continue
            if not connected(C) or 1 not in endpoints(C,0,2):continue
            local=[s.copy() for s in C]+[set(),set()]
            for i in (0,1):
                local[i].add(n+i);local[n+i].add(i)
            # Hub degrees can be larger outside the local component.
            allowed=[i for i in (0,1) if all(u>=n or len(local[u])>=3 for u in local[i])]
            for lm in range(1<<len(allowed)):
                L=[a for i,a in enumerate(allowed) if lm>>i&1]
                if n+len(L)>6:continue
                if len(L)==2 and L[1] not in endpoints(local,L[0],3):continue
                d=3*(mask.bit_count()+2)-4*n-len(L)
                if d==0:survivors.append((n,tuple(edges[i] for i in range(len(edges)) if mask>>i&1),tuple(L)))
    assert survivors==[(3,((0,2),(1,2)),())],survivors
    print("zero-defect local survivor: one shared degree-two B, no leaves")

if __name__=="__main__":
    check_costs()
    check_zero()
    print("PASS")

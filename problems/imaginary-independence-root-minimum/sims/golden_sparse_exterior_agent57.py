#!/usr/bin/env python3
"""Sharp triangle-free exterior edge-count minima, exact integer certificate."""
from collections import Counter
from functools import lru_cache
from golden_split_chordal_agent57 import ONE,H,CUTS,dot,mul_u,div_u,require,verify_cuts
# e: minimum c, minimum N, witness r, sparse (j,b_j,h_j) histogram.
TABLE={
1:(57,69,11,[(4,3,0),(5,11,0),(7,0,1),(8,3,0),(9,6,0),(10,15,0),(11,20,0)]),
2:(55,66,11,[(4,3,0),(5,11,0),(7,1,0),(9,0,2),(10,30,0),(11,10,0)]),
3:(51,63,12,[(4,2,0),(5,10,0),(6,0,3),(7,1,0),(9,4,0),(10,29,0),(12,5,0)]),
4:(49,60,11,[(4,2,0),(5,10,0),(6,0,3),(8,2,0),(9,0,1),(10,30,0),(11,5,0)]),
5:(49,60,11,[(4,1,0),(5,11,1),(6,0,3),(8,2,0),(9,0,1),(10,30,0),(11,5,0)]),
6:(44,55,11,[(4,1,0),(5,9,0),(6,0,6),(9,9,0),(10,20,0),(11,5,0)]),
7:(44,55,11,[(5,10,1),(6,0,6),(9,9,0),(10,20,0),(11,5,0)]),
8:(43,53,10,[(4,1,0),(5,8,0),(6,0,7),(7,0,1),(8,4,0),(10,30,0)]),
9:(43,53,10,[(5,9,1),(6,0,7),(7,0,1),(8,4,0),(10,30,0)]),
10:(43,53,10,[(5,8,1),(6,1,8),(7,0,1),(8,4,0),(10,30,0)]),
11:(38,48,10,[(5,7,0),(6,0,10),(7,0,1),(8,1,0),(9,10,0),(10,20,0)]),
12:(38,48,10,[(5,6,0),(6,1,11),(7,0,1),(8,1,0),(9,10,0),(10,20,0)])}
EXTRA=[(4,3,0),(5,11,0),(7,1,0),(8,0,1),(9,3,0),(10,29,0),(11,5,0),(12,5,0)]
def make_cuts():
    verify_cuts()
    powers=[ONE]
    for _ in range(11): powers.append(div_u(powers[-1]))
    zp=[tuple(x-y for x,y in zip(mul_u(t),t)) for t in powers]
    ans=[]
    for n,k in CUTS:
        o=max([0]+[dot(n,p) for p in zp])
        D=getattr(o,"denominator",1)
        ans.append((tuple(D*x for x in n),D*k,int(o*D)))
    return tuple(ans)
ECUTS=make_cuts()
def edge_step(R,x,y):
    a,b,c,d=mul_u(R)
    return (a,b-x+y,c-y,d)
def edge_bounds(R,C,E,y):
    for n,k,o in ECUTS:
        if dot(n,R)>C*k+E*o: return 1,0
    S=edge_step(R,0,y); lo,hi=0,C
    for n,k,o in ECUTS:
        a=k-n[1]; b=C*k+(E-y)*o-dot(n,S)
        if a>0: hi=min(hi,b//a)
        elif a<0: lo=max(lo,-((-b)//a))
        elif b<0: return 1,0
    return lo,hi
def exclude(C,E,r=None):
    nodes=0
    @lru_cache(None)
    def dfs(R,C,E,m,j):
        nonlocal nodes
        nodes+=1
        require(nodes<=500000,"unexpected search size")
        if R==(0,0,0,0) and E==0: return True
        if m==0: return False
        for y in range((E if j>=2 else 0)+1):
            lo,hi=edge_bounds(R,C,E,y)
            for x in range(lo,hi+1):
                if dfs(edge_step(R,x,y),C-x,E-y,None if m is None else m-1,min(2,j+1)):
                    return True
        return False
    require(not dfs(mul_u(H),C,E,r,1),f"unexpected witness C={C},E={E},r={r}")
    return nodes
def witness(e,r,sparse):
    b=[0]*(r+1); h=[0]*(r+1)
    for j,x,y in sparse:
        require(1<=j<=r and x>=0 and y>=0 and b[j]==h[j]==0,"sparse index")
        b[j]=x; h[j]=y
    require(h[1]==0 and sum(h)==e,"edge budget")
    R=mul_u(H)
    for j in range(1,r+1): R=edge_step(R,b[j],h[j])
    require(R==(0,0,0,0),"root equation")
    masks=[]; edges=[]
    S=set(range(5)); T=set(range(4))|{5}
    def add(mask):
        masks.append(set(mask))
        return len(masks)-1
    if e<=10:
        centers=1 if e<=7 else 2
        for _ in range(centers): add(S)
        for m,num in enumerate(h):
            while num:
                require(5<=m<=10,"union size")
                leaf=add(set(range(10-m))|set(range(5,m)))
                for i in range(min(centers,num)): edges.append((i,leaf))
                num-=min(centers,num)
    else:
        add(S);add(S);add(T)
        for _ in range(3):
            leaf=add(set(range(4))|{6})
            for i in range(3): edges.append((i,leaf))
        if e==11:
            leaf=add({0,1,2,4,7})
            edges.extend([(0,leaf),(2,leaf)])
        else:
            leaf=add(S|{6})
            edges.extend([(i,leaf) for i in range(3)])
    used=Counter(map(len,masks))
    for j,k in enumerate(b):
        require(used[j]<=k,"insufficient vertex histogram")
        for _ in range(k-used[j]): add(range(j))
    require(len(edges)==len(set(edges))==e,"simple exterior")
    require(Counter(map(len,masks))==Counter({i:k for i,k in enumerate(b) if k}),"vertex histogram")
    require(Counter(len(masks[i]|masks[j]) for i,j in edges)==Counter({i:k for i,k in enumerate(h) if k}),"edge histogram")
    require(all(s and s<=set(range(r)) for s in masks),"core neighborhood")
    adj=[set() for _ in masks]
    for i,j in edges:
        require(i!=j and len(masks[i]|masks[j])>=2,"maximum clique")
        adj[i].add(j);adj[j].add(i)
    require(all(not(adj[i]&adj[j]) for i,j in edges),"triangle-free exterior")
    return len(masks)
def main():
    for e,(c,N,r,sparse) in TABLE.items():
        a=exclude(c-1,e)
        s=sum(exclude(N-1-rr,e,rr) for rr in range(2,N-c))
        wc=witness(e,r,sparse)
        require(r+wc==N,"order witness")
        if e==1: require(witness(1,12,EXTRA)==c,"exterior witness")
        else: require(wc==c,"exterior minimum")
        print(e,c,N,r,a,s)
    print("PASS: exact all-length and order minima for e=1..12")
if __name__=="__main__": main()

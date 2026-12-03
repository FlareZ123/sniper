#!/usr/bin/env python3
"""Exact diagnostics for binary-digit path rook interpolation over Z/m."""
from itertools import product
from random import Random

def add(a,b,m,k):
    return [((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0))%m for i in range(k)]
def neg(a,m): return [(-x)%m for x in a]
def mul(a,b,m,k):
    c=[0]*k
    for i,x in enumerate(a[:k]):
        for j,y in enumerate(b[:k-i]): c[i+j]=(c[i+j]+x*y)%m
    return c
def shift(a,k): return ([0]+a)[:k]
def inv(a,m,k):
    u=pow(a[0],-1,m); b=[u]
    for i in range(1,k): b.append(-u*sum(a[j]*b[i-j] for j in range(1,min(i+1,len(a))))%m)
    return b
def div(a,b,m,k): return mul(a,inv(b,m,k),m,k)
def subst(a,b,m,k):
    v=[0]*k
    for x in reversed(a): v=add(mul(v,b,m,k),[x],m,k)
    return v
def rook(B,m,k):
    nr=len(B); nc=len(B[0]) if nr else 0
    d={0:1}
    for row in B:
        e=d.copy()
        for mask,c in d.items():
            for j,w in enumerate(row):
                if w and not(mask>>j&1):
                    key=mask|1<<j; e[key]=(e.get(key,0)+c*w)%m
        d=e
    r=[0]*k
    for mask,c in d.items():
        j=min(nr,nc)-mask.bit_count()
        if j<k:r[j]=(r[j]+c)%m
    return r
def delete(B,row=None,col=None):
    return [[x for j,x in enumerate(r) if j!=col] for i,r in enumerate(B) if i!=row]
def digit_tree(m,target):
    h=(m-1).bit_length(); adj=[[]]; v=[0]
    if h>=2:
        adj.append([0])
        for j in range(1,h):
            v.append(len(adj)); adj.append(list(range(len(adj))))
    old=list(range(1 if target else 0,len(adj))); start=len(adj)
    for bit in f'{m-1:0{h}b}':
        adj.append(list(range(start,len(adj)))+(old if bit=='1' else []))
    n=len(adj); B=[[int(i==j or j in adj[i]) for j in range(n)] for i in range(n)]
    return B,v
def path_polys(L,m,k):
    H=[[1]+[0]*(k-1),[1]+[0]*(k-1)]
    for i in range(2,L+1):H.append(add(H[-1],shift(H[-2],k),m,k))
    return H
def path_pairs(t):
    k=t-1; L=2*k+4
    pairs=[]
    for j in range(1,k+1):
        i=j if j%2 else L-j-1
        pairs.append(((j-1)//2%2,i,i+2))
    return L,pairs
def path_responses(m,t):
    B,vs=digit_tree(m,1); R=rook(B,m,t); C=rook(delete(B,row=0),m,t)
    assert R[0]==C[0]==1
    W=[1,1]; X=shift(div(C,mul(W,R,m,t),m,t),t)
    L,pairs=path_pairs(t); P=path_polys(L,m,t+1)
    H=subst(P[L],X,m,t); responses={}
    for v in vs:
        M=rook(delete(B,col=v),m,t);D=rook(delete(B,row=0,col=v),m,t)
        A=div(add(mul(D,R,m,t),neg(shift(mul(C,M,m,t),t),m),m,t),mul(W,mul(R,R,m,t),m,t),m,t)
        assert A[0]==D[0]
        for i in range(1,L,2):
            Hi=mul(P[i-1],P[L-i],m,t+1)
            Ei=add(P[L],neg(Hi,m),m,t+1)[1:]
            responses[i,v]=add(div(M,R,m,t),div(mul(A,subst(Ei,X,m,t),m,t),H,m,t),m,t)
    switches=[]; used=set()
    for j,(copy,i,ip) in enumerate(pairs,1):
        for digit,v in enumerate(vs):
            assert (copy,i,v) not in used and (copy,ip,v) not in used
            used.update([(copy,i,v),(copy,ip,v)])
            a,b=responses[i,v],responses[ip,v]
            diff=add(b,neg(a,m),m,t)
            if diff[j-1] != pow(2,digit,m):a,b=b,a;diff=add(b,neg(a,m),m,t)
            assert diff[:j-1]==[0]*(j-1) and diff[j-1]==pow(2,digit,m),(m,t,j,digit,diff)
            switches.append((j,digit,a,b,diff))
    return switches
def solve_switches(m,t,switches,target):
    cur=[0]*t
    for j,digit,a,b,diff in switches:cur=add(cur,a,m,t)
    for j in range(1,t):
        c=(target[j-1]-cur[j-1])%m
        for jj,digit,a,b,diff in switches:
            if jj==j and c>>digit&1:cur=add(cur,diff,m,t)
        assert cur[:j]==target[:j]
    return cur
def direct_checks():
    checks=0
    for m in (2,3,5,8):
        for B in ([[1]],[[1,0],[1,1]]):
            b=len(B);k=4
            R=rook(B,m,k);C=rook(delete(B,row=0),m,k) if b>1 else [1,0,0,0]
            W=[1,1];X=shift(div(C,mul(W,R,m,k),m,k),k)
            for L in (2,4,6):
                r=L//2;N=r*(b+1);G=[[0]*N for _ in range(N)]
                for i in range(r):
                    for u in range(b):
                        for v in range(b):G[i*b+u][i*b+v]=B[u][v]
                for i in range(r):
                    G[r*b+i][r*b+i]=1
                    for j in range(r):
                        if abs((2*i+1)-(2*j+2))==1:G[i*b][r*b+j]=1
                P=path_polys(L,m,k+1);H=subst(P[L],X,m,k)
                base=[1]+[0]*(k-1)
                for _ in range(r):base=mul(base,mul(W,R,m,k),m,k)
                RG=mul(base,H,m,k);assert RG==rook(G,m,k);checks+=1
                for i in range(r):
                    Hi=mul(P[2*i],P[L-2*i-1],m,k+1);Ei=add(P[L],neg(Hi,m),m,k+1)[1:]
                    for v in range(b):
                        M=rook(delete(B,col=v),m,k) if b>1 else [1,0,0,0]
                        D=rook(delete(B,row=0,col=v),m,k) if b>1 else [1,0,0,0]
                        A=div(add(mul(D,R,m,k),neg(shift(mul(C,M,m,k),k),m),m,k),mul(W,mul(R,R,m,k),m,k),m,k)
                        F=add(div(M,R,m,k),div(mul(A,subst(Ei,X,m,k),m,k),H,m,k),m,k)
                        assert mul(RG,F,m,k)==rook(delete(G,col=i*b+v),m,k);checks+=1
    return checks
def main():
    rng=Random(1703); identities=0; targets=0; const=0
    for m in range(2,14):
        for target in (0,1):
            B,vs=digit_tree(m,target);R=rook(B,m,3);C=rook(delete(B,row=0),m,3)
            assert R[0]==1 and C[0]==target
            for j,v in enumerate(vs):
                assert rook(delete(B,row=0,col=v),m,3)[0]==pow(2,j,m);const+=1
        for t in range(2,12):
            s=path_responses(m,t);identities+=len(s)
            vals=product(range(m),repeat=t-1) if m**(t-1)<=500 else ([rng.randrange(m) for _ in range(t-1)] for _ in range(50))
            for target in vals:
                solve_switches(m,t,s,list(target)+[0]);targets+=1
    print(f'PASS {direct_checks()} direct full-board matching identities; {const} digit/constant identities; {identities} exact switch valuations; {targets} modular target interpolations')
if __name__=='__main__':main()

#!/usr/bin/env python3
"""Independent matrix-tree-minor certificate for the strict block reduction."""
from fractions import Fraction as Q
from itertools import combinations

def det(A):
    n=len(A)
    if n==0: return 1
    A=[row[:] for row in A]; d=1; sign=1
    for k in range(n-1):
        if A[k][k]==0:
            p=next((i for i in range(k+1,n) if A[i][k]),None)
            if p is None: return 0
            A[p],A[k]=A[k],A[p]; sign=-sign
        a=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=A[i][j]*a-A[i][k]*A[k][j]
                assert num%d==0
                A[i][j]=num//d
        for i in range(k+1,n): A[i][k]=0
        d=a
    return sign*A[-1][-1]

def minor(L,excluded):
    keep=[i for i in range(len(L)) if i not in excluded]
    return det([[L[i][j] for j in keep] for i in keep])

def prefix(k,t):
    b=k-1; q=t+2*b
    return 2*b-Q(4*b*b,q)+Q(2*b*(4*b*b-1),3*q*q)-2+Q(3,q)

def Lscore(n,k):
    q=k*(k-1)+2*(n-k)
    return prefix(n-k+1,k*(k-1))+Q(2*(k-1)**3,q*q)

def graphs(k):
    pairs=list(combinations(range(k),2))
    for mask in range(1<<len(pairs)):
        adj=[set() for _ in range(k)]
        for j,(u,v) in enumerate(pairs):
            if mask>>j&1: adj[u].add(v); adj[v].add(u)
        if min(map(len,adj))<2: continue
        for deleted in range(k):
            left=set(range(k))-{deleted}; reached={left.pop()}; todo=list(reached)
            while todo:
                for v in adj[todo.pop()]&left:
                    left.remove(v); reached.add(v); todo.append(v)
            if left: break
        else: yield adj

def score_data(adj):
    k=len(adj); d=list(map(len,adj))
    L=[[d[i] if i==j else -int(j in adj[i]) for j in range(k)] for i in range(k)]
    tau=minor(L,{0}); assert tau>0
    R=[[0]*k for _ in range(k)]
    for x,y in combinations(range(k),2): R[x][y]=R[y][x]=minor(L,{x,y})
    return d,tau,R

def scores(d,tau,R,t,c):
    w=d[:]; w[c]+=t; q=sum(w); k=len(w)
    A=[sum(w[j]*R[i][j] for j in range(k)) for i in range(k)]
    S=sum(w[i]*A[i] for i in range(k))
    for x,y in combinations(range(k),2):
        B=[R[i][y]-R[i][x] for i in range(k)]
        C=sum(w[i]*B[i] for i in range(k))
        E=sum(w[i]*B[i]*B[i] for i in range(k))
        score=Q(q*(A[x]+A[y])-S,q*q*tau)-Q(q*E-C*C,4*q*tau*tau)
        yield x,y,score

def main():
    ties=[]; totals=[]
    for k in range(3,7):
        best=max(Lscore(k,r) for r in range(1,k)); count=0; maxscore=None; min_external=None; extcount=0
        for adj in graphs(k):
            count+=1
            d,tau,R=score_data(adj)
            for x,y,score in scores(d,tau,R,0,0):
                assert score<=best,(k,adj,x,y,score,best)
                maxscore=score if maxscore is None else max(maxscore,score)
                if score==best: ties.append((k,d,x,y))
            if k<=4:
                for t in range(2,100,2):
                    for c in range(k):
                        for x,y,score in scores(d,tau,R,t,c):
                            margin=prefix(k,t)-score
                            assert margin>0,(k,d,t,c,x,y,margin)
                            min_external=margin if min_external is None else min(min_external,margin)
                            extcount+=1
        totals.append((count,maxscore,min_external,extcount))
        print(k,count,'best',maxscore,'lollipop',best,'external min margin',min_external,'extcount',extcount,flush=True)
    assert totals==[(1,Q(0),Q(1,4),441),(10,Q(9,800),Q(139,160),11760),(238,Q(1121,4356),None,0),(11368,Q(1852,3969),None,0)]
    assert ties==[(3,[2,2,2],0,1),(3,[2,2,2],0,2),(3,[2,2,2],1,2)]
    print('PASS strict nonbridge cases; sole triangle ties',ties)

if __name__=='__main__': main()

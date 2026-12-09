"""Reproduce the exact half-graph and mixed auxiliary examples (Python stdlib)."""
from fractions import Fraction as Q
import itertools as it
import random

def rankmod(rows,p=1000003):
    piv={}
    for r in rows:
        r=[x%p for x in r]
        for j in sorted(piv):
            if r[j]:
                k=r[j]
                r=[(x-k*y)%p for x,y in zip(r,piv[j])]
        if any(r):
            j=next(i for i,x in enumerate(r) if x)
            k=pow(r[j],-1,p)
            piv[j]=[x*k%p for x in r]
    return len(piv)

def check_circuit(d,b,a,edges,w):
    y=[[0]*d for _ in range(d)]
    for i,j in edges:
        y[i][j]=1
        y[j][i]=-1
    D=[sum(w[j]*y[i][j] for j in range(d)) for i in range(d)]
    W=sum(w)
    assert D[a]!=0
    q=[Q(1)]*d
    q[b]=-Q(W-w[b],w[b])
    t=Q(W,w[b]*D[a])
    v=[[Q(q[i]-q[j],W)+t*(y[i][j]-Q(D[i]-D[j],W))
        for j in range(d)] for i in range(d)]
    F=[(i,j) for i,j in it.combinations(range(d),2) if {i,j}!={a,b}]
    assert v[a][b]==0 and all(v[i][j] for i,j in F)
    assert all(sum(w[j]*v[i][j] for j in range(d))==q[i] for i in range(d))
    rows=[]
    for i in range(d):
        if q[i]==1:
            rows.append([w[j] if u==i else -w[u] if j==i else 0 for u,j in F])
    for i,j,k in it.combinations(range(d),3):
        if v[i][j]+v[j][k]+v[k][i]==0:
            rows.append([int((u,l) in ((i,j),(j,k)))-int((u,l)==(i,k)) for u,l in F])
    assert rankmod(rows)==len(F)
    return sum(1 for i,j,k in it.combinations(range(d),3)
               if v[i][j]+v[j][k]+v[k][i]!=0)

def main():
    rng=random.Random(3012)
    count=0
    for d in range(4,11):
        for k in range(12):
            b=0
            a=1
            p=(d-1)//2
            V=list(range(1,d))
            rng.shuffle(V)
            if d%2==0 and V[-1]==a:
                V[-1],V[0]=V[0],V[-1]
            A=V[:p]
            B=V[p:2*p]
            E=[(A[i],B[j]) for i in range(p) for j in range(p) if i+j>=p-1]
            w=[1]*d if k==0 else [rng.randint(1,12) for _ in range(d)]
            check_circuit(d,b,a,E,w)
            count+=1
    E=[(0,1),(0,4),(1,2),(3,2),(5,2),(5,4),(5,6)]
    assert check_circuit(8,7,0,E,[1]*8)==25
    print("PASS:",count,"half-graph checks, 1 mixed orientation check")

if __name__=="__main__":
    main()

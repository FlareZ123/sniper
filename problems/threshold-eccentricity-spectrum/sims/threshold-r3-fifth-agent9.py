#!/usr/bin/env python3
"""Exact r=3 threshold-core invariant census for the standard t=1 rule."""
import argparse
from collections import defaultdict

def compositions(n, k=3):
    if k == 1:
        yield (n,)
        return
    for a in range(1, n-k+2):
        for rest in compositions(n-a, k-1):
            yield (a,) + rest

def run_formula(runs):
    (p,x),(v,y),(w,z)=runs
    S=p+v+w; D=x+y+z; q=S+D
    C=(D,y+z,z); mult=(p,v,w)
    U1=sum(n*c for n,c in zip(mult,C))
    U2=sum(n*c*c for n,c in zip(mult,C))
    V1=sum(mult[i]*mult[j]*C[i]*C[j]*min(C[i],C[j])
           for i in range(3) for j in range(3))
    V2=sum(mult[i]*mult[j]*min(C[i],C[j])**2
           for i in range(3) for j in range(3))
    trB5=(D-1)**5-D+1+5*((D*D-3*D+3)*U2-U1+V1-V2)
    trA5=32*trB5
    g1=D-1+p; g2=D-1+p+v; g3=D-1+S
    L1=x*g1+y*g2+z*g3
    L2=y*g2+z*g3
    L3=z*g3
    cross=p*D*L1+v*(y+z)*L2+w*z*L3
    clique=(x*(x-1)//2)*g1*g1+(y*(y-1)//2)*g2*g2+(z*(z-1)//2)*g3*g3
    clique+=x*y*g1*g2+x*z*g1*g3+y*z*g2*g3
    m1=4*(D*(D-1)//2+U1)
    m2=4*(U2+x*g1*g1+y*g2*g2+z*g3*g3)
    m3=16*(cross+clique)
    return q,trA5,m1,m2,m3

def fifth(runs):
    q,trA5,m1,m2,m3=run_formula(runs)
    return trA5+5*m3+5*q*m1

def direct_traces(runs):
    word=[]
    for s,d in runs: word += [0]*s+[1]*d
    q=len(word); E=[[0]*(q+1) for _ in range(q+1)]
    for j,b in enumerate(word):
        if b:
            for i in range(j): E[i][j]=E[j][i]=2
        E[j][q]=E[q][j]=1
    P=[[int(i==j) for j in range(q+1)] for i in range(q+1)]
    out=[]
    for _ in range(5):
        P=[[sum(P[i][k]*E[k][j] for k in range(q+1)) for j in range(q+1)] for i in range(q+1)]
        out.append(sum(P[i][i] for i in range(q+1)))
    return out

def sig(S,D,u,v,w,x,y,z):
    delta=int(u==1); eps=0
    M1=v*x+w*(x+y); M2=v*x*x+w*(x+y)*(x+y)
    T1=v*v*x+w*w*(x+y)+2*v*w*x
    T2=v*v*x*x+w*w*(x+y)*(x+y)+2*v*w*x*x
    W=(4*D+1)*T1-2*T2
    R=(x+1)*v*y*w*z if delta else (u-1)*x*v*w*y*z
    return S,D,delta,eps,M1,M2,W,R

def main(N):
    groups=defaultdict(list); total=0
    for S in range(3,N+1):
        for D in range(3,N+1):
            for u,v,w in compositions(S):
                for x,y,z in compositions(D):
                    total+=1
                    runs=((u,x),(v,y),(w,z))
                    groups[sig(S,D,u,v,w,x,y,z)].append((runs,fifth(runs)))
    classes=[g for g in groups.values() if len(g)>1]
    pairs=sum(len(g)*(len(g)-1)//2 for g in classes)
    equal=0; separated=0
    for g in classes:
        for i in range(len(g)):
            for j in range(i+1,len(g)):
                if g[i][1]==g[j][1]: equal+=1
                else: separated+=1
    a=((2,2),(6,6),(3,2)); b=((3,3),(6,6),(2,1))
    ta=[0,994,19716,612818,16284860]
    tb=[0,994,19716,612818,16250300]
    assert direct_traces(a)==ta and direct_traces(b)==tb
    assert run_formula(a)==(21,14443200,476,13488,358336)
    assert run_formula(b)==(21,14408640,476,13488,358336)
    print(f"compositions={total}; collision classes={len(classes)}; pairs={pairs}; separated={separated}; equal_fifth={equal}")
    print("example traces:",ta,tb)

if __name__=="__main__":
    p=argparse.ArgumentParser(); p.add_argument("--max",type=int,default=18); main(p.parse_args().max)

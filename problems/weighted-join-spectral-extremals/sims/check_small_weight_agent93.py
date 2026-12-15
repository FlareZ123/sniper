#!/usr/bin/env python3
"""Exact finite diagnostics for the small-weight weighted-join theorem."""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt

def seq_data(d):
    return sum(d)//2,sum(x*x for x in d),tuple(sorted(d))

def clique_seq(n,k):
    return tuple(sorted([k-1]*k+[0]*(n-k)))

def complement_seq(d):
    n=len(d)
    return tuple(sorted(n-1-x for x in d))

def families(n):
    return {d for k in range(1,n+1) for d in (clique_seq(n,k),complement_seq(clique_seq(n,k)))}

def threshold_sequences(n):
    for mask in range(1<<(n-1)):
        d=[0]*n
        for j in range(1,n):
            if (mask>>(j-1))&1:
                d[j]+=j
                for i in range(j): d[i]+=1
        yield tuple(sorted(d))

def graph_sequences(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        d=[0]*n
        for i,(u,v) in enumerate(edges):
            if (mask>>i)&1:
                d[u]+=1; d[v]+=1
        yield tuple(sorted(d))

def by_edge(seqs):
    out={}
    for d in seqs:
        e,d2,d=seq_data(d)
        if e not in out or d2>out[e][0]: out[e]=(d2,{d})
        elif d2==out[e][0]: out[e][1].add(d)
    return out

def scaled_b(a,b,e,x,f,y):
    # 4*a^2*b^2 times B, integer arithmetic.
    u=e*b-f*a
    return 8*b*b*(a*x-4*e*e)+8*a*a*(b*y-4*f*f)+4*u*u+((a-b)*a*b-2*u)**2

def coefficient_check():
    data={}
    for n in range(1,13):
        data[n]=by_edge(threshold_sequences(n))
        if n<=5:
            exact=by_edge(graph_sequences(n))
            assert exact==data[n],(n,exact,data[n])
    total=0; optima=0
    for a in range(1,13):
        for b in range(a,13):
            fa,fb=families(a),families(b)
            expected=max(scaled_b(a,b,e,x,f,y)
                for e,x,_ in map(seq_data,fa) for f,y,_ in map(seq_data,fb))
            actual=max(scaled_b(a,b,e,x,f,y) for e,(x,_) in data[a].items()
                for f,(y,_) in data[b].items())
            assert actual==expected,(a,b,actual,expected)
            for e,(x,ds) in data[a].items():
                for f,(y,ts) in data[b].items():
                    total+=1
                    if scaled_b(a,b,e,x,f,y)==actual:
                        assert ds<=fa and ts<=fb,(a,b,e,f,ds,ts)
                        optima+=len(ds)*len(ts)
    print("coefficient cases:",total,"maximizing degree-sequence pairs:",optima)

def graph(n,mask):
    A=[[0]*n for _ in range(n)]
    for j in range(1,n):
        if (mask>>(j-1))&1:
            for i in range(j): A[i][j]=A[j][i]=1
    return A

def join(A,B,tau,comp=False):
    a,b=len(A),len(B); n=a+b
    M=[[Q(0) for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(i):
            if i>=a>j: v=Q(1)
            else:
                x=A[i][j] if i<a else B[i-a][j-a]
                v=tau*(1-x if comp else x)
            M[i][j]=M[j][i]=v
    return M

def is_pd_shift(M,t):
    # Exact LDL^T pivots. A real symmetric matrix is positive definite
    # iff every unpivoted leading principal pivot is strictly positive.
    n=len(M)
    X=[[ (t if i==j else Q(0))-M[i][j] for j in range(n)] for i in range(n)]
    for k in range(n):
        p=X[k][k]
        if p<=0:return False
        for i in range(k+1,n):
            for j in range(i,n):
                X[i][j]-=X[k][i]*X[k][j]/p
                X[j][i]=X[i][j]
    return True

def root_interval(M,bits=100):
    lo=Q(0); hi=Q(1)+max(map(sum,M))
    for _ in range(bits):
        t=(lo+hi)/2
        if is_pd_shift(M,t):hi=t
        else:lo=t
    return lo,hi

def remainder_check():
    # Choose ab square so every term in (3) is rational. No floats.
    count=0
    for a,b in [(1,4),(2,8),(3,3),(4,4),(4,9)]:
        s=isqrt(a*b); assert s*s==a*b
        R=max(a-1,b-1)
        for maskA,maskB in [(0,0),((1<<(a-1))-1,0),(1%(1<<(a-1)),5%(1<<(b-1)))]:
            A,B=graph(a,maskA),graph(b,maskB)
            e,x,_=seq_data(tuple(map(sum,A)));f,y,_=seq_data(tuple(map(sum,B)))
            bc=Q(scaled_b(a,b,e,x,f,y),4*a*a*b*b)
            for tau in [Q(s,16*R),Q(1,256*s**3*R**3)]:
                pred=2*s+Q(a+b-2,2)*tau+tau*tau*bc/(2*s)
                err=8*tau**3*R**3/(s*s)
                L,U=root_interval(join(A,B,tau)); Lc,Uc=root_interval(join(A,B,tau,True))
                assert L+Lc>=pred-err and U+Uc<=pred+err,(a,b,tau,pred,err,L+Lc,U+Uc)
                count+=1
    print("exact rational remainder brackets:",count)

if __name__=="__main__":
    coefficient_check()
    remainder_check()
    print("PASS")

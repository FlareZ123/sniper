#!/usr/bin/env python3
"""Literal exact verifier for the general excessive one-error family."""
import argparse
import json
from pathlib import Path


def build(r,s,k):
    assert min(r,s,k)>=1
    u,v,w=('u',),('v',),('w',)
    vertices=[u,v,w]
    R=[('R',z) for z in range(k+1)]
    T=[('T',t) for t in range(r-1)]
    Q=[('Q',q) for q in range(s-1)]
    X=[('X',t,z) for t in range(r-1) for z in range(k+1)]
    Y=[('Y',q,z) for q in range(s-1) for z in range(k+1)]
    Z=[('Z',t,q,z) for t in range(r-1) for q in range(s-1) for z in range(k+1)]
    vertices+=R+T+Q+X+Y+Z
    index={x:i for i,x in enumerate(vertices)}
    n=len(vertices);B=[set() for _ in vertices];C=[set() for _ in vertices]
    def edge(A,x,y):
        a,b=index[x],index[y];assert a!=b
        A[a].add(b);A[b].add(a)
    edge(B,v,w);edge(C,u,w)
    for z in range(k+1):
        edge(B,u,('R',z));edge(C,v,('R',z))
        for t in range(r-1):
            edge(B,v,('T',t));edge(B,('R',z),('X',t,z));edge(C,('T',t),('X',t,z))
        for q in range(s-1):
            edge(C,u,('Q',q));edge(B,('Q',q),('Y',q,z));edge(C,('R',z),('Y',q,z))
        for t in range(r-1):
            for q in range(s-1):
                edge(B,('Y',q,z),('Z',t,q,z));edge(C,('X',t,z),('Z',t,q,z))
    assert all(not B[i]&C[i] for i in range(n))
    P=[[len(B[i]&C[j]) for j in range(n)] for i in range(n)]
    A=[row.copy() for row in P];A[0][1]=1
    assert [(i,j)for i in range(n)for j in range(n)if P[i][j]!=A[i][j]]==[(0,1)]
    assert P[0][1]==k+1 and P[1][0]==1
    assert all(A[i][j]in(0,1) and A[i][j]==A[j][i] and(i!=j or A[i][j]==0)for i in range(n)for j in range(n))
    edges=sum(map(sum,A))//2
    assert n==(k+1)*r*s+r+s+1
    assert edges==1+(k+1)*(2*r*s-1)
    assert min(map(sum,A))==1
    assert len(B[1])==r and len(C[0])==s
    return {"r":r,"s":s,"k":k,"n":n,"edges":edges,"minimum_degree":1,
            "ordered_entries":n*n,"error_value":k+1,"distance_one_from_parity":bool(k%2)}


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path)
    args=parser.parse_args()
    records=[build(r,s,k)for r in range(1,6)for s in range(1,6)for k in range(1,5)]
    result={"status":"PASS","parameter_cases":len(records),
            "ordered_entries":sum(x['ordered_entries']for x in records),"records":records}
    text=json.dumps(result,indent=2)+'\n'
    if args.output:args.output.write_text(text)
    print(json.dumps({k:v for k,v in result.items()if k!='records'},indent=2))


if __name__=='__main__':main()

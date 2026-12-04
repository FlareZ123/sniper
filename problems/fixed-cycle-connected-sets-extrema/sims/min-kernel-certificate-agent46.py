"""Exact low-cycle all-order minimum certificates via multigraph vertex splitting.
Python + NetworkX + g++ C++17; see the linked proof for completeness.
"""
import argparse
import collections
import itertools as it
import math
import time
import subprocess
import tempfile
import importlib.util
import sys
from pathlib import Path
import networkx as nx


def load(filename,name):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(filename))
    mod=importlib.util.module_from_spec(spec);sys.modules[name]=mod;spec.loader.exec_module(mod)
    return mod


polynomial=load('kernel-polynomial-agent46.py','kernel_polynomial46').polynomial


def cycle_count(A, limit=10**100):
    n=len(A)
    total=sum(A[i][i] for i in range(n))+sum(A[i][j]*(A[i][j]-1)//2 for i in range(n) for j in range(i))
    adj=[[j for j in range(n) if j!=i and A[i][j]] for i in range(n)]
    for s in range(n):
        def visit(p,mask,w):
            nonlocal total
            if total>limit:return
            for j in adj[p[-1]]:
                if j==s:
                    if len(p)>=3 and p[1]<p[-1]:total+=w*A[p[-1]][j]
                elif j>s and not (mask>>j&1):visit(p+[j],mask|(1<<j),w*A[p[-1]][j])
        visit([s],1<<s,1)
        if total>limit:return total
    return total


def degree(A,i):return sum(A[i])+A[i][i]


def refine(A):
    n=len(A)
    init=[(degree(A,i),A[i][i],tuple(sorted(x for j,x in enumerate(A[i]) if j!=i and x))) for i in range(n)]
    def compress(sig):
        ids={s:j for j,s in enumerate(sorted(set(sig)))}
        return tuple(ids[s] for s in sig)
    co=compress(init)
    while True:
        sig=[(co[i],tuple(sorted((co[j],A[i][j]) for j in range(n) if j!=i and A[i][j]))) for i in range(n)]
        c2=compress(sig)
        if len(set(co))==len(set(c2)):
            key=(tuple(sorted(init)),tuple(sorted(sig)))
            return key,c2
        co=c2


def isomorphic(A,B,ca,cb):
    n=len(A)
    if n!=len(B) or sorted(ca)!=sorted(cb):return False
    freq=collections.Counter(ca)
    order=sorted(range(n),key=lambda i:(freq[ca[i]],-degree(A,i),-A[i][i]))
    def go(t,mask,assign):
        if t==n:return True
        i=order[t]
        for j in range(n):
            if mask>>j&1 or ca[i]!=cb[j] or A[i][i]!=B[j][j]:continue
            if any(A[i][u]!=B[j][v] for u,v in assign):continue
            assign.append((i,j))
            if go(t+1,mask|(1<<j),assign):return True
            assign.pop()
        return False
    return go(0,0,[])


class Unique:
    def __init__(self):self.b=collections.defaultdict(list);self.items=[]
    def add(self,A):
        key,c=refine(A)
        for B,bc in self.b[key]:
            if isomorphic(A,B,c,bc):return False
        self.b[key].append((A,c));self.items.append(A);return True


def splits(A):
    n=len(A)
    for i in range(n):
        if degree(A,i)<4:continue
        neigh=[(j,A[i][j]) for j in range(n) if j!=i and A[i][j]]
        l=A[i][i]
        for shares in it.product(*(range(m+1) for _,m in neigh)):
            for x in range(l+1):
                for y in range(l-x+1):
                    z=l-x-y
                    a=2*x+z+sum(shares)+1
                    b=2*y+z+sum(m-s for (_,m),s in zip(neigh,shares))+1
                    if a<3 or b<3:continue
                    if (x,shares)>(y,tuple(m-s for (_,m),s in zip(neigh,shares))):continue
                    B=[list(row)+[0] for row in A]+[[0]*(n+1)]
                    B[i][i]=x;B[n][n]=y;B[i][n]=B[n][i]=z+1
                    for (j,m),s in zip(neigh,shares):
                        B[i][j]=B[j][i]=s;B[n][j]=B[j][n]=m-s
                    yield tuple(map(tuple,B))


def leaf_variants(A):
    n=len(A)
    for i in range(n):
        B=[list(row)+[0] for row in A]+[[0]*(n+1)]
        B[i][n]=B[n][i]=1
        yield tuple(map(tuple,B))
    for i in range(n):
        for j in range(i,n):
            if not A[i][j]:continue
            B=[list(row)+[0,0] for row in A]+[[0]*(n+2) for _ in range(2)]
            B[i][j]-=1
            if i!=j:B[j][i]-=1
            B[i][n]+=1;B[n][i]+=1;B[j][n]+=1;B[n][j]+=1
            B[n][n+1]=B[n+1][n]=1
            yield tuple(map(tuple,B))


def enumerate_kernels(D,ranks=None,include=None):
    out={d:Unique() for d in (range(2,D+1) if include is None else include)}
    for c in (range(2,D+1) if ranks is None else ranks):
        U=Unique();U.add(((c,),));tot=0;keep=0
        for k in range(1,2*c-1):
            nxt=Unique()
            for A in U.items:
                d=cycle_count(A,D)
                assert d<=D
                keep+=1
                if d in out:
                    out[d].add(A)
                    for B in leaf_variants(A):out[d].add(B)
                for B in splits(A):
                    tot+=1
                    if cycle_count(B,D)<=D:nxt.add(B)
            U=nxt
        assert not U.items
        print('rank',c,'leafless kernels',keep,'split attempts',tot,flush=True)
    print('all min kernels:',[(d,len(out[d].items)) for d in out],flush=True)
    return {d:U.items for d,U in out.items()}


def base_edges(A):
    E=[]
    for i,row in enumerate(A):
        E.extend((i,i,2) for _ in range(row[i]))
        for j in range(i+1,len(A)):
            if row[j]:
                E.append((i,j,0));E.extend((i,j,1) for _ in range(row[j]-1))
    return E


def modify(E,indices):
    EE=list(E)
    for i in indices:
        u,v,t=EE[i];EE[i]=(u,v,t+1)
    return EE


def expand(k,E):
    g=nx.Graph();g.add_nodes_from(range(k))
    for u,v,t in E:
        w=list(range(len(g),len(g)+t));p=[u]+w+[v]
        g.add_edges_from(zip(p,p[1:]))
    assert nx.is_connected(g) and len(g)==k+sum(t for _,_,t in E)
    return g


def target(d,n):
    if d==6:return min(7*n-24,6*n-7)
    s,b={2:(2,-3),3:(3,-8),4:(4,-7),5:(8,-11),7:(4,-11),8:(5,-9)}[d]
    return s*n+b


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--helper',type=Path,default=Path(__file__).with_name('min-kernel-differences-agent46.cpp'));a=ap.parse_args()
    start=time.monotonic()
    ks=enumerate_kernels(6);ks.update(enumerate_kernels(8,ranks=(3,4),include=(7,8)))
    lines=[]
    for d,arr in ks.items():
        for i,A in enumerate(arr):
            E=base_edges(A);lines.append(' '.join(map(str,(d,i,len(A),len(E),*(z for e in E for z in e)))))
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'differences')
        subprocess.run(['g++','-O3','-std=c++17',str(a.helper),'-o',exe],check=True)
        result=subprocess.run([exe],input='\n'.join(lines)+'\n',text=True,capture_output=True,check=True).stdout.splitlines()
    assert len(result)==len(lines)
    rows=collections.defaultdict(list)
    for line in result:
        d,i,n,p,s,*z=line.split();d,i,n,p,s=map(int,(d,i,n,p,s));rows[d].append((i,n,p,s,tuple(tuple(map(int,x.split(':'))) for x in z)))
    rng=__import__('random').Random(4612042)
    for d,rr in sorted(rows.items()):
        a0={2:2,3:3,4:4,5:8,6:6,7:4,8:5}[d]
        equal=[]
        for i,n,p,s,z in rr:
            assert p>=target(d,n) and s>=a0,(d,i,n,p,s)
            if d==6 and n<=17:assert p+s*(17-n)>=target(6,17),(d,i,n,p,s)
            if p==target(d,n) or (d==6 and n<=17 and p+s*(17-n)==target(6,17)):
                A=ks[d][i];E=base_edges(A);g=expand(len(A),E);code=nx.to_graph6_bytes(g,header=False).decode().strip()
                equal.append((i,n,p,s,z,code,E))
        ids={x[0] for x in equal}|set(rng.sample(range(len(rr)),min(30,len(rr))))
        for i in ids:
            rid,n,p,s,z=rr[i];assert rid==i
            A=ks[d][i];k=len(A);E=base_edges(A);N=polynomial(k,E)[0]
            L=[polynomial(k,modify(E,[j]))[0]-N-(n+1) for j in range(len(E))]
            assert N==n*(n+1)//2+p and min(L)==s
            assert [j for j,x in enumerate(L) if x==s]==[j for j,q in z]
            for j,q in z:assert polynomial(k,modify(E,[j,j]))[0]-2*polynomial(k,modify(E,[j]))[0]+N==q
        print('CERT',d,'kernels',len(rr),'least base order',min(r[1] for r in rr),'minimum line slope',min(r[3] for r in rr),'equality rows',len(equal),'direct replays',len(ids),flush=True)
        for x in equal:print('EQUAL',x,flush=True)
    print('PASS elapsed',time.monotonic()-start,flush=True)


if __name__=='__main__':main()

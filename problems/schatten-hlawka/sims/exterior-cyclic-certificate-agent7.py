#!/usr/bin/env python3
"""Verify the complete saved exterior tetrahedron cover using stdlib only."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import isqrt
from pathlib import Path
import base64,lzma
C=F(73355497,50000000);S0=F(31,50)
K0=F(11,100);K1=F(14,100);EMAX=F(1,125)
HIDX=[(0,0),(0,1),(0,2),(1,1),(1,2),(2,2)]
EDGE=list(combinations(range(4),2));SV=[]
for m in range(4):
    s=[-1 if i==m else 1 for i in range(3)]
    SV.append([1]*3+[2*s[i]*s[j] for i,j in [(1,2),(0,2),(0,1)]])
BASIS=[[[x*y for y in v] for x in v] for v in SV]
for j in range(3):
    BASIS.append([[-16*int(i==k==j) for k in range(6)] for i in range(6)])
for i,j in HIDX:
    M=[[0]*6 for _ in range(6)]
    if i==j:
        u,v=[k for k in range(3) if k!=i]
        M[u][v]=M[v][u]=-8;M[3+i][3+i]=16
    else:
        r=3-i-j;M[i+3][j+3]=M[j+3][i+3]=-16;M[r][r+3]=M[r+3][r]=16
    BASIS.append(M)

def positive(M):
    assert all(M[i][j]==M[j][i] for i in range(len(M)) for j in range(len(M)))
    A=[list(map(F,row)) for row in M]
    while A:
        p=A[0][0]
        if p<=0:return False
        A=[[A[i][j]-A[i][0]*A[0][j]/p for j in range(1,len(A))] for i in range(1,len(A))]
    return True

def cubeceil(n):
    lo=0;hi=1<<((n.bit_length()+2)//3)
    while lo+1<hi:
        r=(lo+hi)//2
        if r**3>=n:hi=r
        else:lo=r
    assert (hi-1)**3<n<=hi**3
    return hi

def support(d,z):
    assert 3<=d<=10 and len(z)==13 and min(z[:7])>0
    D=10**d;q=[cubeceil((D**4+p-1)//p) for p in z[4:7]]
    assert all(z[4+i]*q[i]**3>=D**4 for i in range(3))
    H=[[0]*3 for _ in range(3)]
    for t,(i,j) in zip(z[7:],HIDX):H[i][j]=H[j][i]=t
    Q=[[sum(t*M[i][j] for t,M in zip(z,BASIS)) for j in range(6)] for i in range(6)]
    assert positive(H) and positive(Q)
    return [F(sum(q)**3*t,D**4) for t in z[:4]]

def S4(k):return (1+2*k)**4/(27*((1-2*k)**4+2))
SL,SH=S4(K0),S4(K1);R=3*S0-1
ROOT=((F(0),F(0),F(0)),(R/2,F(0),F(0)),(F(0),R,F(0)),(F(0),F(0),R/3))
@lru_cache(None)
def lengths(p):
    u,v,w=p;a=(1+2*u+v)/3;b=(1-u+v)/3;c=(1-u-2*v)/3;s=a+w
    assert a>=b>=c and s>=a and F(1,3)<=s<=S0
    return a,b,c,s
@lru_cache(None)
def powers(p):return tuple(x**4 for x in lengths(p))
@lru_cache(None)
def target(p):
    t=2-(1-lengths(p)[3])/C;assert t>0;return t

def simple(T,kind):
    if kind=='L':return all(p[0]+p[1]<=EMAX and SL<=lengths(p)[3]**4<=SH for p in T)
    if kind=='T':return all(1+lengths(p)[3]+2*lengths(p)[2]<=target(p) for p in T)
    if kind=='J':return all(8*(1+lengths(p)[3]**4)<=target(p)**4 for p in T)
    raise ValueError(kind)

def lower_witness():
    t=F(748863,10**6);D=10**14
    def enclosure(x):
        n=isqrt(isqrt(x.numerator*D**4//x.denominator))
        assert F(n,D)**4<=x<F(n+1,D)**4
        return F(n,D),F(n+1,D)
    a=enclosure(2+t**4);s=enclosure(3*(2-t)**4);b=enclosure(16+2*(1-t)**4)
    assert 6*a[0]-3*b[1]>0
    assert 3*a[0]-s[1]>C*(6*a[1]-3*b[0])
    assert 8*(1+S0**4)<=(2-(1-S0)/C)**4

def decode(path):
    raw=lzma.decompress(base64.b64decode(path.read_text()));pos=0
    def get():
        nonlocal pos
        x=0;sh=0
        while True:
            y=raw[pos];pos+=1;x|=(y&127)<<sh;sh+=7
            if y<128:break
        return x//2 if x%2==0 else -(x+1)//2
    count=get();assert 0<count<10000
    coeffs=[];prev=[0]*13;dprev=0
    for _ in range(count):
        d=get();assert 3<=d<=10
        z=[round(F(v*10**d,10**dprev))+get() for v in prev]
        coeffs.append(support(d,z));prev=z;dprev=d
    tree=[]
    while pos<len(raw):tree.append(get())
    return coeffs,tree

def verify(path):
    lower_witness();coeffs,tree=decode(path);it=iter(tree)
    count={'L':0,'T':0,'J':0,'G':0};nodes=0;depth=0;stack=[(ROOT,0)]
    while stack:
        T,d=stack.pop();depth=max(depth,d);nodes+=1;rec=next(it)
        assert rec>=0
        if rec<6:
            i,j=EDGE[rec];m=tuple((a+b)/2 for a,b in zip(T[i],T[j]));A=list(T);B=list(T);A[i]=m;B[j]=m
            stack.append((tuple(B),d+1));stack.append((tuple(A),d+1))
        elif rec<9:
            kind='LTJ'[rec-6];assert simple(T,kind);count[kind]+=1
        else:
            f=coeffs[rec-9];assert all(sum(a*b for a,b in zip(f,powers(p)))<=target(p)**4 for p in T)
            count['G']+=1
    assert next(it,None) is None and nodes==2*sum(count.values())-1
    print('PASS exact exterior',nodes,'nodes',count,'depth',depth,'supports',len(coeffs))
if __name__=='__main__':verify(Path(__file__).with_name('schatten-pruned-agent7.b64'))

#!/usr/bin/env python3
"""Uniform full-sweep prefix, deterministic coarse suffix, dual replay, descendants."""
from pathlib import Path
import base64,zlib,ast
D=Path(__file__).parent.parent/'im-results'
H=[3,2,4,5,4,3,2,1,6,5,4,3,2,7,6,5,4,3,8,7,6,5,4,3,2,1,2,9,10,9,8,7,6,5,4,3,8,7,6,5,4,11,12,11,10,9,8,7,6,5,10,9,8,7,6,7,9,10,11,13,12,11,10,9,8,14,13,12,11,10,9,8,7]
T=[-2,-3,-4,-5,-6,-7,-1,-2,-3,-4,-5,-6,-4,-5,-3,-4,-2]
MARKS={16:[(3,0),(24,1),(11,0),(47,0),(32,0),(64,0),(75,0)],19:[(41,1),(73,0),(63,0),(81,0),(157,1),(112,0),(31,0),(21,0),(4,0)],22:[(14,0),(24,1),(59,1),(120,0),(162,1),(138,0),(154,1),(177,0),(232,0),(188,0),(214,1)]}
def step(p,j):
    i=2*j-2;a,b,c,d=p[i:i+4];assert a>c and b>c and b>d,(j,[a,b,c,d]);p[i:i+4]=[c,a,d,b]
def prefix(n):
    w=list(range(1,n))+H+[j for t in range(15,n-1) for j in range(t,t-7,-1)]+[n+t for t in T]
    assert n>=20 and len(w)==8*n-23
    return w
def coarse(k):
    m=k-2
    return [2*m-4,2*m-2,2*m-6,2*m]+[r for i in range(3,m-1) for r in (2*m-2*i-2,2*m-2*i+5)]+[1,7,3,5]
def bits(k):return set(range(1,2*k-14))|{2*k-13,2*k-6,2*k-5,2*k-4}
def target(k):
    B=bits(k);Q=[];p=coarse(k)
    def fr(r,b):return 2*r-(1 if r%2 else 2)+2*b
    for a,b in zip(p[::2],p[1::2]):Q.extend([fr(a,int(a in B)),fr(b,int(b in B)),fr(a,int(a not in B)),fr(b,int(b not in B))])
    return Q+list(range(4*k-7,4*k+1))
def source(k):
    s=next(l for l in (D/'odd-seeds.txt').read_text().splitlines() if l.startswith(str(k)+':')).split(':',1)[1]
    w=[]
    for z in s.split():
        a,b=map(int,z.split('-'));w.extend(range(a,b) if a<b else range(a-1,b-1,-1))
    if w[0]==k-1:w=[k-j for j in w]
    cut=4*k-6
    assert w[:cut]==[j for t in (k,k,k-1,k-1) for j in range(1,t)]
    return w[cut:]
def make(k):
    n=2*k;w=prefix(n);p=list(range(2*n,0,-1))
    for j in w:step(p,j)
    assert p==target(k)
    q=coarse(k)+list(range(2*k-3,2*k+1));V=bits(k);covered=set();marks=dict(MARKS[k]);tail=source(k)
    for i,j in enumerate(tail):
        a,b,c,d=q[2*j-2:2*j+2];step(q,j)
        if i in marks:
            tri=(a,b,c) if marks[i]==0 else (b,c,d);assert set(tri)<=V-covered;covered.update(tri)
        for z in [1,2,3,2,1] if marks.get(i)==0 else [3,2,1,2,3] if marks.get(i)==1 else [2,1,3,2]:
            t=2*j-2+z;step(p,t);w.append(t)
    assert covered==V and q==list(range(1,2*k+1)) and p==list(range(1,2*n+1))
    return w
def dual(n,w):
    p=list(range(2*n,0,-1));q=[(i+1)//2 for i in p]
    assert len(w)==n*(2*n-1)//3 and w[:n-1]==list(range(1,n))
    for j in w:
        assert 1<=j<n
        i=2*j-2;step(p,j);q[i+1],q[i+2]=q[i+2],q[i+1];q[i:i+2]=sorted(q[i:i+2]);q[i+2:i+4]=sorted(q[i+2:i+4]);assert q==[(v+1)//2 for v in p]
    assert p==list(range(1,2*n+1)) and q==[r for r in range(1,n+1) for _ in range(2)]
def odd_lift(k,w):
    """Same full-sweep PB construction as odd-lift.py, using literal identities."""
    n=2*k-1;b=[[(n-i,0),(n-i,1)] for i in range(n)];out=[]
    def mv(j,x=1,y=0):
        b[j-1][x],b[j][y]=b[j][y],b[j-1][x];b[j-1].sort();b[j].sort();out.append(j)
    for i in range(1,k):
        for j in range(i,n+1-i):mv(j)
    special=b[k-1][1]
    def lab(t):return k if t==special else (t[0]+1)//2
    for j in w[k-1:]:
        a=sorted(range(2),key=lambda x:(lab(b[j-1][x]),b[j-1][x]))[1];c=sorted(range(2),key=lambda x:(lab(b[j][x]),b[j][x]))[0]
        # At a clean distinct-rank seed, the transformed physical swap must be
        # the standard high/low swap; replay this literal choice as well.
        assert a==1 and c==0
        mv(j,a,c)
    assert [[lab(t) for t in p] for p in b[:k]]==[[i,i] for i in range(1,k+1)]
    for v in range(n,1,-1):
        for j in range((v+1)//2,v):mv(j)
    assert [[t[0] for t in p] for p in b]==[[i,i] for i in range(1,n+1)]
    dual(n,out);return out
def checkmarks(n,w,marks):
    p=list(range(2*n,0,-1));seen=set();m=dict(marks);assert len(m)==len(marks)
    for i,j in enumerate(w,1):
        a,b,c,d=p[2*j-2:2*j+2]
        if i in m:
            t=tuple(m[i]);assert i>=n and max(a,b,c,d)<2*n-1 and t in ((a,b,c),(b,c,d))
            assert set(t)<=set(range(2,2*n-1))-seen;seen.update(t)
        step(p,j)
    assert seen==set(range(2,2*n-1)) and p==list(range(1,2*n+1))
if __name__=='__main__':
    data={int(l.split(':')[0]):l.split(':',1)[1].strip() for l in (D/'full-prefix-certificates-agent80.txt').read_text().splitlines() if l and not l.startswith('#')}
    marks={int(l.split(':')[0]):ast.literal_eval(l.split(':',1)[1]) for l in (D/'full-prefix-descendant-marks-agent80.txt').read_text().splitlines() if l and not l.startswith('#')}
    for k in range(10,201):
        p=list(range(4*k,0,-1))
        for j in prefix(2*k):step(p,j)
        assert p==target(k)
    for k in MARKS:
        n=2*k;w=make(k);dual(n,w);assert w==list(zlib.decompress(base64.b64decode(data[n])))
        print('PASS full',n,len(w),'prefix',8*n-23,'tail',len(source(k)))
        q=odd_lift(n,w);checkmarks(2*n-1,q,marks[2*n-1]);print('PASS marked descendant',2*n-1,len(q),len(marks[2*n-1]))

#!/usr/bin/env python3
"""Sharp symmetric concave-thickness cover: exact lower dual + upper Bernstein.
SciPy generates only proposals; --verify uses the Python standard library.
Normalized height x=2h in [0,1], objective area=(1/2) integral b(x) dx.
"""
from fractions import Fraction as F
from math import isqrt, floor, ceil
from pathlib import Path
import argparse, json, hashlib
N=200
SQ=10**10
DUAL=10**10
GRID=10**9

def sqfloor(v):
    assert v>=0
    return F(isqrt((v.numerator*SQ*SQ)//v.denominator),SQ)

def model():
    x=[F(i,N) for i in range(N+1)]
    rows=[]
    for i,a in enumerate(x):
        for j in range(i,N+1):
            b=x[j]
            c=1-a*b+sqfloor((1-a*a)*(1-b*b))
            rows.append((((i,-2),) if i==j else ((i,-1),(j,-1)),-c))
    for i in range(N):
        rows.append((((i,-1),(i+1,1)),F(0)))
    for i in range(1,N):
        rows.append((((i-1,1),(i,-2),(i+1,1)),F(0)))
    c=[F(1,2*N)]*(N+1)
    c[0]/=2;c[-1]/=2
    return x,rows,c

def lower(weights):
    x,rows,c=model()
    r=[DUAL*v for v in c];v=F(0);seen=set()
    for i,w in weights:
        assert type(i) is int and type(w) is int and 0<=i<len(rows) and w>0 and i not in seen
        seen.add(i);row,b=rows[i];v-=w*b
        for j,a in row:r[j]+=w*a
    v+=sum(min(F(0),F(3,2)*a) for a in r)
    return v/DUAL

def bern2(vals):
    a=[[F(v) for v in row] for row in vals]
    for j in range(3):a[1][j]=2*a[1][j]-(a[0][j]+a[2][j])/2
    for i in range(3):a[i][1]=2*a[i][1]-(a[i][0]+a[i][2])/2
    return tuple(tuple(row) for row in a)

def split1(v):
    a,b,c=v;d=(a+b)/2;e=(b+c)/2;f=(d+e)/2
    return (a,d,f),(f,e,c)

def split2(B):
    L,R=zip(*(split1(row) for row in B))
    for H in (L,R):
        A,C=zip(*(split1(col) for col in zip(*H)))
        yield tuple(zip(*A));yield tuple(zip(*C))

def certify(B):
    stack=[(B,0)];n=0;depth=0
    while stack:
        B,k=stack.pop();n+=1;depth=max(depth,k)
        if min(v for row in B for v in row)>=0:continue
        if min(B[i][j] for i in (0,2) for j in (0,2))<0:
            raise AssertionError(('negative corner',k,B))
        assert k<20,('unresolved Bernstein cell',k,B)
        stack.extend((Q,k+1) for Q in split2(B))
    return n,depth

def upper(ordinates):
    b=list(map(F,ordinates));assert len(b)==N+1
    assert all(v>=0 for v in b)
    assert all(b[i]>=b[i+1] for i in range(N))
    assert all(b[i-1]+b[i+1]<=2*b[i] for i in range(1,N))
    xx=[F(i,2*N) for i in range(2*N+1)]
    yy=[b[i//2] if i%2==0 else (b[i//2]+b[i//2+1])/2 for i in range(2*N+1)]
    nodes=0;depth=0
    for i in range(N):
        for j in range(i,N):
            vals=[]
            for k in range(2*i,2*i+3):
                row=[]
                for l in range(2*j,2*j+3):
                    X,Y=xx[k],xx[l]
                    P=yy[k]+yy[l]-1+X*Y
                    assert P>=0,('negative square-root side',i,j,k,l)
                    row.append(P*P-(1-X*X)*(1-Y*Y))
                vals.append(row)
            n,d=certify(bern2(vals));nodes+=n;depth=max(depth,d)
    area=(sum(b[1:-1],F(0))+(b[0]+b[-1])/2)/(2*N)
    print('UPPER PASS',area,float(area),'width',float(b[0]),'nodes',nodes,'depth',depth,flush=True)
    return area

def generate(path):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    x,rows,c=model();I=[];J=[];V=[];rhs=[]
    for k,(row,b) in enumerate(rows):
        rhs.append(float(b))
        for i,v in row:I.append(k);J.append(i);V.append(float(v))
    A=coo_matrix((V,(I,J)),shape=(len(rows),N+1)).tocsr()
    R=linprog(list(map(float,c)),A_ub=A,b_ub=rhs,bounds=(0,1.5),method='highs')
    assert R.success,R.message
    weights=[[i,int(round(-v*DUAL))] for i,v in enumerate(R.ineqlin.marginals) if int(round(-v*DUAL))>0]
    v=lower(weights);print('LOWER PASS',v,float(v),'weights',len(weights),flush=True)
    b0=F(ceil(R.x[0]*GRID),GRID)
    slopes=[]
    for i in range(N):
        s=min(0,floor((R.x[i+1]-R.x[i])*N*GRID))
        slopes.append(min(s,slopes[-1]) if slopes else s)
    for eps in (F(1,100000),F(1,50000),F(1,25000),F(1,10000),F(1,5000)):
        b=[b0+eps]
        for s in slopes:b.append(b[-1]+F(s,N*GRID))
        try:u=upper(b)
        except AssertionError as e:
            print('buffer failed',eps,str(e)[:160],flush=True);continue
        rec={'N':N,'weights':weights,'ordinates':list(map(str,b)),'lower':str(v),'upper':str(u)}
        Path(path).write_text(json.dumps(rec,separators=(',',':')))
        return
    raise AssertionError('no certified upper')

def verify(path):
    r=json.loads(Path(path).read_text());assert r['N']==N
    if 'weight_unit' in r:
        assert type(r['weight_unit']) is int and r['weight_unit']>0
        weights=[[i,w*r['weight_unit']] for i,w in r['weights']]
        assert type(r['ord_den']) is int and r['ord_den']>0
        a=r['b0'];assert type(a) is int
        b=[F(a,r['ord_den'])]
        for d,k in r['diff_runs']:
            assert type(d) is int and type(k) is int and 0<k<=N
            for _ in range(k):
                a+=d;b.append(F(a,r['ord_den']))
        assert len(b)==N+1
    else:
        weights=r['weights'];b=r['ordinates']
    v=lower(weights);assert v==F(r['lower']) and v>=F(35515,100000)
    u=upper(b);assert u==F(r['upper']) and u<=F(35520,100000)
    print('EXACT BRACKET PASS',v,u,'sha256',hashlib.sha256(Path(path).read_bytes()).hexdigest(),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--verify',action='store_true');ap.add_argument('fixture');a=ap.parse_args()
    (verify if a.verify else generate)(a.fixture)

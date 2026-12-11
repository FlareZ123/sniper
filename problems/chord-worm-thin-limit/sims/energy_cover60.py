#!/usr/bin/env python3
"""Exact energy-oriented concave thickness cover (standard-library verifier).
Run --generate for SciPy proposals, --verify for independent rational replay.
Height normalized to x=2h. Upper: integer tensor Bernstein on all rectangles.
Lower: exact bounded-variable LP duals; no numerical optimizer in replay.
"""
from fractions import Fraction as F
from math import isqrt, comb, lcm, ceil, floor
from functools import lru_cache
from itertools import groupby
from pathlib import Path
import argparse,json,hashlib,gzip

Q=10**12
DUAL=10**10
SQ=10**12

def sqfloor(x):
    assert x>=0
    return F(isqrt((x.numerator*SQ*SQ)//x.denominator),SQ)

def trapezoid(n):
    w=[F(1,2*n)]*(n+1);w[0]/=2;w[-1]/=2;return w

def make_model(n,oriented):
    x=[F(i,n) for i in range(n+1)];m=n+1
    rows=[]
    if oriented:
        d=2*m
        for i,a in enumerate(x):
            for j,b in enumerate(x):
                u=1-b*b
                rad=(1-a*a)*u if i>=j else u*(u+2*a*(b-a))
                bound=(1+a*b-sqfloor(rad))/2
                rows.append((((i,1),(m+j,1),(d,-1)),bound))
        for o in (0,m):
            for i in range(n):rows.append((((o+i,1),(o+i+1,-1)),F(0)))
            for i in range(1,n):rows.append((((o+i-1,-1),(o+i,2),(o+i+1,-1)),F(0)))
        w=trapezoid(n);c=[-v for v in w]*2+[F(1,2)]
        cap=[F(0) if j in (0,m) else F(3,2) for j in range(2*m)]+[F(1,2)]
        return rows,c,cap,F(1,2)
    # General asymmetric concave cover lower relaxation from A7's exact
    # one-height margin theorem, without fixing a reflection convention.
    d=m
    for i,a in enumerate(x):
        rows.append((((i,-1),),a*a-1))
        rows.append((((i,-1),(d,-1)),(a*a-1-sqfloor(1-a*a))/2))
    rows += [(((0,1),(d,-1)),F(1)),(((0,-1),(d,1)),F(-1))]
    for i in range(n):rows.append((((i,-1),(i+1,1)),F(0)))
    for i in range(1,n):rows.append((((i-1,1),(i,-2),(i+1,1)),F(0)))
    return rows,trapezoid(n)+[F(0)],[F(3,2)]*m+[F(1,2)],F(0)

def exact_lower(n,oriented,weights):
    rows,c,cap,offset=make_model(n,oriented)
    residual=[DUAL*v for v in c];v=DUAL*offset;seen=set()
    for i,w in weights:
        assert type(i) is int and type(w) is int and 0<=i<len(rows) and w>0 and i not in seen
        seen.add(i);row,b=rows[i];v-=w*b
        for j,a in row:residual[j]+=w*a
    v+=sum(min(F(0),a*t) for a,t in zip(residual,cap))
    return v/DUAL

def optimize(n,oriented):
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    rows,c,cap,offset=make_model(n,oriented)
    I=[];J=[];V=[];rhs=[]
    for k,(row,b) in enumerate(rows):
        rhs.append(float(b))
        for j,a in row:I.append(k);J.append(j);V.append(a)
    A=coo_matrix((V,(I,J)),shape=(len(rows),len(c))).tocsr()
    R=linprog(list(map(float,c)),A_ub=A,b_ub=rhs,bounds=[(0,float(v)) for v in cap],method='highs')
    assert R.success,R.message
    weights=[[i,int(round(-v*DUAL))] for i,v in enumerate(R.ineqlin.marginals) if int(round(-v*DUAL))>0]
    lower=exact_lower(n,oriented,weights)
    print('LOWER PASS',oriented,lower,float(lower),'weights',len(weights),flush=True)
    return R.x,weights,lower

# Integer power polynomials in local variables t,u in [0,1]^2.
def mul(A,B):
    C={}
    for (i,j),a in A.items():
        for (k,l),b in B.items():
            p=(i+k,j+l);C[p]=C.get(p,0)+a*b
    return C

def add(A,B,k=1):
    C=A.copy()
    for p,b in B.items():C[p]=C.get(p,0)+k*b
    return C

def scale(A,k):return {p:a*k for p,a in A.items()}

@lru_cache(None)
def bern_transform(n,m):
    D=lcm(*(comb(n,a)*comb(m,b) for a in range(n+1) for b in range(m+1)))
    return tuple(tuple(tuple(((a,b),D*comb(i,a)*comb(j,b)//(comb(n,a)*comb(m,b)))
                       for a in range(i+1) for b in range(j+1))
                       for j in range(m+1)) for i in range(n+1))

def bern(A,n,m):
    assert all(0<=a<=n and 0<=b<=m for a,b in A)
    return tuple(tuple(sum(A.get(p,0)*w for p,w in cell) for cell in row) for row in bern_transform(n,m))

def split1(v):
    n=len(v)-1;v=list(v);L=[v[0]<<n];R=[v[-1]<<n]
    for k in range(1,n+1):
        v=[a+b for a,b in zip(v,v[1:])]
        L.append(v[0]<<(n-k));R.append(v[-1]<<(n-k))
    return tuple(L),tuple(reversed(R))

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
        if min(B[i][j] for i in (0,-1) for j in (0,-1))<0:
            raise AssertionError(('negative polynomial corner',k))
        assert k<30,('unresolved polynomial cell',k)
        stack.extend((T,k+1) for T in split2(B))
    return n,depth

def exact_upper(n,l,r,d):
    assert type(d) is int and d>=0
    assert len(l)==len(r)==n+1 and l[0]==r[0]==0
    for a in (l,r):
        assert all(type(v) is int and v>=0 for v in a)
        assert all(a[i+1]>=a[i] for i in range(n))
        assert all(a[i-1]+a[i+1]>=2*a[i] for i in range(1,n))
    assert l[-1]+r[-1]<=Q+d
    one={(0,0):n*n};nodes=0;dep=0
    for i in range(n):
        X={(0,0):i,(1,0):1};XX=mul(X,X)
        U=add(one,XX,-1)
        for j in range(n):
            Y={(0,0):j,(0,1):1};YY=mul(Y,Y);V=add(one,YY,-1)
            XY=mul(X,Y)
            # P=1+xy-2(l+r-d) multiplied by Q*n^2.
            P=add(scale(add(one,XY),Q),{(0,0):l[i]+r[j]-d,(1,0):l[i+1]-l[i],(0,1):r[j+1]-r[j]},-2*n*n)
            assert min(v for row in bern(P,1,1) for v in row)>=0,('negative square-root side',i,j)
            # On diagonal squares use the stricter unrestricted formula.
            # R2=R1-(1-y^2)(x-y)^2.
            if i>=j:rad=mul(U,V);m=2
            else:rad=mul(V,add(V,add(XY,XX,-1),2));m=4
            C=add(mul(P,P),rad,-Q*Q)
            try:nn,k=certify(bern(C,2,m))
            except AssertionError as e:raise AssertionError((i,j,e.args)) from e
            nodes+=nn;dep=max(dep,k)
    area=(F(Q+d,Q)/2-sum(w*F(a+b,Q) for w,a,b in zip(trapezoid(n),l,r)))
    print('UPPER PASS',area,float(area),'width',float(F(Q+d,Q)),'cells',nodes,'depth',dep,flush=True)
    return area

def pack(a):return [[v,len(list(g))] for v,g in groupby(y-x for x,y in zip(a,a[1:]))]
def unpack(r,n):
    a=[0]
    for v,k in r:
        assert type(v) is int and type(k) is int and 0<k<=n
        for _ in range(k):a.append(a[-1]+v)
    assert len(a)==n+1;return a

def make_candidate(a):
    out=[0];last=0
    for x,y in zip(a,a[1:]):
        last=max(last,floor((y-x)*Q))
        out.append(out[-1]+last)
    return out

def generate(path,n):
    x,wo,lo=optimize(n,True);_,wg,lg=optimize(n,False)
    m=n+1;l=make_candidate(x[:m]);r=make_candidate(x[m:2*m]);d0=ceil(x[-1]*Q)
    for eps in (F(1,10**6),F(2,10**6),F(5,10**6),F(1,10**5),F(2,10**5),F(5,10**5),F(1,10**4),F(2,10**4)):
        d=d0+ceil(eps*Q)
        try:u=exact_upper(n,l,r,d)
        except AssertionError as e:print('buffer failed',str(eps),str(e)[:200],flush=True);continue
        rec={'n':n,'Q':Q,'d':d,'l':pack(l),'r':pack(r),'upper':str(u),'oriented_lower':str(lo),'oriented_weights':wo,'general_lower':str(lg),'general_weights':wg}
        Path(path).write_text(json.dumps(rec,separators=(',',':')));return
    raise AssertionError('no certified upper')

def verify(path):
    raw=gzip.decompress(Path(path).read_bytes()) if str(path).endswith('.gz') else Path(path).read_bytes()
    rec=json.loads(raw);n=rec['n'];assert type(n) is int and 1<=n<=1000 and rec['Q']==Q
    for flag,k in [(True,'oriented'),(False,'general')]:
        lb=exact_lower(n,flag,rec[k+'_weights']);assert lb==F(rec[k+'_lower']);print('LOWER PASS',k,lb,float(lb),flush=True)
    u=exact_upper(n,unpack(rec['l'],n),unpack(rec['r'],n),rec['d']);assert u==F(rec['upper'])
    print('REPLAY PASS',hashlib.sha256(raw).hexdigest(),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--verify',action='store_true');ap.add_argument('--n',type=int,default=200);ap.add_argument('fixture');a=ap.parse_args()
    verify(a.fixture) if a.verify else generate(a.fixture,a.n)

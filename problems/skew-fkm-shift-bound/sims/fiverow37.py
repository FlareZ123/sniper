#!/usr/bin/env python3
"""Five-block absorption certificates. All arithmetic exact."""
from fourrow37 import *
from itertools import combinations
import math

def icbrt(x):
    if x==0:return 0
    l,h=0,1<<((x.bit_length()+2)//3)
    while l+1<h:
        m=(l+h)//2
        if m**3<=x:l=m
        else:h=m
    return h if h**3<=x else l

def triples(m,p):
    q,r=divmod(m,p**3); out=[]
    if q:out.append((q,p,p,p))
    if r:
        x=icbrt(r-1)+1; z,v=divmod(r,x*x)
        if z:out.append((1,x,x,z))
        for k,a,b in pairs(v,p):out.append((k,a,b,1))
    assert sum(k*a*b*c for k,a,b,c in out)==m
    return out

Q=4;FULL=tuple(range(1,Q+1)); C=list(tuple(c) for r in range(Q+1) for c in combinations(FULL,r))
X=C[1:5];Y=C[5:11];Z=C[11:15];W=();H=FULL

def scalar(a,C):
    f=[1]
    for m,k in groups(a,C):
        for j in range(1,k):f=[j*f[i]-(f[i-1] if i else 0) for i in range(len(f))]+[-f[-1]]
    return [0]*len(C)+f

def eq_alloc(v,k):
    a,b=divmod(v,k);return [a+1]*b+[a]*(k-b)

def budget5(a,detail=False):
    p=sum(a); assert len(a)==5 and p>=5
    M={c:mult(a,c) for c in C}
    B={(d,c):ratioB(a,d,c) for d in C for c in C if set(c)<=set(d)}
    F=[defaultdict(int) for _ in range(5)]
    for c in C:
        for j,z in enumerate(scalar(a,c)): F[j][c]+=z*M[c]
    cert=[]
    def lift(v,m,r,shifts=None):
        assert m>=0
        if not m:return
        if shifts is None:
            if r==1:ps=[(k,(b,c,d)) for k,b,c,d in triples(m,p)]
            elif r==2:ps=[(k,(b,c)) for k,b,c in pairs(m,p)]
            elif r==3:
                q,s=divmod(m,p);ps=[]
                if q:ps.append((q,(p,)))
                if s:ps.append((1,(s,)))
            else:ps=[(m,())]
        else:ps=[(1,shifts)];assert m==math.prod(shifts)
        for k,s in ps:
            cert.append((k,(0,)*r+s,v))
            for i,z in enumerate(polynomial(s)):
                for c,h in v.items():F[r+i][c]-=k*z*h
    def D(d,c):return {d:B[d,c],c:-1}
    def done(r):assert all(v==0 for v in F[r].values()),(a,r,F[r])
    lift({W:1},24,0,(1,2,3,4));done(0)
    for i,c in enumerate(X):
        ss=(2,3,5) if i in (0,3) else (2,2,5)
        if F[1][c]<math.prod(ss)*B[c,W]:return '1',None
        lift(D(c,W),math.prod(ss),1,ss)
        lift({c:1},F[1][c],1)
    done(1)
    for c in X:
        ys=[d for d in Y if set(c)<set(d)]
        assert F[2][c]<=0
        for d,k in zip(ys,eq_alloc(-F[2][c],3)):
            if F[2][d]<k*B[d,c]:return '2',None
            lift(D(d,c),k,2)
    for d in Y+[W]:
        if F[2][d]<0:return '2neg',None
        lift({d:1},F[2][d],2)
    done(2)
    if min(F[3][c] for c in X)<0:return '3X',None
    if F[3][W]<0:
        need=-F[3][W]; d=max(X,key=lambda d:F[3][d]//B[d,W]);
        if F[3][d]<need*B[d,W]:return '3W',None
        lift(D(d,W),need,3)
    for c in Y:
        zs=[d for d in Z if set(c)<set(d)]
        assert F[3][c]<=0
        for d,k in zip(zs,eq_alloc(-F[3][c],2)):
            if F[3][d]<k*B[d,c]:return '3',None
            lift(D(d,c),k,3)
    for d in Z+X+[W]:
        if F[3][d]<0:return '3neg',None
        lift({d:1},F[3][d],3)
    done(3)
    for c in Y:
        missing=sorted(set(H)-set(c))
        if missing[1]-missing[0]<2:continue
        i,j=missing;zi=tuple(x for x in H if x!=i);zj=tuple(x for x in H if x!=j)
        bi,bj=B[H,zi],B[H,zj]
        assert B[zi,c]==bj and B[zj,c]==bi and B[H,c]==bi*bj
        m=min(F[4][c],-F[4][zi]//bj,-F[4][zj]//bi)
        if m<0:return '4Y',None
        v={H:bi*bj,zi:-bj,zj:-bi,c:1}
        lift(v,m,4)
    for c in Z:
        if F[4][c]>0:return '4Z+',None
        k=-F[4][c]
        if F[4][H]<k*B[H,c]:return '4H',None
        lift(D(H,c),k,4)
    for c in X:
        if F[4][c]>=0:continue
        ys=[d for d in Y if set(c)<set(d) and max(set(H)-set(d))-min(set(H)-set(d))==1]
        preferred=(1,2) if c[0] in (1,2) else (3,4)
        zs=sorted(ys,key=lambda d:(d==preferred,F[4][d]//B[d,c]),reverse=True)
        for d in zs:
            k=min(-F[4][c],F[4][d]//B[d,c]);lift(D(d,c),k,4)
        if F[4][c]<0:return '4X',None
    if F[4][W]<0:
        for d in X+Y+Z+[H]:
            k=min(-F[4][W],F[4][d]//B[d,W]);lift(D(d,W),k,4)
            if F[4][W]==0:break
        if F[4][W]<0:return '4W',None
    for d in C:
        if F[4][d]<0:return '4neg',None
        lift({d:1},F[4][d],4)
    done(4)
    return 'ok',cert if detail else None

def expand_symbolic(a,cert):
    p=sum(a); f=[0]*(p+5)
    for m,s,v in cert:
        assert m>0 and len(s)==4 and min(s)>=0 and max(s)<=p
        for c,h in v.items():
            cs=polynomial(uword(a,c)+s)
            for i,x in enumerate(cs):f[i]+=m*h*x
    assert f==rankpoly(word(a)),(a,f,rankpoly(word(a)))
    return True

if __name__=='__main__':
 import argparse,time
 ap=argparse.ArgumentParser();ap.add_argument('--samples',type=int,default=2000);ap.add_argument('--pmin',type=int,default=32);ap.add_argument('--pmax',type=int,default=400);ap.add_argument('--positive',action='store_true');ap.add_argument('--fallback');args=ap.parse_args()
 if args.fallback:
    cc=Counter()
    for line in open(args.fallback):
        p,*a,z=map(int,line.split());a=tuple(a);f=rankpoly(word(a)); c=carry(f,p)
        if c is None:
            L=max(a);g=f
            for i in range(1,L+1):g=div1(g,i)
            c=carry(g,p);assert c is not None,a
            c={tuple(sorted(w+rise(L))):m for w,m in c.items()};cc['factored']+=1
        else:cc['carry']+=1
        assert expand(c,p+4,p)==f
    print(cc);raise SystemExit
 rng=random.Random(37);bad=Counter();examples={};start=time.monotonic()
 for _ in range(args.samples):
    p=rng.randint(args.pmin,args.pmax)
    if args.positive:
        c=sorted(rng.sample(range(1,p),4));a=tuple(y-x for x,y in zip([0]+c,c+[p]))
    else:
        c=sorted(rng.randint(0,p) for _ in range(4));a=tuple(y-x for x,y in zip([0]+c,c+[p]))
    b,cert=budget5(a,detail=(_<5));bad[b]+=1;examples.setdefault(b,a)
    if cert is not None and p<=100:expand_symbolic(a,cert)
 print(bad,examples,'seconds',time.monotonic()-start)

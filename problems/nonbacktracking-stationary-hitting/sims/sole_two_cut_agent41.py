"""Exact scalar bridge for essential two-cuts with high-cut completions.
No graph enumeration; analytic transport and inherited A57 margin theorem.
See ../im-results/sole-two-cut-agent41.md for the graph reduction.
"""
from fractions import Fraction as F
from math import ceil, comb, lcm
from functools import lru_cache
import nb_cap8_highcut_all_orders_agent57 as high

# Small exact bivariate polynomial primitives (power basis).
def add(*ps):
    z={}
    for p in ps:
        for ij,v in p.items():z[ij]=z.get(ij,0)+v
    return {ij:v for ij,v in z.items() if v}
def sc(p,x):return {ij:v*x for ij,v in p.items() if v*x}
def mul(p,q):
    z={}
    for (i,j),v in p.items():
        for (k,l),w in q.items():z[i+k,j+l]=z.get((i+k,j+l),0)+v*w
    return {ij:v for ij,v in z.items() if v}
def pw(p,n):
    z={(0,0):1}
    for _ in range(n):z=mul(z,p)
    return z
one={(0,0):1};a={(1,0):1};b={(0,1):1}
x=add(one,a);y=add(sc(one,2),b);D=add(y,a)
H=mul(mul(pw(x,2),pw(y,2)),pw(D,2))
PA=mul(mul(mul(add(one,b),x),pw(y,2)),D)
QA=mul(mul(add(one,b),add(D,x)),pw(y,2))
PB=mul(mul(mul(a,pw(x,2)),y),D)
QB=mul(mul(a,add(D,y)),pw(x,2))
Z=sc(mul(mul(mul(a,add(one,b)),add(a,sc(mul(b,y),-1))),pw(x,2)),2)

def terms(r,P,Q,low):
    r2,r3=pw(r,2),pw(r,3)
    m=r2 if low else one
    f1=add(sc(mul(P,r2),3),sc(mul(Q,add(sc(r2,3),sc(r3,2))),-1))
    u=sc(mul(P,r),3);du=sc(mul(P,r if low else one),3)
    f2=add(mul(P,add(sc(r2,4),sc(m,2))),sc(mul(Q,add(sc(r2,3),sc(r3,2),mul(r,m))),-1))
    return f1,u,du,f2

DA=6;DB=6

def matrix(p):
    assert all(0<=i<=DA and 0<=j<=DB for i,j in p)
    return tuple(tuple(p.get((i,j),0) for j in range(DB+1)) for i in range(DA+1))

@lru_cache(None)
def bases(bridge,alow,blow):
    r=add(a,sc(one,-1)) if bridge else a
    f1,u,du,f2=terms(r,PA,QA,alow)
    g1,v,_,g2=terms(b,PB,QB,blow)
    offset=add(sc(Z,3),sc(add(mul(PA,a),sc(mul(QA,pw(a,2)),-1)),6) if bridge else {})
    return tuple((matrix(add(offset,f,g)),matrix(u if i==0 else {}),matrix(du if i==0 else {}),matrix(v if j==0 else {})) for i,f in enumerate((f1,f2)) for j,g in enumerate((g1,g2)))

HM=matrix(sc(H,3))

@lru_cache(None)
def transform(d,lo,hi):
    # Bernstein coefficients of monomial t^i after t=lo+(hi-lo)x.
    raw=tuple(tuple(sum(F(comb(i,u)*comb(k,u),comb(d,u))*lo**(i-u)*(hi-lo)**u
                        for u in range(min(k,i)+1)) for i in range(d+1)) for k in range(d+1))
    den=lcm(*(x.denominator for row in raw for x in row))
    return tuple(tuple(int(x*den) for x in row) for row in raw)

def matmul(A,B):
    BT=tuple(zip(*B))
    return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in BT) for row in A)

def bernstein(lo,hi,bl,bh,bridge,alow,blow,limit,U,V,du):
    den=lcm(limit.denominator,U.denominator,V.denominator,du.denominator)
    L,U,V,du=(int(x*den) for x in (limit,U,V,du))
    A=transform(DA,lo,hi);BT=tuple(zip(*transform(DB,bl,bh)))
    out=[]
    for f,u,d,v in bases(bridge,alow,blow):
        P=tuple(tuple(L*HM[i][j]-den*f[i][j]-U*u[i][j]-du*d[i][j]-V*v[i][j]
                      for j in range(DB+1)) for i in range(DA+1))
        out.append(matmul(matmul(A,P),BT))
    return tuple(out)

def certificate(a0,a1,b1,U,V,du,bridge,limit):
    boxes=0
    a_break=F(2 if bridge else 1)
    A=sorted(set((a0,a1)+((a_break,) if a0<a_break<a1 else ())))
    B=sorted(set((F(0),b1)+((F(1),) if 0<1<b1 else ())))
    for al,ah in zip(A,A[1:]):
        for bl,bh in zip(B,B[1:]):
            polys=bernstein(al,ah,bl,bh,bridge,ah<=a_break,bh<=1,limit,U,V,du)
            assert any(min(min(row) for row in m)>0 for m in polys),(a0,a1,b1,U,V,du,bridge,limit,al,ah,bl,bh)
            boxes+=1
    return boxes

B = -high.M
DELTA = F(1,3)-B

# Incremental evaluation of A57's identical acyclic-flow recurrence.
_flow = {}
def flow(n,p):
    assert n>=2 and p>=1
    f=_flow.setdefault(p,[0])
    for i in range(len(f),n-1):
        f.append(min(f[i-s]+min(4*s,p+s*(s-1)//2)
                     for s in range(1,min(i,8)+1)))
    return p+f[n-2]

@lru_cache(None)
def R(n,p): return F(flow(n,p),p*p)
@lru_cache(None)
def W(n,p): return F(flow(n,p),flow(n,p)+p*p)

def margins():
    # The finite-formula endpoint bound is valid for all n>=23, even
    # where A57 used the coarser affine tail. The DP is unchanged.
    for p in (1,2,3,4,5,6,7):
        for n in range(2,35): assert flow(n,p)==high.flowlength(n,p)
    high.flowlength=flow
    out={}; thresholds={}
    for k in (2,4,6):
        threshold=1+ceil((3*DELTA-high.INTERCEPT[k])/high.GAP)
        assert threshold-1>=high.START_N[k]
        assert (high.GAP*(threshold-1)+high.INTERCEPT[k])/3>=DELTA
        assert (high.GAP*(threshold-2)+high.INTERCEPT[k])/3<DELTA
        thresholds[k]=threshold
        small={}
        for n in range(23,threshold):
            m=min(high.endpoint_margins(n,k))/3
            assert m>0,(n,k,m)
            if m<DELTA:small[n]=m
        out[k]=small
    return out,thresholds


EPS=F(1,1000)

def main():
    small,thresholds=margins();print('tail order thresholds',thresholds,flush=True)
    print('small-margin orders', {k:(len(v),min(v),max(v)) for k,v in small.items()},flush=True)
    assert B>F(5,36)
    count=0;allnodes=0
    for k in (2,4,6):
        pairs=nodes=0
        for na,ma in small[k].items():
            for nb,mb in small[2].items():
                if ma+mb>=DELTA:continue
                pairs+=1;limit=B+ma+mb
                b1=R(nb-1,7);V=W(nb-1,6)
                # Ordinary ports on A: nonroot cut endpoints.
                a1=R(na,7);U=max(W(na,6),W(na,k-1))
                for rootport in (False,True):
                    if not rootport:
                        args=(F(0),a1,b1,U,V,F(0),False)
                    elif k==2:
                        args=(F(1),1+R(na-1,7),b1,W(na-1,6),V,F(0),True)
                    else:
                        u=W(na,6);du=max(F(0),W(na,k-2)-u)
                        args=(F(0),R(na,k-1),b1,u,V,du,False)
                    z=certificate(*args,limit-EPS);nodes+=z
        count+=pairs;allnodes+=nodes
        print('k',k,'pairs',pairs,'boxes',nodes,flush=True)
    assert (count,allnodes)==(1709,13672)
    print('PASS',count,'order pairs',2*count,'port cases',allnodes,'boxes; margin >=',EPS,flush=True)
if __name__=='__main__':main()

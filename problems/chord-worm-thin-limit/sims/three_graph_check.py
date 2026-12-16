#!/usr/bin/env python3
"""Exact lower certificate for P+S+T thin-worm graphs.
SciPy/NumPy propose polygons and rational weights; every accepted leaf is
verified by integer arithmetic. No floating-point outcome is a premise.
"""
from fractions import Fraction as F
from itertools import combinations
from math import floor
import sys
import json

X0=24;Y0=336;W=10**9;TARGET=F(57,160)
# (integer local x, constant y numerator, graph label 0=P,1=S,2=T)
BASE=[(i,i*(24-i),0) for i in range(25)]+[(0,0,1),(6,84,1),(18,-84,1),(24,0,1)]

def data(sign):
    pts=BASE+[(0,0,2),(12,168*sign,2),(24,0,2)]
    Y=[]
    for x,y,g in pts:
        row=[y,0,0,0,0]
        if g:row[2*g-1]=14*(24-x);row[2*g]=14*x
        Y.append(row)
    return pts,Y

def hull_indices(x,y):
    import numpy as np
    order=np.lexsort((y,x));lo=[];hi=[]
    def cross(i,j,k):return (x[j]-x[i])*(y[k]-y[i])-(y[j]-y[i])*(x[k]-x[i])
    for i in order:
        while len(lo)>=2 and cross(lo[-2],lo[-1],i)<=1e-14:lo.pop()
        lo.append(i)
    for i in order[::-1]:
        while len(hi)>=2 and cross(hi[-2],hi[-1],i)<=1e-14:hi.pop()
        hi.append(i)
    return lo[:-1]+hi[:-1]

def propose(V,D,pts,Y):
    import numpy as np
    from scipy.optimize import linprog
    b=[sum(v[j] for v in V)/(3*D*24) for j in range(2)]
    x=np.array([xx/24+(b[g-1] if g else 0) for xx,y,g in pts]);Y=np.array(Y)/Y0
    a=np.zeros(4);cuts=[];polys=[];last=-1.;res=None
    for _ in range(80):
        y=Y[:,0]+Y[:,1:]@a;poly=hull_indices(x,y)
        idx=np.array(poly);co=((np.roll(x[idx],1)-np.roll(x[idx],-1))[:,None]*Y[idx]).sum(axis=0)*.5
        val=co[0]+co[1:]@a
        if val<=last+2e-7:break
        cuts.append(co);polys.append([int(i) for i in poly]);A=np.array(cuts)
        res=linprog([0,0,0,0,1],A_ub=np.column_stack([A[:,1:],-np.ones(len(A))]),b_ub=-A[:,0],bounds=[(-float(2*TARGET),float(2*TARGET))]*4+[(0,None)],method='highs')
        if not res.success:raise RuntimeError(res.message)
        last=res.fun;a=res.x[:-1]
    assert res is not None
    weights=[max(0,floor(-float(v)*W)) for v in res.ineqlin.marginals]
    j=max(range(len(weights)),key=weights.__getitem__);weights[j]+=W-sum(weights)
    assert weights[j]>=0 and sum(weights)==W
    return [(w,p) for w,p in zip(weights,polys) if w],last

def exact_leaf(V,D,pts,Y,cert):
    # V are the vertices of a triangle in the b*24 plane, scaled by D.
    if not cert or sum(w for w,_ in cert)!=W:return None
    xs=[[x*D+(v[g-1] if g else 0) for x,y,g in pts] for v in V]
    C=[[0]*5 for _ in V]
    for weight,poly in cert:
        if type(weight) is not int or weight<=0 or len(poly)<3 or len(set(poly))!=len(poly):return None
        if not all(type(i) is int and 0<=i<len(pts) for i in poly):return None
        signs=[]
        for i,j in zip(poly,poly[1:]+poly[:1]):
            ds=[xx[j]-xx[i] for xx in xs]
            if min(ds)<0<max(ds):return None
            z=sum(ds)
            if z:signs.append(1 if z>0 else -1)
        if sum(a!=b for a,b in zip(signs,signs[1:]+signs[:1]))>2:return None
        for k,xx in enumerate(xs):
            for i,j,l in zip(poly[-1:]+poly[:-1],poly,poly[1:]+poly[:1]):
                delta=weight*(xx[i]-xx[l])
                for t in range(5):C[k][t]+=delta*Y[j][t]
    # Weighted shoelace area at a vertex is (g+sum c_i endpoint_i)/(2*24*D*336*W).
    # Every endpoint ordinate has absolute value <=2*TARGET, by anchored span.
    den=2*X0*D*Y0*W
    nums=[TARGET.denominator*z[0]-2*TARGET.numerator*sum(abs(t) for t in z[1:]) for z in C]
    if min(nums)<=TARGET.numerator*den:return None
    return F(min(nums),TARGET.denominator*den)

def children(V,D):
    i,j=max(combinations(range(3),2),key=lambda ij:sum((a-b)**2 for a,b in zip(V[ij[0]],V[ij[1]])))
    vv=[tuple(2*a for a in v) for v in V];mid=tuple(a+b for a,b in zip(V[i],V[j]));A=vv.copy();B=vv.copy();A[i]=mid;B[j]=mid
    return tuple(A),tuple(B),2*D

def roots(ilo,ihi):
    for i in range(ilo,ihi):
        for j in range(-11,11):
            yield (i,j,0),((i,j),(i+1,j),(i+1,j+1))
            yield (i,j,1),((i,j),(i+1,j+1),(i,j+1))

def run(sign,ilo=-11,ihi=11,records=None):
    pts,Y=data(sign);stack=[(key,V,1,'') for key,V in roots(ilo,ihi)]
    initial=len(stack);nodes=leaves=maxdepth=0;best=None;polys=0
    while stack:
        key,V,D,path=stack.pop();nodes+=1;depth=len(path)
        cert,proposal=propose(V,D,pts,Y)
        lb=exact_leaf(V,D,pts,Y,cert)
        if lb is not None:
            leaves+=1;maxdepth=max(maxdepth,depth);polys+=len(cert);best=lb if best is None else min(best,lb)
            if records is not None:records.append([sign,list(key),path,cert])
        else:
            assert depth<22,(sign,V,D,depth,proposal)
            A,B,E=children(V,D);stack.append((key,A,E,path+'0'));stack.append((key,B,E,path+'1'))
        if nodes%200==0:print('progress',sign,ilo,ihi,nodes,leaves,'stack',len(stack),'depth',maxdepth,flush=True)
    assert nodes==2*leaves-initial
    print('PASS',sign,ilo,ihi,'initial',initial,'leaves',leaves,'polygons',polys,'depth',maxdepth,'min',float(best),flush=True)
    return best

def verify(records,segments):
    leaves={}
    for sign,key,path,cert in records:
        k=(sign,tuple(key),path)
        assert k not in leaves and isinstance(path,str) and len(path)<=22 and all(c in '01' for c in path)
        leaves[k]=cert
    best=None;count=0;polys=0
    for sign,ilo,ihi in segments:
        pts,Y=data(sign)
        for key,V in roots(ilo,ihi):
            stack=[(V,1,'')]
            while stack:
                V,D,path=stack.pop();k=(sign,key,path)
                if k in leaves:
                    cert=leaves.pop(k);lb=exact_leaf(V,D,pts,Y,cert)
                    assert lb is not None,(k,V,D)
                    best=lb if best is None else min(best,lb);count+=1;polys+=len(cert)
                else:
                    assert len(path)<22,('missing leaf',k)
                    A,B,E=children(V,D);stack.extend([(A,E,path+'0'),(B,E,path+'1')])
    assert not leaves,('unused leaves',len(leaves))
    print('VERIFY PASS',count,'leaves',polys,'polygons','exact min',best,flush=True)
    return best

SEGMENTS=[(1,-11,-5),(1,-5,-3),(1,-3,-2),(1,-2,-1),(1,-1,0),(1,0,1),(1,1,3),(1,3,11),(-1,-11,0),(-1,0,11)]
if __name__=='__main__':
    assert F(40,189)+F(4,21)*(F(11,24)+F(1,3))>TARGET
    if len(sys.argv)>1 and sys.argv[1]=='--verify':
        # Default verification always requires coverage of the FULL target domain.
        with open(sys.argv[2]) as f:verify(json.load(f),SEGMENTS)
    elif len(sys.argv)>1 and sys.argv[1]=='--emit':
        records=[]
        for seg in SEGMENTS:run(*seg,records=records)
        verify(records,SEGMENTS)
        with open(sys.argv[2],'w') as f:json.dump(records,f,separators=(',',':'))
    elif len(sys.argv)>1:run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]))
    else:
        for seg in SEGMENTS:run(*seg)

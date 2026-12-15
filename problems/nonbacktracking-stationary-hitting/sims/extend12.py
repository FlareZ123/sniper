"""Small edge/path completion bridge; exact rational Bernstein checks."""
from fractions import Fraction as F
from math import ceil
from functools import lru_cache
import sole_two_cut_agent41 as s
from small_cap_margin41 import margin
import nb_cap8_highcut_all_orders_agent57 as high

def data():
    high.flowlength=s.flow
    neg=min(margin(n,k) for k in (2,4,6) for n in range(10,23))
    threshold=s.DELTA-neg
    m={}
    for k in (2,4,6):
        lim=1+ceil((3*threshold-high.INTERCEPT[k])/high.GAP)
        assert (high.GAP*(lim-1)+high.INTERCEPT[k])/3>=threshold
        assert (high.GAP*(lim-2)+high.INTERCEPT[k])/3<threshold
        m[k]={n:margin(n,k) if n<23 else min(high.endpoint_margins(n,k))/3 for n in range(10,lim)}
        m[k]={n:x for n,x in m[k].items() if x<threshold}
        print(k,lim,len(m[k]),max(m[k]),flush=True)
    return m

def bounds(na,nb,k,rootport):
    b0=F(1,4);b1=s.R(nb-1,7);V=s.W(nb-1,6)
    if nb<=14:
        b1=min(b1,F(2,17-nb))
    if not rootport:
        a0=F(2,7);a1=s.R(na,7);U=max(s.W(na,6),s.W(na,k-1));du=F(0);bridge=False
        if na<16:a1=min(a1,F(2,16-na))
    elif k==2:
        a0=F(5,4);a1=1+s.R(na-1,7);U=s.W(na-1,6);du=F(0);bridge=True
        if na<17:a1=min(a1,1+F(2,17-na))
    else:
        a0=F(1,k-1)+F(1,7);a1=s.R(na,k-1);U=s.W(na,6);du=max(F(0),s.W(na,k-2)-U);bridge=False
        alt=F(1,k-1)+s.R(na-1,8-k//2)
        a1=min(a1,alt)
        rootedge_alt=F(1,k-2)+s.R(na-1,8-k//2)
        du=max(F(0),min(s.W(na,k-2),rootedge_alt/(1+rootedge_alt))-U)
        if na<k+8:a1=min(a1,F(2,k+8-na))
    return a0,a1,b0,b1,U,V,du,bridge

def check(args,limit,depth=0):
    a0,a1,b0,b1,U,V,du,bridge=args
    if a0>a1 or b0>b1:return True,0
    ab=F(2 if bridge else 1);A=sorted(set((a0,a1)+((ab,) if a0<ab<a1 else ())))
    B=sorted(set((b0,b1)+((F(1),) if b0<1<b1 else ())))
    if len(A)==1:A*=2
    if len(B)==1:B*=2
    count=0
    def box(al,ah,bl,bh,d):
        nonlocal count
        count+=1
        polys=s.bernstein(al,ah,bl,bh,bridge,ah<=ab,bh<=1,limit,U,V,du)
        if any(min(min(row) for row in m)>0 for m in polys):return True
        if d==0:return False
        if ah-al>=bh-bl:
            mid=(al+ah)/2
            return box(al,mid,bl,bh,d-1) and box(mid,ah,bl,bh,d-1)
        mid=(bl+bh)/2
        return box(al,ah,bl,mid,d-1) and box(al,ah,mid,bh,d-1)
    return all(box(al,ah,bl,bh,depth) for al,ah in zip(A,A[1:]) for bl,bh in zip(B,B[1:])),count

if __name__=='__main__':
    m=data();ncase=boxes=0
    for k in (2,4,6):
        for na,ma in m[k].items():
            for nb,mb in m[2].items():
                if min(na,nb)>=23 or na+nb-1<=22 or ma+mb>=s.DELTA:continue
                for rootport in (False,True):
                    args=bounds(na,nb,k,rootport);ok,c=check(args,s.B+ma+mb-F(1,1000),depth=2)
                    ncase+=1;boxes+=c
                    assert ok,(k,na,nb,rootport,ma,mb,args)
        print('k',k,'ncase',ncase,'boxes',boxes,flush=True)
    assert (ncase,boxes)==(3848,10654)
    print('PASS small edge/path',ncase,boxes,'margin >= 1/1000')

"""Small two-path completion bridge, including exact dense-shore target-star loss."""
from fractions import Fraction as F
from math import ceil
from functools import lru_cache
import adjacent_two_cut_agent41 as t
import sole_two_cut_agent41 as s
from small_cap_margin41 import margin
import nb_cap8_highcut_all_orders_agent57 as high
import nb_cap8_highcut_metric_agent57 as m

@lru_cache(None)
def mm(k,n,rootport):
    a,b,z,lens=t.profile(k,n);sn=len(lens)
    if n>=11:return t.metric_margin(a,b,z,lens,rootport)
    vv=[]
    for es in m.edge_profiles(a,b,z,sn):
        if a and es[0][0]!=int(rootport):continue
        if b and es[0][1]!=int(rootport):continue
        qref=lambda K:m.qlam(a,b,z,sn,K)
        us=[m.length_bound(a,b,z,sn,es,lens,B,qref) for B in (10,12,14,16,18)]
        if us[0] is not None:vv.append(min(us))
    return (m.target(a,b,z)-max(vv))/3 if vv else None

def data():
    high.flowlength=m.L=s.flow
    small={};cases=[(2,False),(4,False),(4,True),(6,False),(6,True)]
    for k,rp in cases:
        small[k,rp]={n:mm(k,n,rp) for n in range(9,21 if k==2 else 22) if mm(k,n,rp) is not None}
        print('smallA',k,rp,len(small[k,rp]),flush=True)
    smallB={n:margin(n,2) for n in range(10,23)}
    neg=min(list(smallB.values())+[v for d in small.values() for v in d.values()]);threshold=t.DELTA-neg
    print('negative',neg,'threshold',threshold,flush=True)
    tail=1+ceil((3*threshold-high.INTERCEPT[2])/high.GAP)
    assert (high.GAP*(tail-1)+high.INTERCEPT[2])/3>=threshold
    assert (high.GAP*(tail-2)+high.INTERCEPT[2])/3<threshold
    B={**smallB}
    for nb in range(23,tail):
        x=max(min(high.endpoint_margins(nb,2))/3,t.metric_margin(0,0,nb-1,(2,)))
        if x<threshold:B[nb]=x
    print('B tail',tail,len(B),flush=True)
    for k,rp in cases:
        a,b,z,lens=t.profile(k,100);sn=len(lens)
        c=m.CONST+m.G[4]*a+m.G[6]*b+m.S*sn-m.G[8]*(a+b)
        lim=ceil((3*threshold-c)/m.G[8]);assert (m.G[8]*lim+c)/3>=threshold
        for n in range(21 if k==2 else 22,lim):
            v=mm(k,n,rp)
            if v<threshold:small[k,rp][n]=v
        print('A tail',k,rp,lim,len(small[k,rp]),flush=True)
    return small,B

def bounds(na,nb,k,rootport):
    n=na+(1 if k==2 else 0)
    if k==2:U=s.W(n,1);du=F(0);a1=s.W(n,6)
    elif rootport:
        U=s.W(n,6);alt=F(1,k-2)+s.R(n-1,8-k//2)
        a1=min(s.W(n,k-2),alt/(1+alt));du=max(F(0),a1-U)
    else:U=max(s.W(n,6),s.W(n,k-1));a1=s.W(n,6);du=F(0)
    a0=m.ell(k-1 if rootport else 7,7)
    if rootport:
        if n<k+8:a1=min(a1,F(2,k+8-n))
    else:
        if n<16:a1=min(a1,F(2,16-n))
    V=s.W(nb-1,6);b1=s.R(nb-1,7);b0=F(1,4)
    if nb<=14:b1=min(b1,F(2,17-nb))
    return a0,a1,b0,b1,U,V,du

def exact_B10(al,ah,limit,U,du):
    # B=K9 minus port edge; R=2/7, q^2=1/49 on 14 edges.
    b=F(2,7);C1=F(3,49);C2=b*b+F(2,3)*b**3+F(2,3*343)
    from sole_two_cut_agent41 import add,sc,mul,pw,one,a,matrix,matmul,transform,terms,DA,DB
    from math import lcm
    z=add(sc(t.Z,3),sc(t.PB,6*C1),sc(t.QB,-3*C2))
    a2=pw(a,2);a3=pw(a,3);a4=pw(a,4);c=add(one,sc(a,-1));c2=pw(c,2)
    # F1: direct-edge leverage is a, current a; root remaining terminal energy <= (1-a)^2.
    F1=add(sc(mul(t.PA,add(a2,a3,sc(add(a,sc(a2,-1)),U),sc(c2,du))),3),sc(mul(t.QA,add(sc(a2,3),sc(a3,2),a4)),-1))
    # F2: the remaining current is at most min(a,1-a), and Q4 <= a^4 + min(...)^2*(a-a^2).
    Q4=add(a4,mul(c2 if al>=F(1,2) else a2,add(a,sc(a2,-1))))
    # Q4/a is polynomial; the coefficient multiplying Q4 is positive.
    assert all(i>=1 for i,j in Q4)
    qdiv={(i-1,j):v for (i,j),v in Q4.items()}
    F2=add(mul(t.PA,add(sc(a2,4),sc(qdiv,2))),sc(mul(t.QA,add(sc(a2,3),sc(a3,2),Q4)),-1))
    for f in (F1,F2):
        # J0-Jcross loss for nine B targets, minimized by symmetric source coupling.
        lossden=add(sc(t.D,42),sc(one,8))
        lossnum=add(sc(mul(t.H,lossden),F(21,1674)),sc(mul(mul(pw(add(sc(t.D,3),sc(t.b,4)),2),pw(t.x,2)),pw(t.y,2)),F(6,7)))
        pol=add(mul(add(sc(t.H,3*limit),sc(z,-1),sc(f,-1)),lossden),lossnum)
        den=lcm(*(F(v).denominator for v in pol.values()))
        dA=max(i for i,j in pol);dB=max(j for i,j in pol)
        P=tuple(tuple(pol.get((i,j),0)*den for j in range(dB+1)) for i in range(dA+1))
        A=transform(dA,al,ah);BT=tuple(zip(*transform(dB,b,b)))
        coeff=matmul(matmul(A,P),BT)
        if min(min(row) for row in coeff)>0:return True
    return False

def check(args,limit,depth=0,nb=None):
    a0,a1,b0,b1,U,V,du=args
    if a0>a1 or b0>b1:return True,0
    if nb==10:b0=b1=F(2,7)
    B=sorted(set((b0,b1)+((F(1),) if b0<1<b1 else ())))
    if len(B)==1:B*=2
    count=0
    def box(al,ah,bl,bh,d):
        nonlocal count
        count+=1
        if (exact_B10(al,ah,limit,U,du) if nb==10 else t.bernstein(al,ah,bl,bh,limit,U,V,du)):return True
        if d==0:return False
        if ah-al>=bh-bl:
            mid=(al+ah)/2
            return box(al,mid,bl,bh,d-1) and box(mid,ah,bl,bh,d-1)
        mid=(bl+bh)/2
        return box(al,ah,bl,mid,d-1) and box(al,ah,mid,bh,d-1)
    A=[a0,F(1,2),a1] if nb==10 and a0<F(1,2)<a1 else [a0,a1]
    return all(box(al,ah,bl,bh,depth) for al,ah in zip(A,A[1:]) for bl,bh in zip(B,B[1:])),count

if __name__=='__main__':
    A,B=data();ncase=boxes=0
    for (k,rp),aa in A.items():
        pc=bc=0
        for na,ma in aa.items():
            for nb,mb in B.items():
                n=na+(1 if k==2 else 0)
                if n+1>=23 and nb>=23 or n+nb-1<=22 or ma+mb>=t.DELTA:continue
                args=bounds(na,nb,k,rp);ok,c=check(args,ma+mb-t.EXCESS-F(1,1000),depth=2,nb=nb)
                ncase+=1;boxes+=c;pc+=1;bc+=c
                assert ok,(k,na,nb,rp,ma,mb,args)
        print('k',k,rp,'cases',pc,'boxes',bc,flush=True)
    assert (ncase,boxes)==(3164,5256)
    print('PASS small two-path',ncase,boxes,'margin >= 1/1000')

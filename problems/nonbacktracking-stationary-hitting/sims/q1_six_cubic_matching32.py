#!/usr/bin/env python3
"""Exact finite arithmetic and shorting for the six-spoke cubic direct-edge case."""
from fractions import Fraction as Q
from itertools import combinations,product
from q1_four_spoke32 import inverse

def conduct(b,r):return 1/(1-Q(1,b)-Q(1,r))

def candidates(t,e):
    # m_S/t = 3-j/t or 6-j/t, respectively. All matched hidden
    # endpoints have common r and label one. The total hidden degree < 8t.
    for j in range(1,(t//2 if e==1 else t+1)+1):
        for r in range(3,8*t):
            den=j*(2*r-3)-3*t
            if den<=0:continue
            d=Q(3*t*((r-3) if e==1 else (3*r-6)),den)
            if d.denominator!=1 or d<2*t or d<=r:continue
            m=d*((3 if e==1 else 6)-Q(j,t))
            if m.denominator!=1:continue
            for k in range(1,t//2+1):
                if e==1 and (k<=j or r>t+k-j):continue
                yield j,r,int(d),int(m),k

def gdata(t,d,r,m):
    R=Q(2,3)-Q(1,d);c=1/R;T=Q(2,3)-Q(1,r);h=1/T
    p=Q(1,3)+Q(1,d)-Q(1,m);x=R*p
    gz=x+T*(1-R-T)-T/m*(2+R*(h-6))
    req=(t-1)*c*(1-p)/(t*p-1)
    return R,c,T,h,p,x,gz,req

def filter_label2(t):
    for j,r,d,m,k in candidates(t,2):
        R,c,T,h,p,x,gz,req=gdata(t,d,r,m)
        if gz<R/t+T/r:continue
        if req>3+h-h/r:continue
        if k*2<t and req>4:continue
        yield j,r,d,m,k

def contrast(t,d,r,m):
    R,c,T,h,p,x,gz,req=gdata(t,d,r,m)
    D=c+6+h;rA=Q(2,9)-Q(2,3*m)
    rz=(D*D*rA-2*D)/(h*h)
    return rz

def shape_check(edges):
    d,r,m,t=18,3,87,6
    R,c,T,h,p,x,gz,req=gdata(t,d,r,m);rz=contrast(t,d,r,m)
    n=max(max(e) for e in edges)+1
    deg=[sum(z in e for e in edges) for z in range(n)]
    pairs=list(combinations(range(n),2));stubs=[3-a for a in deg];count=0
    for ms in product(*(range(1+min(stubs[i],stubs[j])) if (i,j) not in edges else [0] for i,j in pairs)):
        ds=[0]*n
        for (i,j),m0 in zip(pairs,ms):ds[i]+=m0;ds[j]+=m0
        if any(a>b for a,b in zip(ds,stubs)):continue
        count+=1
        rem=[a-b for a,b in zip(stubs,ds)];S=sum(rem)*3
        M=[[Q(0) for _ in range(t+n)] for _ in range(t+n)]
        def edge(i,j,h):
            M[i][i]+=h;M[j][j]+=h;M[i][j]-=h;M[j][i]-=h
        for i,(z,w) in enumerate(edges):
            a,b=2*i,2*i+1;M[a][a]+=c;M[b][b]+=c
            edge(a,b,Q(3));edge(a,t+z,h);edge(b,t+w,h)
        for (i,j),m0 in zip(pairs,ms):
            if m0:edge(t+i,t+j,Q(3*m0))
        if S:
            for i in range(n):
                M[t+i][t+i]+=3*rem[i]
                for j in range(n):M[t+i][t+j]-=Q(9*rem[i]*rem[j],S)
        G=inverse(M)
        if any(G[i][i]>x for i in range(t)) or any(G[t+i][t+i]>gz for i in range(n)):continue
        if any(G[t+i][t+i]+G[t+j][t+j]-2*G[t+i][t+j]>rz for i,j in edges):continue
        if any(G[t+i][t+i]+G[t+j][t+j]-2*G[t+i][t+j]>Q(2,9)-Q(1 if m0==1 else 2,3*m) for (i,j),m0 in zip(pairs,ms) if m0):continue
        raise AssertionError((edges,ms,rem))
    print("shape",edges,"excluded",count)

def main():
    # r>=5 when m/d>=5/2, but d>=12. No saturated label-one
    # matching neighbor: m/d=5/2 forces d(2r-9)=6(r-3),
    # and the sole d>=12 case is r=5,d=12,t=6, r not dividing t.
    for r in range(5,48):
        d=Q(6*(r-3),2*r-9)
        if d>=12:assert (r,d)==(5,12)
    l1=list(candidates(6,1));assert l1==[(2,7,18,48,3)]
    # At that sole candidate all 6 A-U stubs touch a single degree-seven
    # vertex; the one remaining inner edge cannot supply degree three to
    # its other endpoint.
    l2=list(filter_label2(6))
    assert l2==[(4,6,12,64,k) for k in (1,2,3)]+[(7,3,18,87,3)]
    for d,r,m in [(12,6,64),(18,3,87)]:
        rz=contrast(6,d,r,m)
        assert rz>0
        assert all(rz!=(1-Q(2,r))*(Q(2,r)-Q(e,m)) for e in (1,2))
    rz=contrast(6,12,6,64);assert rz==Q(493,3528)<Q(1,6)
    R,c,T,h,p,x,gz,req=gdata(6,18,3,87)
    assert req>4
    rA=Q(2,9)-Q(2,3*87);a=rA/2;g1=x-a;g2=(R-x-g1)/4;b=x+g1-2*g2
    trK=c+3/a+2/b-6*c
    assert trK>18+4*Q(12,7)+2*Q(15,8)
    shapes=[((0,1),(1,2),(2,3)),((0,1),(1,2),(0,2)),((0,1),(0,1),(2,3))]
    for shape in shapes:shape_check(shape)
    print("All six-spoke cubic direct-edge cases excluded.")

if __name__=="__main__":main()

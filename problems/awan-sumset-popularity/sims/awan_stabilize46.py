#!/usr/bin/env python3
"""Exact residue-envelope stabilization threshold and genus from L-path."""
from math import gcd
from random import Random
from awan_apery46 import B,base_cardinality,initial_diagram,run2,advance2,flip,four_sumset_cardinality,direct

def moments(D):
    l,H,p,y=D;d,e=l-p,H-y;N=l*H-p*y
    X=(l-1)*N-p*y*d;Y=(H-1)*N-p*y*e
    assert X%2==Y%2==0
    return X//2,Y//2

def shape_degree(D):
    l,H,p,y=D
    return max(l+H-y-2,l-p+H-2)

def endpoints_and_joins(a,b,N):
    assert 0<a<b<N and gcd(gcd(a,b),N)==1
    l,H,p,y=initial_diagram(a,b,N)
    while p and H*b<=p*a:
        if l<=2*p:
            J=run2(l,H,p,y,a,b,True)
            l,H,p,y=advance2(l,H,p,y,J)
        else:
            l,H,p,y=flip(l,H,p,y)
    L=l,H,p,y
    T=0;flips=0
    while p and H*(N-b)<p*(N-a):
        d,e=l-p,H-y
        rn=p*(N-a)-H*(N-b);assert rn>0 and rn%N==0
        r=rn//N
        if l<=2*p:
            J=run2(l,H,p,y,N-a,N-b,False)
            sn=d*(N-a)+e*(N-b);assert sn%N==0
            s=sn//N
            T=max(T,d+e+H+r-3,d+e+H+r-3+(J-1)*(e-s))
            l,H,p,y=advance2(l,H,p,y,J);flips+=J
        else:
            k=(l+p-1)//p
            T=max(T,l+e+r-3+(H-p),l+e+r-3+(k-1)*(H-p))
            if y and k>=3:
                T=max(T,d+H+r-3+(H-p),d+H+r-3+(k-2)*(H-p))
            l,H,p,y=flip(l,H,p,y);flips+=1
    R=l,H,p,y
    return L,R,T,flips

def stabilization(a,b,N):
    g=gcd(gcd(a,b),N);a,b,N=a//g,b//g,N//g
    L,R,T,flips=endpoints_and_joins(a,b,N)
    i,j=moments(L);u,v=moments(R)
    left=a*i+b*j;right=(N-a)*u+(N-b)*v
    G_L=(2*left-N*(N-1))//(2*N)
    G_R=(2*right-N*(N-1))//(2*N)
    assert (2*left-N*(N-1))%(2*N)==0
    assert (2*right-N*(N-1))%(2*N)==0
    M=shape_degree(L)
    assert not T or T>=M
    return T,(T if T else max(0,M-1)),G_L,G_R,L,R,flips

def brute_costs(a,b,N):
    # Dijkstra-like finite box from positive axis periods.
    candidates=[[] for _ in range(N)]
    for i in range(N//gcd(a,N)):
        for j in range(N//gcd(b,N)):
            r=(a*i+b*j)%N
            l=(a*i+b*j-r)//N
            rr=((N-a)*i+(N-b)*j+r)//N
            candidates[r].append((l,rr))
    out=[]
    for c in candidates:
        v=[];u=float('inf')
        for l,r in sorted(c):
            if r<u:v.append((l,r));u=r
        out.append(v)
    return out

def envelope(h, costs,N):
    b=0
    for res,c in enumerate(costs):
        for t in range(c[0][0],h-c[-1][1]+1):
            b|=1<<(res+t*N)
    return b

def direct_bits(h,a,b,N):
    x=1
    for _ in range(h):x|=(x<<a)|(x<<b)|(x<<N)
    return x

def check():
    samples=0;oneflip=0;disjoint=0;rng=Random(461214)
    for N in range(3,39):
        for a in range(1,N-1):
            for b in range(a+1,N):
                if gcd(gcd(a,b),N)>1:continue
                costs=brute_costs(a,b,N)
                T,H,gl,gr,L,R,flips=stabilization(a,b,N)
                T2=max((c[j][0]+c[j-1][1]-1 for c in costs for j in range(1,len(c))),default=0)
                assert T==T2,(a,b,N,T,T2)
                assert gl==sum(c[0][0] for c in costs)
                assert gr==sum(c[-1][1] for c in costs)-(N-1)
                assert direct_bits(T,a,b,N)==envelope(T,costs,N)
                if T:assert direct_bits(T-1,a,b,N)!=envelope(T-1,costs,N)
                assert four_sumset_cardinality(H,a,b,N)==H*N+1-gl-gr
                if H:
                    assert four_sumset_cardinality(H-1,a,b,N)!=(H-1)*N+1-gl-gr,(a,b,N,T,H,L,R)
                assert H<=N-2
                if N>=4:assert (H==N-2)==(a==1 and b==N-1)
                if flips==1:
                    check_single_flip(a,b,N,H,L,R);oneflip+=1
                if flips and N<=23:
                    disjoint+=check_disjoint_run(a,b,N,L,R,flips)
                samples+=1
    for _ in range(1000):
        N=rng.randrange(3,5000);a,b=sorted(rng.sample(range(1,N),2));g=gcd(gcd(a,b),N);a,b,N=a//g,b//g,N//g
        T,H,gl,gr,L,R,flips=stabilization(a,b,N)
        for h in (H,H+1,H+15): assert four_sumset_cardinality(h,a,b,N)==h*N+1-gl-gr
    print('exhaustive patterns',samples,'random',1000,'single flip divisibility checks',oneflip,'disjoint-run rank/cardinality checks',disjoint)
    for N in (10**6+3,10**18+3,10**100+39):
        T,H,gl,gr,L,R,F=stabilization(1,N-1,N)
        assert T==N-2 and gl==gr==0
        print('digits',len(str(N)),'exact threshold',T,'flips',F)

def check_single_flip(a,b,N,h,L,R):
    l,H,p,y=L;d=l-p;e=H-y;k=(l+p-1)//p
    t=l-(k-1)*p
    F=(k-1)*((k-2)*p+2*t)//2
    S=H*F-d*y
    assert S==sum(i//p for i in range(l) for j in range(H) if i<d or j<e)
    rn=p*(N-a)-H*(N-b);assert rn>0 and rn%N==0;r=rn//N
    m=four_sumset_cardinality(h,a,b,N)
    m0=((2*h+4-l-H)*N+p*y*(d+e))//2
    assert m==m0+r*S
    C=2*m*d*d-l*H*(2*h+4-l-H)*d*d+p*H*F*((2*h+4-2*l-2*H+p)*d+H*F)
    assert S>0 and C%S==0
    # Leading coefficient of 2 d^2 m0(H F/d), as a polynomial in H.
    coef=-l*d*d+p*F*(2*d-F)
    assert coef<0

def rank2(a,b,N,h):
    first=None
    for i in range(-h,h+1):
        for j in range(-h,h+1):
            if i==j==0 or (a*i+b*j)%N:continue
            v=-(a*i+b*j)//N;u=-i-j-v
            if sum(max(0,x) for x in (i,j,u,v))>h:continue
            if first is None:first=i,j
            elif first[0]*j-first[1]*i:return True
    return False

def check_disjoint_run(a,b,N,L,R,J):
    l,H,p,y=L;d,e=l-p,H-y
    if J>p//d or advance2(l,H,p,y,J)!=R:return 0
    r=(p*(N-a)-H*(N-b))//N;s=(d*(N-a)+e*(N-b))//N
    T0=min(H+r,H+r+(J-1)*(e-s))
    HH=H+J*e;YY=y+J*e
    out=0
    for h in range(T0):
        m=four_sumset_cardinality(h,a,b,N)
        assert m==base_cardinality(h,l,HH,p,YY)
        active=sum(x<=h for x in (l,HH,d+e))>=2
        assert active==rank2(a,b,N,h),(a,b,N,h,L,R)
        if active:
            assert (l<=h)!=(HH<=h)
            if l<=h:
                D=B(h)-m;X=h-l;Y=h-d-e;C=h-d
                assert D==B(X)+B(Y)-B(X-e)
                if X>=e:
                    assert 2*(B(C)-D)==e*p*(C+X-e+4)>0
        out+=1
    return out

if __name__=='__main__':check()

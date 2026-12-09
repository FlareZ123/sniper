#!/usr/bin/env python3
"""Full third product-CRT refinement and combined fourth sieve, A17 #4107.
Exact arithmetic, periodic necessity test for unbounded d, not a mass census.
"""
from fractions import Fraction as F
from math import gcd,lcm
from collections import defaultdict,Counter
from check_third_residue17 import KV,constants,survivors
from check_fourth_residue17 import add,mul,scale,ev,divlinear,den,solve,crt

def params(opt):
    k,v,j,n=opt;x,A,B,T,J=constants(k,v)
    u=[F(k+19-2*v,12),F(k,12)]
    w=[F(T-2*j,1152),F(n,1152)]
    U=[F(2*A-B+2*j,48),F(A-B+3*j,48),F(j,48)]
    S=add([-12,v],scale(u,-6));A2=add(scale(u,3),[v-3]);R=[-4,1]
    P3=add(mul([0,-30,-30,-6],u),mul([24,44,24,4],w),[24,38,18-v,4])
    W=divlinear(scale(add(U,P3,mul(S,[-4,1])),-1),0)
    # Full third congruence modulo d+1, given 2r=d+2.
    P1=divlinear(add(mul(S,[1,F(1,2)]),scale(W,-1)),1)
    # Compatibility of 6r=A2 and Sr=W modulo d+2.
    P2=divlinear(add(scale(W,6),scale(mul(S,A2),-1)),2)
    g=43+4*v-2*k
    K=den(u,w,U,S,A2,W,P1,P2)
    period=lcm(1152,K*12*g)
    return u,w,U,S,A2,W,P1,P2,g,K,period

def parity_classes(d,p):
    u,w,U,S,A2,W,P1,P2,g,K,period=p
    Ss,As,Ws=map(lambda z:ev(z,d),(S,A2,W))
    assert all(F(z).denominator==1 for z in (Ss,As,Ws))
    Ss,As,Ws=map(int,(Ss,As,Ws))
    if F(ev(P1,d)).denominator!=1:return []
    h=gcd(6,Ss)
    if F(ev(P2,d),h).denominator!=1:return []
    if Ws%gcd(g,d+3):return []
    h0=gcd(2*h,d+2)
    return [e for e in (0,1) if (As-6*e)%h0==0 and (Ws-Ss*e)%h0==0]

def direct(d,p,opt):
    # Independently solve the original three congruences in M=rd+d-4.
    from check_third_residue17 import p3
    k,v,j,n=opt;u,w,U,S,A2,W,P1,P2,g,K,period=p
    u,w,U,S=map(lambda z:int(ev(z,d)),(u,w,U,S))
    R=d-4; q=d*(d+1);Q=q*(d+2);D=Q*(d+3)
    P2=(d+2)*(4*d-3*u*(d+1))+(d-1)*R
    A1=d-1;B1=-d*d+6*d-4
    pairs=[(A1,B1,q),(R,S-P2,Q),(S,U+p3(d,u,w,v),D)]
    es=[]
    for e in (0,1):
        c=(e,2)
        for A,B,mod in pairs:
            y=solve(A*d,-A*(d-4)-B,mod)
            if y is None:break
            c=crt(*c,*y)
            if c is None:break
        else:es.append(e)
    return es

if __name__=='__main__':
    opts=defaultdict(list)
    for d in range(0,1152,2):
        for k,v in KV:
            for j,n in survivors(d,k,v):opts[k,v,j,n].append(d)
    print('options',len(opts),'periods',Counter(params(o)[-1] for o in opts))
    nchecked=0;good=0;direct_count=0;minn=10**9;allowedopts=set();classes=set();eclasses=Counter();bad=Counter()
    for opt,rs in opts.items():
        p=params(opt);period=p[-1];k,v,j,n=opt
        for r in rs:
            for d in range(r,period,1152):
                nchecked+=1;es=parity_classes(d,p)
                if nchecked%73==0 or d==r:
                    lifted=d+period*(10000//period+1)
                    assert es==direct(lifted,p,opt)==parity_classes(lifted,p)
                    direct_count+=1
                if es:
                    good+=1;allowedopts.add(opt);classes.add(d%1152);minn=min(minn,n);eclasses[tuple(es)]+=1
                else:bad[opt]+=1
    print('tested',nchecked,'good',good,'allowed options',len(allowedopts),'base classes',len(classes),'min n',minn,'parity patterns',eclasses)
    assert (nchecked,good,len(allowedopts),len(classes),minn)==(58092,10128,26,112,4)
    assert eclasses==Counter({(0,1):6120,(1,):2280,(0,):1728})
    print('direct full-CRT lift checks',direct_count)
    print('allowed low n',sorted(o for o in allowedopts if o[-1]==minn))

    from check_fourth_residue17 import fourth_params,fourth_options
    nt=ng=0;minrho=F(1);minopts=[];allowed=set();base=set()
    for opt,rs in opts.items():
        p=params(opt);p4=fourth_params(opt);K,*_=p4;period=lcm(1152,120*K)
        assert period%p[-1]==0
        for r in rs:
            for d in range(r,period,1152):
                if not parity_classes(d,p):continue
                nt+=1
                for J4,n4 in fourth_options(d,p4):
                    ng+=1;allowed.add(opt);base.add(d%1152)
                    rho=F(n4,120*K)
                    if rho<minrho:minrho=rho;minopts=[(opt,d,J4,n4)]
                    elif rho==minrho:minopts.append((opt,d,J4,n4))
    print('combined fourth tested',nt,'branches',ng,'options',len(allowed),'base classes',len(base),'min c5/d slope',minrho,'attainers',len(minopts),minopts[:4])

    assert (nt,ng,len(allowed),len(base),minrho)==(50640,25056,26,112,F(7,131760))

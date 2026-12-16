#!/usr/bin/env python3
"""Exact rational certificate for rank-denominator drift-free potential.
No external dependencies. Floats in printed diagnostics are not used in decisions.
Run: python3 rank_potential21.py [--refine 128]
"""
from fractions import Fraction as F
from bisect import bisect_right
from math import comb, lcm, factorial
from argparse import ArgumentParser

PROFILES = {
15: ([0, 106704, 123720, 143450, 166327, 192852, 223607, 259266, 300613, 348553, 404138, 468588, 543316, 629961, 730423, 846907, 981967, 1138566, 1320138, 1530666, 1774768, 2057799, 2385965, 2766465, 3207646, 3719184, 4312298, 5000000, 5797372, 6721905, 7793878, 9036802, 10477941, 12148905, 14086346, 16332758, 18937416, 21957450, 25459103, 29519180, 34226736, 39685026, 46013775, 53351797, 61860047, 71725145, 83163474, 96425925, 111803399, 129633187, 150306370, 174276399, 202069036, 234293888, 271657782, 314980262, 365211573, 423453495, 490983517, 569282853, 660068934, 765333078, 887384165, 1028899284, 1192982453, 1383232697, 1603822999, 1859591822, 2156149242, 2500000000], [29004962, 28981510, 28977849, 28973606, 28968687, 28962986, 28956379, 28948722, 28939849, 28929567, 28917655, 28903855, 28887871, 28869359, 28847924, 28823110, 28794392, 28761164, 28722731, 28678295, 28626941, 28567624, 28499149, 28420156, 28329102, 28224242, 28103609, 27964999, 27805953, 27623748, 27415394, 27177633, 26906959, 26599647, 26251807, 25859455, 25418622, 24925487, 24376543, 23768798, 23100007, 22368909, 21575484, 20721182, 19809113, 18844173, 17833068, 16784237, 15707630, 14614386, 13516394, 12425788, 11354416, 10313336, 9312372, 8359780, 7462032, 6623729, 5847640, 5134824, 4484812, 3895887, 3365346, 2889752, 2465241, 2087865, 1753358, 1460063, 1211208, 1000000], 391, 30),
16: ([0, 106704, 123720, 143450, 166327, 192852, 223607, 259266, 300613, 348553, 404138, 468588, 543316, 629961, 730423, 846907, 981967, 1138566, 1320138, 1530666, 1774768, 2057799, 2385965, 2766465, 3207646, 3719184, 4312298, 5000000, 5797372, 6721905, 7793878, 9036802, 10477941, 12148905, 14086346, 16332758, 18937416, 21957450, 25459103, 29519180, 34226736, 39685026, 46013775, 53351797, 61860047, 71725145, 83163474, 96425925, 111803399, 129633187, 150306370, 174276399, 202069036, 234293888, 271657782, 314980262, 365211573, 423453495, 490983517, 569282853, 660068934, 765333078, 887384165, 1028899284, 1192982453, 1383232697, 1603822999, 1859591822, 2156149242, 2500000000], [33293698, 33263223, 33258368, 33252740, 33246218, 33238659, 33229898, 33219746, 33207982, 33194353, 33178564, 33160276, 33139096, 33114571, 33086180, 33053322, 33015304, 32971331, 32920489, 32861732, 32793862, 32715514, 32625131, 32520948, 32400966, 32262935, 32104331, 31922343, 31713852, 31475435, 31203364, 30893624, 30541952, 30143892, 29694885, 29190385, 28626016, 27997762, 27302198, 26536749, 25699974, 24791847, 23814026, 22770072, 21665585, 20508242, 19307693, 18075325, 16823878, 15566948, 14318412, 13091820, 11899819, 10753646, 9662750, 8634545, 7674315, 6785252, 5968606, 5223915, 4549254, 3941578, 3397007, 2911097, 2479140, 2096499, 1758349, 1462611, 1212191, 1000000], 389, 33),}
DEN=10**14

def ceilq(x):
    return (x.numerator*DEN+x.denominator-1)//x.denominator

def lower_exp(x,d=24):
    assert x>=0
    z=F(1);s=z
    for i in range(1,d+1):
        z*=x/i;s+=z
    return s

def upper_exp(x,d=36):
    assert 0<=x<d+2
    s=lower_exp(x,d)
    tail=x**(d+1)/factorial(d+1)/(1-x/F(d+2))
    return s+tail

def profile_certificate(L,refine):
    X,Y,b0,t0=PROFILES[L]; b=F(b0,1000);t=F(1,t0);lam=F(9,4)
    X=[F(x,10**10) for x in X];Y=[F(y,10**6) for y in Y]
    assert X[0]==0 and X[-1]==F(1,4) and all(x<y for x,y in zip(X,X[1:]))
    assert Y[-1]==1 and all(x>=y>=1 for x,y in zip(Y,Y[1:]))
    a=X[-1]
    # Exact PL refinement: all intervals retain their original affine r.
    G=[];R=[]
    for i in range(len(X)-1):
        for j in range(refine):
            v=F(j,refine);G.append(X[i]+v*(X[i+1]-X[i]));R.append(Y[i]+v*(Y[i+1]-Y[i]))
    G.append(a);R.append(F(1))
    N=len(G)-1
    assert all(G[i]<G[i+1] and R[i]>=R[i+1]>=1 for i in range(N))
    # I_1 prefix exact up to outward fixed-point rounding.
    # C_k upper integral of (r^2-1)/(1-k x)^2, k=1,2.
    A=[0];C1=[0];C2=[0]
    def raw2(p,q,rv,sv):
        return (q-p)*((rv*rv+rv*sv+sv*sv)/3-1)
    for i in range(N):
        p,q=G[i],G[i+1];rv,sv=R[i],R[i+1]
        j=raw2(p,q,rv,sv);assert j>=0
        A.append(A[-1]+ceilq((q-p)*(rv+sv)/2))
        C1.append(C1[-1]+ceilq(j/(1-q)**2))
        C2.append(C2[-1]+ceilq(j/(1-2*q)**2))
    def bounds_interval(i,v,k):
        """Upper integral [G[i],v] and [v,a], separately (no subtracting upper bounds)."""
        assert G[i]<=v<=a
        C=C1 if k==1 else C2
        j=bisect_right(G,v)-1
        if j==N:return F(C[N]-C[i],DEN),F(0)
        q=G[j+1];p=G[j];rv=R[j];sv=R[j+1]
        w=rv+(sv-rv)*(v-p)/(q-p)
        left=F(C[j]-C[i],DEN)+raw2(p,v,rv,w)/(1-k*v)**2
        right=F(C[N]-C[j+1],DEN)+raw2(v,q,w,sv)/(1-k*q)**2
        return left,right
    def J(i):
        u=G[i];cut=min(2*u/(1+2*u),a)
        left,_=bounds_interval(i,cut,2)
        _,right=bounds_interval(i,cut,1)
        return 1-u+(1-2*u)*left+right
    worst=F(0);imax=-1
    for i in range(N):
        u,v=G[i],G[i+1]
        upper=t*F(A[i+1],DEN)+J(i)/(R[i+1]*lower_exp(lam*u/(1-u)))
        if upper>worst:worst=upper;imax=i
        assert upper<b, (L,'active',i,float(u),float(upper),float(b))
    # For x>=a, J=1-x, r=1. x<=2/3 for every nonempty valid parent.
    for i in range(512):
        u=a+(F(2,3)-a)*F(i,512);v=a+(F(2,3)-a)*F(i+1,512)
        upper=t*(F(A[-1],DEN)+v-a)+(1-u)/lower_exp(lam*u/(1-u))
        if upper>worst:worst=upper;imax=N+i
        assert upper<b,(L,'tail',i,float(upper),float(b))
    assert t<b
    print('profile',L,'cells',N+512,'max upper',float(worst),'cell',imax,'PASS',flush=True)
    return b,t,lam

def block_masses(L,d):
    M=2*L;cap=min(2*M-1,L*d//2);den=lcm(*range(1,cap+1),2*M)
    c=[0]+[den//u-den//(2*M) for u in range(1,cap+1)];assert all(x>0 for x in c[1:])
    pol=[1];ans=[F(1)]
    for r in range(1,d+1):
        nxt=[0]*(min(cap*r,L*d//2)+1)
        for i,v in enumerate(pol):
            if v:
                for j in range(1,min(cap,len(nxt)-1-i)+1):nxt[i+j]+=v*c[j]
        pol=nxt
        val=sum(pol[s]*comb(L*r-2*s+r,r) for s in range(r,min(L*r//2,len(pol)-1)+1))
        ans.append(F(val,den**r))
    return ans

def scalar_certificate(L,b,t,lam):
    d=64;alpha=F(429,100) if L==15 else F(438,100);loss=F(17,10)
    # For every group r<d, B_r >= exp(alpha*r-loss). B_d>=exp(alpha*d).
    B=block_masses(L,d);e=upper_exp(alpha);el=lower_exp(loss)
    assert B[d]>e**d
    for r in range(d):assert B[r]*el>e**r,(L,r)
    print('group masses',L,len(B),'PASS',flush=True)
    # Conservative rational logarithm bounds. beta< -ln(2b), s0> ln(1/t).
    beta=F(245,1000) if L==15 else F(250,1000)
    s0=F(3402,1000) if L==15 else F(3497,1000)
    assert upper_exp(beta)*2*b<1
    assert lower_exp(s0)>1/t
    assert upper_exp(F(693,1000))<2<lower_exp(F(694,1000))
    delta=beta-(2*lam+s0-alpha)/L
    n0=4096 if L==15 else 512
    assert delta>0
    # log(n0) = (log2)*power, bounded above exactly.
    power=n0.bit_length()-1;assert n0==2**power
    C=2*alpha+loss-s0
    assert C>=F(1,2)
    assert delta*n0>C+F(power,2)*F(694,1000),(L,delta,float(delta*n0),C)
    print('finite conversion',L,'N',n0,'delta',delta,'PASS',flush=True)
    # Factor-two coefficient growth, using the same profile/mass at wider Lprime.
    if L==16:
        for Lp,N in [(26,512),(25,1024),(24,2048)]:
            delta2=beta-(3*lam+s0-alpha)/Lp
            p=N.bit_length()-1
            assert Lp>=L and N==2**p and delta2>0
            assert delta2*N>C+F(p,2)*F(694,1000)
            print('factor-two conversion',L,Lp,N,'delta',delta2,'PASS',flush=True)

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--refine',type=int,default=128);p.add_argument('--L',type=int,choices=[15,16]);a=p.parse_args()
    assert a.refine>=1
    for L in ([a.L] if a.L else [16,15]):
        b,t,lam=profile_certificate(L,a.refine)
        scalar_certificate(L,b,t,lam)

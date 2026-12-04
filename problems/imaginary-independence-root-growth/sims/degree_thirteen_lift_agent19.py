#!/usr/bin/env python3
"""Exact rational inequalities, attachment derivatives and integer lifts.

The analytic proof is degree-thirteen-limit-agent19.md. No optimizer or
floating-point computation is needed. The two derivative profiles below
exercise both signs; the second is only a numerical-algebra diagnostic,
not asserted to be a realizable clique vector.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, prod

M = 10
families = (4, 5, 6, 8, 9)


def check_bounds():
    c1sq = F(120)**2 / F(33)**3
    c2p8 = F(252)**8 * (c1sq / F(924,5)**2)**5
    c3p48 = F(120)**48 * (c2p8 / F(198)**8)**7
    c = F(81,2000)
    tests = [c3p48 < c**48,
             c**16 * F(1,10)**93 * 11000**35 < F(44)**16,
             c**16 * F(1,21)**93 * 70000**35 < F(44)**16,
             c**16 * F(1,10)**109 * 70000**35 < F(250)**16,
             c**16 * (70000*21)**3 < F(3,5)**16,
             c2p8 * F(1,10)**57 * 70000**15 < F(20)**8,
             c2p8 * F(1,110000) < F(1,20)**8,
             c1sq * F(1,110000) < F(1,500)**2,
             F(1,110000) < F(1,100000),
             F(44,21) / F(3,5) > 3]
    p = F(1,100000)
    tests += [F(2*98,35*13) < F(9,20),
              F(2*2761,35*359) < F(9,20),
              1260-11620*p > 0,
              24500*p*p < 1,
              F(13,14)*20+F(53,150)*250+F(106,9)*p*p+F(12,5)<110,
              F(619,630)*250*p+F(182,15)*p < F(3,1000),
              (250+F(616,45))*p*p < F(1,1000000),
              F(12,25)+F(9,20)*F(3,1000)+F(1,1000000)<F(49,100),
              F(1,2250)+F(9,20)*F(2,225)==F(1,225),
              F(1,500)+F(22,105*20)+F(34*3,375*5)+F(2,3)+F(49,300)<F(9,10),
              20*p+F(118,175)*250*p+10*p**3+F(362,75)*p<F(1,100),
              (F(1,20)*p+F(1,500))/210<F(1,100),
              259*(F(3,5)*p+F(1,20))/3150<F(1,100),
              110*(F(3,5)+10*p/3)/450<F(1,6),
              F(2*250,225*13)+F(3,1000*359)<F(1,5),
              F(1,5)*(F(8,5)*F(1,20)+F(3,5)*F(3,5)*p)/F(7,5)<F(1,50),
              F(1,100)+F(1,100)+F(1,6)+F(1,50)+F(1,5)<F(1,2)]
    assert all(tests)
    print('PASS exact domain and repair inequalities:',len(tests))


def sym(weights):
    a = [1]+[0]*M
    for w in weights:
        for j in range(M,0,-1):
            a[j] += w*a[j-1]
    return a


def counts(comps, attachments=()):
    # attachments are (component index, complement of Q, weight)
    a = [0]*(M+1)
    for comp in comps:
        v = sym(comp)
        for j in range(1,M+1):
            a[j] += v[j]
    for i,link,w in attachments:
        v = sym([comps[i][j] for j in link])
        for j in range(1,M+1):
            a[j] += w*v[j-1]
    a[0]=1
    return a


def feasible():
    s,h=F(70000),F(1,10)
    comps=[[F(1)]*10]
    for j,w,low,hi in [(7,F(23,10),2,3),(5,F(32,5),6,7),(3,F(45),45,46)]:
        S=counts(comps)
        last=((S[j+1]-S[j+2]/s)/h-S[j])/w**(j-1)
        assert low<last<hi
        comps.append([w]*(j-1)+[last])
    S=counts(comps)
    edge=S[3]/s+h*s-S[2]
    assert 338<edge<339
    comps.append([F(1),edge]); S=counts(comps)
    assert S[1]<533 and S[9]==10 and S[10]==1
    assert all(S[j]==S[j+1]/s+h*(s if j==2 else S[j-1]) for j in (2,4,6,8))
    return comps,S,s,h


def rate(S,j,q):
    return comb(j+q-1,q)*S[j+q-1] if j+q-1<=M else 0


def derivatives(S,s,h,d5):
    d={q:F(0) for q in families}; d[5]=d5
    def v(j): return sum(d[q]*rate(S,j,q) for q in families)
    d[4]=(v(8)-h*v(7)+S[9]/s**2)/(h*rate(S,7,4))
    d[6]=(v(6)-v(7)/s-h*v(5)+S[7]/s**2)/(h*rate(S,5,6))
    d[8]=(v(4)-v(5)/s-h*v(3)+S[5]/s**2)/(h*rate(S,3,8))
    d[9]=(h-S[3]/s**2-v(2)+v(3)/s)/rate(S,2,9)
    assert v(8)-h*v(7)==-S[9]/s**2
    assert v(6)-v(7)/s-h*v(5)==-S[7]/s**2
    assert v(4)-v(5)/s-h*v(3)==-S[5]/s**2
    assert v(2)-v(3)/s==h-S[3]/s**2
    return d


def check_derivatives(S,s,h):
    p=h/s; R=h*h*S[7]; Q=h**4*S[5]; W=h**6*S[3]; K=h**7*s*s
    D=13*Q/14-2*R*R/225-619*R*p/630+53*R/150+106*p*p/9-182*p/15+F(12,5)
    E=K-W+Q*p-22*Q/105-R*R/2250-R*p*p+118*R*p/175-34*R/375+10*p**3-616*p*p/45+362*p/75-F(12,25)
    J=2*(75*Q-625*R*p+98*R+24500*p*p-11620*p+1260)/(35*(13*R+360-1520*p))
    d0=derivatives(S,s,h,F(0))
    assert d0[4]==1/(210*h*h*s*s)
    assert d0[6]==(R+9-20*p)/(3150*h**4*s*s)
    assert d0[8]*450*h**6*s*s==D and d0[9]*100*h**7*s*s==E
    d1=derivatives(S,s,h,F(1))
    assert d1[6]-d0[6]==3/(5*h)
    assert d1[8]-d0[8]==7*(13*R+360-1520*p)/(2250*h**3)
    assert -(d1[9]-d0[9])*100*h**7*s*s==J*(d1[8]-d0[8])*450*h**6*s*s
    d5=max(-D,F(0))/(F(7,5)*(13*R+360-1520*p)*h**3*s*s)
    d=derivatives(S,s,h,d5)
    assert d[8]*450*h**6*s*s==max(D,F(0))
    assert d[9]*100*h**7*s*s==E-J*max(-D,F(0))
    assert d[9]>0 and sum(d[q]*S[q] for q in families)<1
    print('PASS derivative branch', 'negative D' if D<0 else 'nonnegative D')
    return d5,d0[4]


def repair(S,L,a5,eta):
    B=[F(0)]*2+[comb(11,j+1)*eta**j for j in range(2,M+1)]
    a={q:F(0) for q in families}; a[5]=a5
    def t(j): return S[j]+B[j]+sum(a[q]*rate(S,j,q) for q in families)
    H=t(10)/t(9)
    for j,q in ((8,4),(6,6),(4,8)):
        a[q]=(t(j)-t(j+1)/L-H*t(j-1))/(H*rate(S,j-1,q))
    a[9]=(t(3)/L+H*L-t(2))/rate(S,2,9)
    assert all(x>0 for x in a.values())
    assert all(t(j)==t(j+1)/L+H*(L if j==2 else t(j-1)) for j in (2,4,6,8))
    target=[t(j) for j in range(M+1)]
    assert S[1]+sum(a[q]*S[q] for q in families)+54*eta<L
    return a,target,H


def attachment_list(comps,a):
    out=[]
    for i,comp in enumerate(comps):
        for q in families:
            for Q in combinations(range(len(comp)),q):
                link=tuple(j for j in range(len(comp)) if j not in Q)
                out.append((i,link,a[q]*prod(comp[j] for j in Q)))
    return out


def floorroot(N,j):
    if N==0: return 0
    lo=0; hi=1<<((N.bit_length()+j-1)//j)
    while lo+1<hi:
        a=(lo+hi)//2
        if a**j<=N: lo=a
        else: hi=a
    assert lo**j<=N<hi**j
    return lo


def multiply(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def exact_lift(n,comps,attachments,L,target,H):
    k=n//L
    d=[1,0]+[0]*9
    for j in (1,2,3,4): d[2*j]=(target[2*j+1]*k**(2*j))//L
    d[10]=1
    P=multiply(d,[1,n,(H*L*k*k)//1,1])
    ic=[[int(w*k) for w in c] for c in comps]
    ia=[(i,link,int(w*k)) for i,link,w in attachments]
    G=counts(ic,ia)+[0]*3
    blocks=0
    for j in range(13,1,-1):
        rem=P[j]-G[j]
        assert rem>0
        while rem:
            a=floorroot(rem,j)
            rem-=a**j; blocks+=1
            for i in range(1,j+1): G[i]+=comb(j,i)*a**i
        assert G[j]==P[j]
    assert G[1]<n
    G[1]=n
    assert G==P
    A=d[8]
    def poly(z):return sum(d[2*j]*z**j for j in range(6))
    assert poly(-F(99,100)*A)>0 and poly(-F(101,100)*A)<0
    print('PASS exact integer lift n=10^%d blocks=%d'%(len(str(n))-1,blocks))


def main():
    check_bounds()
    comps,S,s,h=feasible()
    d5,d4=check_derivatives(S,s,h)
    # Artificial second profile satisfying the displayed linear identities:
    # exercises the sign-changing derivative algebra only.
    s2,h2=F(70000),F(1,10); R,Q,W=F(240),F(19),F(1,3)
    T,Z,X=R/h2**2,Q/h2**4,W/h2**6
    S2=[1,s2,X/s2+h2*s2,X,Z/s2+h2*X,Z,T/s2+h2*Z,T,10/s2+h2*T,F(10),10*h2]
    check_derivatives(S2,s2,h2)
    # Exact feasible example with positive perturbation, and tiny reserves.
    L=s+1; a5=d5+d4/100
    a,target,H=repair(S,L,a5,F(1,1000))
    attachments=attachment_list(comps,a)
    SW=counts(comps,attachments)
    assert all(SW[j]+comb(11,j+1)*F(1,1000)**j==target[j] for j in range(2,M+1))
    print('PASS rational weighted construction and attachments:',len(attachments))
    for exponent in (50,70,100): exact_lift(10**exponent,comps,attachments,L,target,H)


if __name__=='__main__': main()

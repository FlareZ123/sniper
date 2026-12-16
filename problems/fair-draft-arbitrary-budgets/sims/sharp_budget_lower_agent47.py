#!/usr/bin/env python3
"""Exact diagnostics for sharp-budget-lower-agent47.md.

New retained-area score identities and the scalar certificate only. Previous
prefix and tail diagnostics are not rerun. Python standard library only.
"""

from fractions import Fraction as F

from half_lower_bound_agent47 import A, B, C, multiset_words, tail_defects


def trace(word, observer, target, retained):
    seen = value = 0
    walk = []
    for owner in word:
        if owner == observer:
            value -= 1
        elif owner == target:
            seen += 1
            value += seen <= retained
        walk.append(value)
    suffix = [0]*len(word)
    value = walk[-1]
    for t in range(len(word)-1,-1,-1):
        value = max(value,walk[t])
        suffix[t] = value
    return walk,suffix


def add(a,b):
    out=[F(0)]*max(len(a),len(b))
    for i,c in enumerate(a): out[i]+=c
    for i,c in enumerate(b): out[i]+=c
    while len(out)>1 and not out[-1]: out.pop()
    return out


def scale(a,c):
    return [v*c for v in a]


def mul(a,b):
    out=[F(0)]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): out[i+j]+=u*v
    while len(out)>1 and not out[-1]: out.pop()
    return out


def derivative(a):
    return [i*a[i] for i in range(1,len(a))]


def evaluate(a,x):
    value=F(0)
    for c in reversed(a): value=value*x+c
    return value


def main():
    joint_cases = cross_cases = 0
    for h in range(1,4):
        for d in range(h+1):
            nc=h+d
            length=h+nc
            mixed_bound=F(21,2)*h*(h+1)+nc*(nc+1)+17*h*nc
            weighted_bound=175*h*(h+1)+F(59,2)*nc*(nc+1)+224*h*nc
            attained_m=attained_f=False
            for word in multiset_words((0,h,nc)):
                seen=mixed=weighted=0
                for t,owner in enumerate(word):
                    score=length-t
                    if owner==B:
                        mixed+=17*score
                        weighted+=224*score
                    else:
                        seen+=1
                        mixed+=(2+4*(seen>d))*score
                        weighted+=(59+126*(seen>d))*score
                assert mixed<=mixed_bound and weighted<=weighted_bound
                attained_m |= mixed==mixed_bound
                attained_f |= weighted==weighted_bound
                joint_cases+=1
            assert attained_m and attained_f

    # Exact pointwise A scores with the negative C_post term retained.
    for h in (1,2):
        for u in range(h+1):
            for d in range(1,h+1):
                v=u+d
                if 3*h+u+v>10: continue
                for word in multiset_words((h,h+u,h+v)):
                    _,k=tail_defects(word,h)
                    hb,ub=trace(word,B,C,v)
                    hc,vc=trace(word,C,B,u)
                    b=c=0
                    for t,owner in enumerate(word):
                        b+=owner==B
                        c+=owner==C
                        if owner!=A: continue
                        bp,cp=min(b,u),min(c,v)
                        bd,cd=b-bp,c-cp
                        future=2*h+u+v-b-c
                        charge=ub[t]+vc[t]-hb[t]-hc[t]
                        # Twice the mixed functional and 59 times the far one.
                        mixed=10*future+17*bd+3*bp+4*cd-2*vc[t]-4*charge
                        weighted=98*future+224*bd+126*cd-59*vc[t]-126*charge
                        if b<u:
                            if d>k:
                                assert mixed<=24*h+20*u+6*d-17*b+4*k
                                assert weighted<=322*h+196*u-28*d-196*b+87*k
                        else:
                            cpost=c-u
                            assert mixed<=27*h+3*u+6*d-4*cpost
                            assert weighted<=322*h-28*d+87*cpost
                        cross_cases+=1

    # Polynomial identities establish the exact scalar elimination.
    j0=[23201,6614,-740]; jz=[522,-4526]
    f0=[1084,196,-49]; fz=[174,-196]
    hn=[19949,8088,-2945,-441]; hd=[5886,1110]
    jn=[23723,1566,3786]
    gn=[1258,-174,147]
    p=[-1115,3330,534]
    elim_n=add(mul(j0,fz),scale(mul(f0,jz),-1))
    elim_d=add(scale(fz,6912),scale(jz,-342))
    assert mul(elim_n,hd)==mul(hn,elim_d)
    assert add(scale(hn,6912),scale(mul(jn,hd),-1)) == scale(mul([-261,2263],p),-6)
    crossing=add(scale(jn,342),scale(gn,-6912))
    assert crossing==scale(p,F(crossing[2],534))
    dp=add(mul(derivative(hn),hd),scale(mul(hn,derivative(hd)),-1))
    assert dp==scale([-4243763,5778090,1842688,163170],-6)
    assert evaluate(dp,F(1,3))==F(37925038,3)>0
    assert evaluate(p,F(3,10))<0<evaluate(p,F(1,3))
    assert F(261,2263)<F(1,8)
    assert evaluate(jn,F(1,8))/6912==F(767293,221184)<F(7,2)
    g=lambda x:evaluate(gn,x)/342
    assert g(F(3,4))==F(19363,5472)<g(F(1,3))==F(3649,1026)
    assert F(4753,1350)<F(3649,1026)
    # This proves the convenient decimal lower bound 0.53 exactly.
    xl=F(15928,50000)
    assert evaluate(p,xl)<0
    assert g(xl)<F(10000,2809)

    # Center square completion and the two retained-w algebraic sums.
    for ia in range(17):
        a=F(ia,16)
        for ib in range(17):
            b=F(ib,16)
            q=197+38*a+61*b-F(9,2)*a*a-30*a*b+F(5,2)*b*b
            gap=F(9,2)*(a-F(8,9))**2+(1-b)*(61-30*a+F(5,2)*(1+b))
            assert F(4753,18)-q==gap>=0
    for ix in range(25):
        x=F(ix,32)
        for iz in range(9):
            z=(1-x)*F(iz,8)
            for iw in (0,1,2):
                w=iw*z
                m=F(167,4)+F(29,2)*x-x*x+(F(3,2)-F(17,2)*x)*z-2*w
                f=1084+196*x-49*x*x-196*x*z+87*w
                j=23201+6614*x-740*x*x+(522-4526*x)*z
                assert 4*(87*m+2*f)==j
                assert f<=1084+196*x-49*x*x+(174-196*x)*z
    print({"status":"PASS", "new_joint_BC_scores":joint_cases,
           "retained_area_A_cross_scores":cross_cases,
           "scalar_certificate":"exact polynomial identities and rational signs",
           "convenient_lower_constant":"53/100 certified"})


if __name__=="__main__":
    main()

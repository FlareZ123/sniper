#!/usr/bin/env python3
"""Exact scalar screens for the colour-order sampler and bipartite core theorem."""
import math
from fractions import Fraction as F
from collections import defaultdict
from weighted_core_agent9 import *
P337=[337**i for i in range(1180)]
P1250=[1250**i for i in range(1180)]
P3247=[3247**i for i in range(1180)]
P10000=[10000**i for i in range(1180)]
P10=[10**i for i in range(4700)]
P11=[11**i for i in range(4700)]
P20=[20**i for i in range(4700)]
P23=[23**i for i in range(4700)]

def row_colour(m,bip=False,M=None):
    M=mm(m) if M is None else M
    B=[1];I=1
    for l in range(1,m+1):
        I=I*(m-l+1)//l;b=min(I,M)
        if l<=4 or m<=4*l:b=min(b,prod_bound(m,l))
        if b>1:
            d=max(0,4*l-m)
            if bip:C=ceildiv(P10000[l]*P20[d],P3247[l]*P23[d])
            else:C=ceildiv(P1250[l]*P10[d],P337[l]*P11[d])
            C=min(C,reciprocal(m,l))
            if C<b:b=min(b,alter(I,C))
        B.append(b)
    return B,M

def colour_constants():
    constants() # earlier exact weighted and triangle-free constants
    q=F(337,1250); a=F(11,10)
    assert q**6<=F(1,10)**2*F(3,4)**6*F(3,5)**3
    assert a**3<=F(4,3)
    C=1/(3*q);B=C/a**4
    assert C>1 and B<1 and 1/(1-1/C)+1/(1-B)<12
    assert (18*482)**4*625**481<674**481
    assert 483**4*625<482**4*674
    q=F(3247,10000);a=F(23,20)
    assert q*q<=F(1,4)*F(3,4)**3 and a*a<=F(4,3)
    C=1/(3*q);B=C/a**4
    assert C>1 and B<1 and 1/(1-1/C)+1/(1-B)<42
    assert (63*140)**4*2500**139<3247**139
    assert 141**4*2500<140**4*3247

def screen(hi,bip=False):
    res=[];cnt=0
    for m in range(1,hi+1):
        B,M=row_colour(m,bip)
        for k in range((-m)//4,(m-1)//4+1):
            cnt+=1
            if not pass_row(m,k,B,M):res.append((m,k))
        if m%100==0:print(m,cnt,len(res),flush=True)
    return cnt,res

def bipartite_component_screen(res):
    groups=defaultdict(list)
    for m,k in res:groups[m].append(k)
    rr=[];n=0
    for m,ks in groups.items():
        B,_=row_colour(m,True)
        for z in range(m//2+1):
            e=m-2*z
            M=min(math.isqrt((1<<m)*99**(2*e)//100**(2*e)),1<<(m//2))
            # This screen handles F having a degree >=2 vertex.
            # The maximum-degree-one subclass is proved separately.
            if m%2==0 and m>=4:M=min(M,3*(1<<(m//2-2)))
            Br=[min(b,M) for b in B]
            for k in ks:
                n+=1;s=m-4*k
                Qn=5**s*4**max(0,k-s);Qd=4**max(0,s-k)
                if M*Qd<Qn*max(1,z-k+1):continue
                if pass_row(m,k,Br,M):continue
                rr.append((m,k,z))
    return n,rr

def main():
    colour_constants()
    n,r=screen(480)
    print("general pairs",n,"residual",len(r),"max m",max(m for m,k in r))
    assert n==58080 and len(r)==797 and max(m for m,k in r)==265
    if len(sys.argv)>1:
        with open(sys.argv[1],"w") as f:f.writelines(f"{m} {k}\n" for m,k in r)
    n,r=screen(200,True)
    print("bipartite pairs",n,"residual",len(r),"max m",max(m for m,k in r))
    assert n==10200 and len(r)==89 and max(m for m,k in r)==49
    n,r=bipartite_component_screen(r)
    print("bipartite component counts",n,"residual",len(r))
    assert n==1205 and not r
    print("PASS: complete bipartite-core subclass and general finite reduction")

if __name__=="__main__":main()

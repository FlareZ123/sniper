#!/usr/bin/env python3
"""Exact parametric certificate for arbitrary complete retained prefixes."""
from fractions import Fraction as F
from itertools import product
from parametric_head_cone_agent47 import params,cone


def coefficients(a,k):
    p,q,r,s,f,d,E,g=params(a,k)
    delta=a*(1-a);u=p-2*k;A0=3-2*k-2*a-a*a
    KA=1-a+k/2+2*a*a
    KB=F(5,2)-a-3*k-F(3,2)*a*a
    KC=-F(1,2)+F(7,2)*k+a*a/2
    assert 0<=KA<=F(5,4) and 0<=KB<=F(5,2)
    assert KA+KB+KC==3-2*a+k+a*a
    assert min(u,E,delta,s-2,s-p,2*E-delta)>=0
    return p,q,r,s,E,delta,u,A0,KA,KB,KC


def potential(z,a,k):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,E,de,u,A0,*_=coefficients(a,k)
    return (A0*x*x/2-E*x*y+E*y*y/2-u*x*U-2*E*x*Q+u*y*U+p*y*V
            +(V-a*S)**2+de*(S-Q)**2)


def step(z,a,k,owner):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,E,de,u,A0,*_=coefficients(a,k)
    if owner==0:
        cost=k*x+s*P+r*Q;xn,yn=x-1,y-1
    elif owner==1:
        cost=(k-E)*x+E*y;xn,yn=x+1,y
    else:
        cost=-E*x+E*y+q*U+p*V;xn,yn=x,y+1
    nxt=(xn,yn,max(U,xn),max(V,-xn),max(R,yn),max(S,-yn),
         max(P,yn-xn),max(Q,xn-yn))
    return cost,nxt


def residual(z,a,k,owner):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,E,de,u,A0,KA,KB,KC=coefficients(a,k)
    cost,nxt=step(z,a,k,owner)
    if owner==0:
        v,w=int(nxt[3]>V),int(nxt[5]>S)
        if not v and not w:lin=p*(x+V)+s*P+2*a*a*Q
        elif v and not w:lin=p*(P+x-y)+2*a*(S+P-V)+(s-2)*P+2*a*a*Q
        elif w and not v:lin=p*(V+x)+s*P+2*a*(V+Q-S)
        else:lin=p*(P+x-y)+(s-p)*P+2*a*Q
        corr=(p-k)/2-p*v+(v-a*w)**2+de*w
        assert corr<=1
    elif owner==1:
        v,w=int(nxt[2]>U),int(nxt[7]>Q)
        if not v and not w:lin=u*(U-x)+2*E*(Q-x+y)
        elif v and not w:lin=u*Q+2*de*(Q-x+y)+u*(U-x)
        elif w and not v:lin=u*U+2*de*(S+y)+u*(Q-x+y)
        else:lin=u*U+u*Q+2*de*(S+y)
        corr=A0/2-u*v-(2*E-de)*w
        assert corr<=F(3,2)
    else:
        lin=3*k*U;corr=E/2
    assert lin>=0
    assert cost-(potential(nxt,a,k)-potential(z,a,k))==lin-corr
    assert min(cone(nxt))>=0


def finite(word,initial,a,k):
    assert word[0]==1
    z=(F(0),F(0),*map(F,initial));first=z;W=F(0)
    assert min(cone(z))>=0
    for owner in word:
        cost,z=step(z,a,k,owner);W+=cost
    *_,KA,KB,KC=coefficients(a,k)
    na,nb,nc=(word.count(i) for i in range(3))
    rhs=(potential(z,a,k)-potential(first,a,k)+KA*na+KB*nb+KC*nc
         -3*(z[3]-first[3]+z[5]-first[5])-4*(z[2]-first[2]+z[7]-first[7]))
    assert W>=rhs,(word,initial,a,k,W,rhs)


if __name__=='__main__':
    a=F(31,80)
    choices=((F(7,25),F(7,25)),(a,F(0)),(a,(1-2*a*a)/3),
             (F(2,5),F(1,5)),(F(0),F(0)),(F(1,2),F(1,6)))
    states=0
    for U,V,R,S,P,Q in product(range(2),repeat=6):
        for x,y in product(range(-V,U+1),range(-S,R+1)):
            z=tuple(map(F,(x,y,U,V,R,S,P,Q)))
            if min(cone(z))<0:continue
            for a,k in choices:
                for owner in range(3):residual(z,a,k,owner)
            states+=1
    words=0
    for length in range(1,8):
        for rest in product(range(3),repeat=length-1):
            word=(1,)+rest
            for initial in ((0,0,0,0,0,0),(1,0,1,1,0,1)):
                for a,k in choices:finite(word,initial,a,k)
            words+=1
    print({'valid_states_all_record_residuals':states,
           'word_shapes_with_two_initial_envelopes':words,
           'rational_parameter_choices':len(choices),'status':'PASS'})

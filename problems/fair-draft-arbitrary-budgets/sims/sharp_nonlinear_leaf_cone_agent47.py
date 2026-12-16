#!/usr/bin/env python3
"""Exact broad-domain prefix potential and sharp nonlinear leaf support."""
from fractions import Fraction as F
from itertools import product
from parametric_head_cone_agent47 import cone


def coefficients(a,k):
    assert 0<=a<=1 and k>=0 and a+k<=1 and 3*k+a*a<=1
    p=2*(1-a);q=p+k;r=2*(1-k);s=3*(1-k)-a*a
    E=1-k-a*a;de=a*(1-a);u=2*(1-a-k);A0=k+E+u
    KA=1-a+k/2+2*a*a
    KB=F(5,2)-a-3*k-F(3,2)*a*a
    KC=-F(1,2)+F(7,2)*k+a*a/2
    assert E==u/2+de and A0==3-2*k-2*a-a*a
    assert min(p,r,s,u,E,de,s-2,s-p,2*E-de)>=0
    assert 0<=KA<=2 and 0<=KB<=F(5,2)
    assert KA+KB+KC==3-2*a+k+a*a
    return p,q,r,s,E,de,u,A0,KA,KB,KC


def potential(z,a,k):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,E,de,u,A0,*_=coefficients(a,k)
    return (A0*x*x/2-E*x*y+E*y*y/2-u*x*U-2*E*x*Q+u*y*U+p*y*V
            +(V-a*S)**2+de*(S-Q)**2)


def step(z,a,k,owner):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,E,de,u,A0,*_=coefficients(a,k)
    if owner==0:cost=k*x+s*P+r*Q;xn,yn=x-1,y-1
    elif owner==1:cost=(k-E)*x+E*y;xn,yn=x+1,y
    else:cost=-E*x+E*y+q*U+p*V;xn,yn=x,y+1
    nxt=(xn,yn,max(U,xn),max(V,-xn),max(R,yn),max(S,-yn),
         max(P,yn-xn),max(Q,xn-yn))
    return cost,nxt


def check_residual(z,a,k,owner):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,E,de,u,A0,*_=coefficients(a,k)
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
    else:lin=3*k*U;corr=E/2
    assert lin>=0 and cost-(potential(nxt,a,k)-potential(z,a,k))==lin-corr
    assert min(cone(nxt))>=0


def finite(word,initial,a,k):
    z=(F(0),F(0),*map(F,initial));first=z;W=F(0)
    assert word[0]==1 and min(cone(z))>=0
    for owner in word:
        cost,z=step(z,a,k,owner);W+=cost
    *_,KA,KB,KC=coefficients(a,k)
    na,nb,nc=(word.count(i) for i in range(3))
    rhs=(potential(z,a,k)-potential(first,a,k)+KA*na+KB*nb+KC*nc
         -3*(z[3]-first[3]+z[5]-first[5])-4*(z[2]-first[2]+z[7]-first[7]))
    assert W>=rhs


def sharpness():
    count=0
    for beta,r in product((F(0),F(1,5),F(1,2),F(4,5),F(99,100),F(1)),
                          (F(1),F(7,3),F(100))):
        ds=(r*(beta*beta-2*beta),r*(3*beta-beta*beta),
            r*(F(3,2)-beta+beta*beta/2),-r)
        ea,ec=ds[0]+ds[1],ds[2]+ds[3]
        assert ea==beta*r and ec==(1-beta)**2*r/2
        radical=r-ea-ec
        assert radical>=0 and radical*radical==ec*(2*ea+ec)
        assert (r-ea)**2==2*r*ec
        if beta<1:
            lam=2/(1+beta);mu=2/(1-beta*beta)
            assert mu==lam*lam/(2*(lam-1))
            assert lam*ea+mu*ec==r
        count+=1
    return count


if __name__=='__main__':
    choices=((F(0),F(1,3)),(F(1,2),F(1,4)),(F(3,4),F(0)),
             (F(3,4),F(1,12)),(F(9,10),F(1,20)),(F(1),F(0)))
    states=0
    for U,V,R,S,P,Q in product(range(2),repeat=6):
        for x,y in product(range(-V,U+1),range(-S,R+1)):
            z=tuple(map(F,(x,y,U,V,R,S,P,Q)))
            if min(cone(z))<0:continue
            for a,k in choices:
                for owner in range(3):check_residual(z,a,k,owner)
            states+=1
    words=0
    for length in range(1,7):
        for rest in product(range(3),repeat=length-1):
            for initial in ((0,0,0,0,0,0),(1,0,1,1,0,1)):
                for a,k in choices:finite((1,)+rest,initial,a,k)
            words+=1
    print({'broad_domain_states':states,'word_shapes':words,
           'parameter_choices':len(choices),'attaining_head_identities':sharpness(),
           'status':'PASS'})

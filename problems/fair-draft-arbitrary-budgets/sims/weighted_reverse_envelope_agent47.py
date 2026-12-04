#!/usr/bin/env python3
"""Exact finite certificate for the weighted reverse-envelope potential."""
from fractions import Fraction as F
from itertools import product


def params(theta):
    lam=2/(1+theta-theta*theta)
    mu=lam*(1+theta)
    assert lam*theta*(1-theta)==2-lam
    return lam,mu


def potential(state,theta):
    x,y,U,V,R,S=state
    lam,mu=params(theta)
    return lam*(x+V-theta*R)**2/2-lam*x*R+y*y/2-lam*y*(U+V)


def step(state,letter,theta):
    x,y,U,V,R,S=state
    lam,mu=params(theta)
    if letter==0:
        cost=mu*R+(mu+1)*S
        xn=x-1
        nxt=(xn,y,U,max(V,-xn),R,S)
    elif letter==1:
        cost=-y
        xn,yn=x+1,y+1
        nxt=(xn,yn,max(U,xn),V,max(R,yn),S)
    else:
        cost=-y+lam*(U+V)
        yn=y-1
        nxt=(x,yn,U,V,R,max(S,-yn))
    return cost,nxt


def residual_identity(state,letter,theta):
    x,y,U,V,R,S=state
    lam,mu=params(theta)
    cost,nxt=step(state,letter,theta)
    dU,dV,dR,dS=[nxt[i]-state[i] for i in range(2,6)]
    if letter==0:
        if dV:
            linear=(mu-lam)*R+lam*y+(mu+1)*S
            correction=0
        else:
            linear=lam*(x+V)+(mu+1)*S
            correction=lam/2
    elif letter==1:
        if not dU and not dR:
            linear=(mu-2)*R+2*(R-y)+lam*(U-x)
        elif dU and not dR:
            linear=mu*R+(lam-2)*y
        elif dR and not dU:
            linear=lam*theta*(x+V)+lam*U
        else:
            linear=lam*R+lam*theta*(x+V)+lam*U
        correction=lam*(1-theta*dR)**2/2+F(1,2)-lam*(dU+dR)
    else:
        linear=0
        correction=F(1,2)
    assert linear>=0
    assert cost-(potential(nxt,theta)-potential(state,theta))==linear-correction


def finite_check(word,initial,theta):
    assert word[0]==1
    lam,mu=params(theta)
    state=(F(0),F(0),*map(F,initial))
    first=state
    W=F(0)
    for letter in word:
        cost,state=step(state,letter,theta)
        W+=cost
    a,b,c=(word.count(i) for i in range(3))
    dU,dV,dR=(state[i]-first[i] for i in (2,3,4))
    rhs=(potential(state,theta)-potential(first,theta)
         +lam*a/2+(lam/2+mu-F(1,2))*b-F(c,2)
         -lam*dV/2-(lam+mu)*(dU+dR))
    assert W>=rhs,(word,initial,theta,W,rhs)


if __name__=='__main__':
    thetas=(F(0),F(1,10),F(1,5),F(1,3),F(1,2))
    states=0
    for U,V,R,S in product(range(3),repeat=4):
        for x,y in product(range(-V,U+1),range(-S,R+1)):
            state=tuple(map(F,(x,y,U,V,R,S)))
            for theta,letter in product(thetas,range(3)):
                residual_identity(state,letter,theta)
            states+=1
    words=0
    for length in range(1,7):
        for rest in product(range(3),repeat=length-1):
            word=(1,)+rest
            for initial,theta in product(((0,0,0,0),(1,0,0,1),(2,1,2,1)),thetas):
                finite_check(word,initial,theta)
            words+=1
    print({'integer_states_all_residuals':states,
           'word_shapes_with_initial_envelopes':words,
           'rational_parameter_choices':len(thetas),'status':'PASS'})

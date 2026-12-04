#!/usr/bin/env python3
"""Exact certificate for center deviation >= -2 own excess - other excess."""
from fractions import Fraction as F
from itertools import product


def potential(s):
    x,y,U,V,R,S=s
    return x*x/2+2*x*V-x*S-2*y*V+y*S+(V-S)**2


def step(s,owner):
    x,y,U,V,R,S=s
    if owner==0:
        return x+R+S,(x-1,y,U,max(V,1-x),R,S)
    if owner==1:
        return x,(x+1,y+1,max(U,x+1),V,max(R,y+1),S)
    return 3*U+2*V,(x,y-1,U,V,R,max(S,1-y))


def residual(s,owner):
    x,y,U,V,R,S=s
    cost,nxt=step(s,owner)
    if owner==0:
        rec=nxt[3]>V
        linear=R+2*(y+S) if rec else 2*(x+V)+R
        correction=-F(1,2) if rec else F(1,2)
    elif owner==1:
        linear=0;correction=F(1,2)
    else:
        rec=nxt[5]>S
        linear=3*U+2*V+x if rec else 3*U+S
        correction=0
    assert linear>=0
    assert cost-(potential(nxt)-potential(s))==linear-correction


def finite(word,initial):
    assert word[0]==1
    state=(F(0),F(0),*map(F,initial));first=state;W=F(0)
    for owner in word:
        cost,state=step(state,owner);W+=cost
    a,b,c=(word.count(i) for i in range(3))
    rhs=(potential(state)-potential(first)+F(5*a-b,2)+3*c
         -F(5,2)*(state[3]-first[3])-3*(state[5]-first[5]))
    assert W>=rhs,(word,initial,W,rhs)


if __name__=='__main__':
    states=0
    for U,V,R,S in product(range(3),repeat=4):
        for x,y in product(range(-V,U+1),range(-S,R+1)):
            state=tuple(map(F,(x,y,U,V,R,S)))
            for owner in range(3):residual(state,owner)
            states+=1
    words=0
    for length in range(1,9):
        for rest in product(range(3),repeat=length-1):
            word=(1,)+rest
            for initial in ((0,0,0,0),(1,0,0,1),(2,1,2,1)):
                finite(word,initial)
            words+=1
    print({'integer_states_all_residuals':states,
           'word_shapes_with_three_initial_envelopes':words,'status':'PASS'})

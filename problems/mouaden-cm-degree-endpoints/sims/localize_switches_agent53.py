#!/usr/bin/env python3
"""Exact localization of the two contacts and slope jumps.
Depends on the global contact classification and its exact interval primitives.
All numerical targets are rational; no floating point optimizer or oracle.
"""
from global_contacts_agent53 import *

def rat(s): return Q(str(s))
def down(x,n=15):
    p=10**n;return Q(x.numerator*p//x.denominator,p)
def up(x,n=15):return -down(-x,n)
def fixed(x,n):
    p=10**n;k=x*p;assert k.denominator==1
    k=k.numerator;sign='-' if k<0 else '';k=abs(k)
    return f'{sign}{k//p}.{k%p:0{n}d}'
def enclosure(label,x,n=10):
    print(label,f'[{fixed(down(x.lower(),n),n)}, {fixed(up(x.upper(),n),n)}]',flush=True)
def point(env,t):
    r=env.ratio(t,t,Q(0));assert r is not None;return r

def above_everywhere(env,a,window):
    def pred(l,h):return env.integral(0,(l+h)/2,(h-l)/2,Q(0),a0=a).pos()
    return cover([window],pred,'strict upper',minwidth=Q(1,10**11))

def compare(env,winner_t,loser_window):
    a=down(point(env,winner_t).lower(),17)
    n=above_everywhere(env,a,loser_window)
    enclosure('winner anchor',I(a),12)
    print('strict loser-window exclusion',n,flush=True)
    return a

def localize_contact(env,hnu,aiv,window,tbox):
    mid=(aiv.lower()+aiv.upper())/2;rad=(aiv.upper()-aiv.lower())/2
    def exclude(l,h):
        if l>=h:return True
        t=(l+h)/2;ht=(h-l)/2
        htiv=env.integral(0,t,ht,hnu,r=1,a0=mid)
        gd=env.integral(1,t,ht,hnu,r=1)
        htiv=htiv.widen(gd.absolute()*rad)
        return htiv.pos() or htiv.neg() or env.stationary(l,h,hnu)
    return cover([(window[0],tbox[0]),(tbox[1],window[1])],exclude,'contact location',minwidth=Q(1,10**10))

def slope_bound(env,hnu,tbox):
    rv=env.slope(*tbox,hnu)
    assert rv is not None and rv.neg()
    return 1/(12*rv)

def solve_switch(poly,errors,limits,label,nulo,nuhi,Ebox,Lbox,Lwin,upper_guess,left_winner):
    assert nulo<nuhi
    nmid=(nulo+nuhi)/2;hnu=(nuhi-nulo)/2
    e=(Ebox[0]+Ebox[1])/2;l=(Lbox[0]+Lbox[1])/2
    el=Envelope(nulo,poly,errors,limits);eh=Envelope(nuhi,poly,errors,limits)
    if left_winner=='L':
        compare(el,l,E);alo=compare(eh,e,Lwin)
    else:
        compare(el,e,Lwin);alo=compare(eh,l,E)
    for win in (E,Lwin):print('upper bound cover',above_everywhere(el,upper_guess,win),flush=True)
    # alpha is decreasing; the proved unique switch lies in this bracket.
    aiv=I(alo,upper_guess)
    env=Envelope(nmid,poly,errors,limits)
    print(label,'nu',str(nulo),str(nuhi),flush=True)
    enclosure('lambda',-12*aiv,12)
    print('early contact',str(Ebox),localize_contact(env,hnu,aiv,E,Ebox),flush=True)
    print('late contact',str(Lbox),localize_contact(env,hnu,aiv,Lwin,Lbox),flush=True)
    dsE=slope_bound(env,hnu,Ebox);dsL=slope_bound(env,hnu,Lbox)
    enclosure('early delta derivative',dsE,8);enclosure('late delta derivative',dsL,8)
    left,right=(dsL,dsE) if left_winner=='L' else (dsE,dsL)
    jump=right-left;assert jump.neg();enclosure('delta derivative jump',jump,8)
    return aiv,dsE,dsL

def main():
    poly,errors,limits=prepare()
    solve_switch(poly,errors,limits,'LOW',rat('.130383791'),rat('.130383794'),(rat('3.28148'),rat('3.28150')),(rat('8.39688'),rat('8.39691')),(rat('7.2'),rat('9.7')),rat('.089168820'), 'L')
    solve_switch(poly,errors,limits,'HIGH',rat('.535677931'),rat('.535677935'),(rat('4.02308'),rat('4.02312')),(rat('9.15488'),rat('9.15494')),(rat('7.75'),rat('10.75')),rat('.016697437'), 'E')
    print('BOTH EXACT SWITCH LOCALIZATIONS PASSED',flush=True)
if __name__=='__main__':main()

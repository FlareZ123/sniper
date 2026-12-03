#!/usr/bin/env python3
"""Exact local checks for direct prefix network path weight and lower-band constants."""
from fractions import Fraction as F
from math import comb, prod
from collections import Counter

def paths(j,h,a=1,i=None,steps=()):
    if i is None:i=j
    if a>h:
        if i==h:yield steps
        return
    if i<a:return
    for u in range(2):
        for v in range(2):
            k=i+u+v
            if k>h:continue
            for s in range(h-k+1):
                yield from paths(j,h,a+1,k+s,steps+((i,u,v,s),))

def check(n,j,h,steps,q):
    p=1/q;r=q-1
    qi=lambda m:(q**m-1)/r
    actual=p**(-j*j-2*h*n+comb(h,2))/(r**(h+j)*prod(qi(k) for k in range(1,j+1)))
    down=[];up=[];vis=[];S=0;sum_i=0;sum_vs=0
    for a,(i,u,v,s) in enumerate(steps,1):
        sum_i+=i;sum_vs+=v+s;S+=s
        b2=n-2*a+2;b1=b2-1
        if u:actual*=p**b2
        else:actual*=1-p**(b2+i);down.append(b2+i)
        k=i+u
        if v:actual*=p**b1
        else:actual*=1-p**(b1+k);down.append(b1+k)
        k+=v
        actual*=p**((1-a)*s)/prod(1+p**(1-a+x) for x in range(k,k+s+1))
        vis.extend(range(k-a+1,k-a+s+2))
        up.extend(n-2*a+k+t for t in range(1,s+1))
    E=j*j+h*h-sum_i+comb(h,2)-comb(j,2)+sum_vs
    assert Counter(down)==Counter(range(n-h+1,n+j+1))+Counter(up)
    expected=r**S*q**E*prod(qi(m) for m in down)/(prod(qi(k) for k in range(1,j+1))*prod(1+q**d for d in vis))
    assert actual==expected and E>=comb(j+1,2)+comb(h,2)
    assert E<=3*h*h and sum(vis)<=h*(h+1)//2+S*h
    assert sum(d*d for d in vis)<=h**3+S*h*h
    if not S:assert E-F(sum(vis),2)>0

def main():
    cnt=0
    for n in range(1,8):
        for h in range(1,n+1):
            for j in range(1,h+1):
                for st in paths(j,h):
                    for q in (F(2),F(3,2)):
                        check(n,j,h,st,q);cnt+=1
    assert F(6,823)+F(102,1450)<F(33,400)
    print(f'PASS {cnt} exact path weights, factorial multiset cancellations, and bounds; lower-band constant inequality exact')
if __name__=='__main__':main()

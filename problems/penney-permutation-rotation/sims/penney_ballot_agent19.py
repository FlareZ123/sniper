#!/usr/bin/env python3
"""Independent endpoint-order diagnostics and exact scalar checks.
Not used as an all-size proof: that is the ballot argument in the manuscript.
Python 3 standard library only.
"""
from fractions import Fraction as F
from math import comb, factorial

def cat(j):
    return comb(2*j,j)//(j+1)

def ballot(u,v):
    if u<0 or v<0 or u<v:
        return 0
    return comb(u+v,v)-(comb(u+v,v-1) if v else 0)

def gap_sum(j,s):
    return sum(ballot(s,t)*ballot(j-t-1,j-s) for t in range(s))+(cat(j) if s==j else 0)

def model_odd(h,j,r):
    if r==2*h:
        return (j+1)*cat(j)
    s=r-h
    return cat(j)+(gap_sum(j,s) if 1<=s<=j else 0)

def alt(k):
    h=k//2
    return tuple(x for i in range(h) for x in (i,h+1+i))+(h,)

def pred(a,r):
    low=a[-1]
    return (r,)+tuple(x-(x>low)+(x-(x>low)>=r) for x in a[:-1])

def order(a):
    return tuple(sorted(range(len(a)),key=a.__getitem__))

def endpoint_orders(x,y,d):
    """Independent topological enumeration, no gap-merging assumption."""
    k=len(x); n=k+d; before=[0]*n
    for a,z in ((x,0),(y,d)):
        chain=order(a); seen=0
        for i in chain:
            before[z+i]|=seen
            seen|=1<<(z+i)
    full=(1<<n)-1
    def go(mask,seq):
        if mask==full:
            yield seq; return
        todo=full^mask
        while todo:
            bit=todo&-todo; todo-=bit; i=bit.bit_length()-1
            if not before[i]&~mask:
                yield from go(mask|bit,seq+(i,))
    yield from go(0,())

def clean(x,y,d,a,b):
    k=len(x); oa,ob=order(a),order(b); total=0
    for seq in endpoint_orders(x,y,d):
        vals=[0]*(k+d)
        for r,i in enumerate(seq):vals[i]=r
        if not any(order(vals[t:t+k]) in (oa,ob) for t in range(1,d)):
            total+=1
    return total

def scalar_checks():
    def L(k,d):return F(factorial(k),factorial(k+d))
    def f(k,d):return comb(2*d,d)*L(k,d)
    def H(k):return F(8*(k-1),factorial(k)-2*(k-1))
    def E(k):return F(3,2)*(f(k,k-2)+f(k,k-1))+H(k)
    def U(k):return F(6,(k+4)*(k+5))/(1-F(4,(k+6)*(k+7)))
    def S(k):return L(k,3)/(1-F(4,(k+4)*(k+5)))
    k=9
    assert U(k)+2*E(k)/L(k,3)<F(4,5)
    assert E(k)/L(k,2)<F(1,30)
    assert H(k)/L(k,2)<F(1,50)
    assert S(k)/L(k,2)<F(1,11)
    assert F(1,11)+F(1,30)<F(1,8)
    assert 2-F(1,50)-F(1,30)>F(19,10)
    assert F(52,15)-2*F(11,10)-F(679,120)*F(1,10)-F(19,80)*F(1,110)>0
    print('scalar bounds at k=9:',float(U(k)+2*E(k)/L(k,3)),float(E(k)/L(k,2)),float(H(k)/L(k,2)),float(S(k)/L(k,2)))

def diagnostics():
    cases=0
    for k in range(7,20,2):
        h=k//2;a=alt(k)
        for r in range(k):
            b=pred(a,r)
            for d in range(2,min(k-2,12)):
                aa=clean(a,a,d,a,b); ba=clean(b,a,d,a,b)
                if d%2==0:
                    j=d//2;bound=2 if j==1 else cat(j-1)
                    assert ba==0 and aa<=bound,(k,r,d,aa,ba)
                    if r>h:assert aa==bound,(k,r,d,aa,bound)
                    if r==h:assert aa==0,(k,r,d,aa)
                else:
                    j=d//2;assert aa==0
                    assert ba<=model_odd(h,j,r),(k,r,d,ba,model_odd(h,j,r))
                    if r>h:assert ba==model_odd(h,j,r),(k,r,d,ba,model_odd(h,j,r))
                    if r==h:assert ba<=cat(j)
                if r==h+1:
                    assert clean(a,b,d,a,b)+clean(b,b,d,a,b)==0
                cases+=1
    print('independent endpoint diagnostics PASS:',cases)

if __name__=='__main__':
    scalar_checks();diagnostics()

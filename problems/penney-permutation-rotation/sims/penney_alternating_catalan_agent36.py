#!/usr/bin/env python3
"""Independent exact regression for Agent36's alternating predecessor proof.
No author code or stored profiles. Regression is not the analytic proof.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial

def cat(j):
    return comb(2*j,j)//(j+1)

def pat(seq):
    return tuple(sorted(range(len(seq)), key=seq.__getitem__))

def pred(a,r):
    n=len(a)
    t=[r]+[None]*(n-1)
    for i,ix in enumerate(pat(a[:-1])):
        t[ix+1]=i+(i>=r)
    return tuple(t)

def shuffles(x,y):
    if not x:
        yield y
    elif not y:
        yield x
    else:
        for s in shuffles(x[1:],y):
            yield x[:1]+s
        for s in shuffles(x,y[1:]):
            yield y[:1]+s

def endpoint_orders(a,b,d):
    k=len(a)
    x=pat(a)
    y=tuple(i+d for i in pat(b))
    shared=tuple(i for i in x if i>=d)
    if shared!=tuple(i for i in y if i<k):
        return
    ix=iy=0
    blocks=[]
    for anchor in shared+(None,):
        jx=x.index(anchor) if anchor is not None else k
        jy=y.index(anchor) if anchor is not None else k
        blocks.append(tuple(s+((anchor,) if anchor is not None else ())
                            for s in shuffles(x[ix:jx],y[iy:jy])))
        ix,iy=jx+1,jy+1
    for parts in product(*blocks):
        order=sum(parts,())
        assert len(order)==k+d and len(set(order))==k+d
        ranks=[0]*(k+d)
        for i,j in enumerate(order):
            ranks[j]=i
        yield ranks

def counts(a,b,d):
    k=len(a)
    A,B=pat(a),pat(b)
    c={}
    for i,x in enumerate((a,b)):
        for j,y in enumerate((a,b)):
            total=survive=0
            for ranks in endpoint_orders(x,y,d):
                total+=1
                assert pat(ranks[:k])==pat(x) and pat(ranks[d:d+k])==pat(y)
                if not any(pat(ranks[s:s+k]) in (A,B) for s in range(1,d)):
                    survive+=1
            c[i,j]=(total,survive)
    return c

def scalar_checks():
    for k in range(9,201,2):
        L=lambda d:F(factorial(k),factorial(k+d))
        f=lambda d:comb(2*d,d)*L(d)
        H=F(8*(k-1),factorial(k)-2*(k-1))
        a,b,c=L(1),L(2),L(3)
        e=F(3,2)*(f(k-2)+f(k-1))+H
        S=F(8,(k+4)*(k+5))/(1-F(5,(k+6)*(k+7)))
        T=1+F(2,(k+4)*(k+5))/(1-F(4,(k+6)*(k+7)))
        assert e/c<F(377,1000)
        assert S<F(45,1000)
        assert 2*e/c+S<1
        assert T<2
        assert (a+2*b)*(2-3*a-2*c)>(a+3*c)*(2-a-2*b)>0
        assert 2-3*a-2*c>0
        C=F(45*(k-1),factorial(k))+(k+1)*H/50
        lam=1/(1-F(4,factorial(k)))
        Wbyc=(k+2)*(k+3)*C
        assert Wbyc<F(136,1000)
        assert 2*e/c+S+Wbyc<1
        assert lam**(k-1)<F(101,100)
        assert F(101,100)*(T+2*e/c)+2*(lam-1)*a/c<2
        assert F(101,100)*T+2*(lam-1)*a/c<2
    print('Exact scalar margins k=9,11,...,199 passed; proof uses monotonic bounds.')

def regression():
    tests=orders=0
    for k in (7,9,11,13,15,17):
        h=k//2
        a=tuple(z for i in range(h) for z in (i,h+1+i))+(h,)
        for r in range(k):
            b=pred(a,r)
            for d in range(1,k-2):
                c=counts(a,b,d)
                orders+=sum(x for x,y in c.values())
                P=c[0,0][1]+c[1,0][1];Q=c[0,1][1]+c[1,1][1]
                if d==1:
                    assert (P,Q)==((2,1) if r==h else (1,0)),(k,r,d,c)
                elif d%2==0:
                    j=d//2
                    v=2 if j==1 else cat(j-1)
                    assert c[0,1][0]==c[1,0][0]==0
                    assert c[0,0][1]<=v
                    if r==h:assert c[0,0][1]==0
                    if r>h:assert (P,Q)==(v,0),(k,r,d,c)
                else:
                    j=d//2
                    assert c[0,0][0]==c[1,1][0]==0
                    if r<=h:assert P<=cat(j),(k,r,d,c)
                    else:
                        assert Q==0
                        t=r-h
                        if t==h:
                            assert P==(j+1)*cat(j)
                        elif t>j:
                            assert P==cat(j)
                        else:
                            assert cat(j)<=P<=(j+2)*cat(j)
                        if j==1:assert P==(3 if t==1 else 2 if t==h else 1)
                tests+=1
        print('k',k,'passed',flush=True)
    assert (tests,orders)==(718,207664)
    print(tests,'short profiles;',orders,'exact endpoint orders checked')

def overlap(a,b,d):
    n=len(a);x=pat(a);y=tuple(i+d for i in pat(b))
    sx=tuple(i for i in x if i>=d);sy=tuple(i for i in y if i<n)
    if sx!=sy:return 0
    i=j=0;p=1
    for s in sx+(None,):
        u=x.index(s) if s is not None else n
        v=y.index(s) if s is not None else n
        p*=comb(u-i+v-j,u-i);i=u+1;j=v+1
    return p

def author_odd_checks():
    for k in range(9,31,2):
        h=k//2;a=tuple(v for i in range(h) for v in (i,h+1+i))+(h,)
        L=lambda d:F(factorial(k),factorial(k+d))
        H=F(8*(k-1),factorial(k)-2*(k-1))
        boxes=[]
        for r in range(k):
            b=pred(a,r);p=q=0
            for d in range(1,7):
                c=counts(a,b,d)
                p+=(c[0,0][1]+c[1,0][1])*L(d)
                q+=(c[0,1][1]+c[1,1][1])*L(d)
            pe=sum((overlap(a,a,d)+overlap(b,a,d))*L(d) for d in range(7,k))
            qe=sum((overlap(a,b,d)+overlap(b,b,d))*L(d) for d in range(7,k))
            pl,ph=p-H,p+pe+H;ql,qh=q-H,q+qe+H
            assert ph<1 and qh<1
            boxes.append(((pl-qh)/(2-pl-qh),(ph-ql)/(2-ph-ql)))
        m=min(boxes[h+1][0]-box[1] for i,box in enumerate(boxes) if i!=h+1)
        assert m>F(17,1000000)
        print(k,'exact interval margin positive',float(m))

if __name__=='__main__':
    scalar_checks();regression();author_odd_checks()

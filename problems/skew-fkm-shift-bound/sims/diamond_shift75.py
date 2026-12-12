#!/usr/bin/env python3
"""Exact diagnostics for serial square/edge skew order polynomials (Agent 75).
No external dependencies. All arithmetic is integer except the exact rational
coefficient threshold calculation. See the accompanying proof for all orders.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import comb, factorial, gcd


def literal_square(k,a):
    out=defaultdict(lambda:[0]*4)
    for i in range(1,k+2):
        u=a+(i<=a); b=min(i,u); rb=i<u
        for j in range(1,k+3):
            v=u+(j<=u); b2=b+(j<=b); c=max(j,v); rc=j>v
            for h in range(1,k+4):
                b3=b2+(h<=b2); c3=c+(h<=c)
                d=min(max(h,b3),c3); rd=b3<h<c3
                out[d][rb+rc+rd]+=1
    return out


def mul(p,q):
    s=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): s[i+j]+=x*y
    return s


def add(p,q):
    return [ (p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0)
            for i in range(max(len(p),len(q))) ]


def scale(p,c):return [c*x for x in p]


def evalp(p,t):
    v=0
    for x in reversed(p):v=v*t+x
    return v


def quad(a,b):
    A=max(a,b+1)
    if b==1:
        pairs=[(1,a,2),(a-1,0,a)]
    else:
        D=(a-b)*(a-b-1); L=a*(b-1)
        q,r=divmod(D,A)
        assert 0<=D<=A*L
        pairs=[(a,b,b+1),(q,0,A),(int(r>0),0,r),(L-q-int(r>0),0,0)]
    out=[0,0,0]
    for c,u,v in pairs:
        assert c>=0 and 0<=u<=A and 0<=v<=A
        out=add(out,scale([u*v,u+v,1],c))
    assert out==[a*b*(b+1),a*a+b*b+b,a*b]
    return out


def square(k,a,d):
    b=k+1-a;q=d-1
    if q==0 or q==k+2:return [0]*4
    if q<a:p=[0,q*a,q*b]
    elif q==a:p=quad(a,b)
    elif q==a+1:p=quad(b,a)
    else:p=[0,(k+2-q)*b,(k+2-q)*a]
    return mul([1,1],p)


def weak_word(word,t):
    v=[1]*t
    for c in word:
        if c=='+':v=[sum(v[:j+1]) for j in range(t)]
        elif c=='-':v=[sum(v[j:]) for j in range(t)]
        else:
            total=sum((t-i)*z for i,z in enumerate(v));pref=0;w=[]
            for i,z in enumerate(v):
                total-=(t-i)*z;pref+=(i+1)*z
                w.append((t-i)*pref+(i+1)*total)
            v=w
    return sum(v)


def rank_word(word):
    v=[[0,1]];k=1
    for c in word:
        K=k+(3 if c=='D' else 1);w=[[0]*(K+1) for _ in range(K)]
        for a,p in enumerate(v,1):
            if c=='D':out=((d,square(k,a,d)) for d in range(1,K+1))
            elif c=='+':out=((d,[a if d==a+1 else 0,1]) for d in range(a+1,K+1))
            else:out=((d,[k+1-a if d==a else 0,1]) for d in range(1,a+1))
            for d,q in out:w[d-1]=add(w[d-1],mul(p,q))
        v=w;k=K
    p=[0]*(k+1)
    for q in v:p=add(p,q)
    return p


def words(cost):
    yield ''
    if cost:
        for c in '+-':
            for w in words(cost-1):yield c+w
    if cost>=3:
        for w in words(cost-3):yield 'D'+w


def pure_witnesses(D):
    # W_d = T_d / 2^floor(d/2), compressed positive sum of shifted words.
    W=[None,[1]]
    for d in range(2,D+1):
        mult=scale(add([d*d,2*d,1], [0,0,d-1]), 2 if d%2 else 1)
        # (t+d)^2 +(d-1)t^2, so the coefficient of t^2 is d.
        z=mul(mult,W[d-1])
        for i in range(1,(d-1)//2+1):
            j=d-1-i
            if i>j:continue
            B=comb(2*d,2*i+1)
            if i==j:
                assert B%2==0;B//=2
            e=d//2-i//2-j//2
            assert e>=0 and B%(2**e)==0
            z=add(z,scale(mul([0,2,5,4,1],mul(W[i],W[j])),B//(2**e)))
        W.append(z)
    return W


def bern(f,A):
    n=len(f)-1
    return [sum(f[j]*A**j*(-1)**(k-j)*comb(n-j,k-j) for j in range(k+1)) for k in range(n+1)]


def normal_form(f,A=2):
    # A104's three-shift carry; at A=2 this is the full monoid.
    n=len(f)-1;w={(i,n-i):v for i,v in enumerate(bern(f,1))}
    for b in range(n,0,-1):
        for a in range(n-b+1):
            q,r=divmod(w.get((a,b),0),A);w[a,b]=r
            w[a,b-1]=w.get((a,b-1),0)+q
            w[a+1,b-1]=w.get((a+1,b-1),0)+(A-1)*q
    return w


def main():
    rchecks=0
    for k in range(1,26):
        for a in range(1,k+1):
            out=literal_square(k,a)
            for d in range(1,k+4):
                assert square(k,a,d)==out.get(d,[0]*4),(k,a,d)
                rchecks+=1
    qchecks=0
    for a,b in product(range(1,151),repeat=2):quad(a,b);qchecks+=1
    print('rank-transfer entries:',rchecks,'quadratic witnesses:',qchecks)
    wchecks=0;evals=0
    for word in words(8):
        p=rank_word(word);n=len(p)-1
        for t in range(n+1):
            assert evalp(p,t)==factorial(n)*weak_word(word,t),(word,t)
            evals+=1
        wchecks+=1
    print('mixed words:',wchecks,'literal weak-count evaluations:',evals)
    W=pure_witnesses(40);pc=0;normal2=0;normal3=0;s=Fraction(0)
    for d in range(1,41):
        n=3*d+1
        den=factorial(2*d+1)*2**((d+1)//2)
        assert factorial(n)%den==0
        p=scale(mul([0,2,1],mul(W[d],[comb(d+1,j) for j in range(d+2)])),factorial(n)//den)
        assert len(p)==n+1
        for t in range(n+1):
            assert evalp(p,t)==factorial(n)*weak_word('D'*d,t),(d,t)
            pc+=1
        r=Fraction(4**d,(2*d+1)*comb(2*d,d));s+=Fraction(4**d,2*d*d*comb(2*d,d))
        assert Fraction(p[2],p[1])==d+s/r
        if d<=23:
            w=normal_form(p,2)
            assert min(v for (a,b),v in w.items() if b==0)>=0
            normal2+=1
        else:assert Fraction(d,2)*r>s and bern(p,2)[2]<0
        w=normal_form(p,3)
        assert min(v for (a,b),v in w.items() if b==0)>=0
        normal3+=1
        if d in [23,24]:print('d=',d,'sign of gap=',(Fraction(d,2)*r>s)-(Fraction(d,2)*r<s))
    print('pure-square witness evaluations:',pc,'cap-2 certificates:',normal2,'cap-3 certificates:',normal3)

if __name__=='__main__':main()

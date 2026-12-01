#!/usr/bin/env python3
"""Independent rooted-state and rational jet replay for Agent 19 effective cutoff."""
from fractions import Fraction as Q
from functools import lru_cache

def f(n):
    k,r=divmod(n,3)
    return Q(2**k)*([1,Q(5,8),1][r])

ZERO=(None,0)
ONE=(0,1)
def add(a,b):
    if a[0] is None: return b
    if b[0] is None: return a
    if a[0]==b[0]: return a[0],a[1]+b[1]
    return min(a,b)
def mul(a,b):
    if a[0] is None or b[0] is None:return ZERO
    return a[0]+b[0],a[1]*b[1]
@lru_cache(None)
def state(t):
    A,B,C=(1,1),ZERO,ONE
    for child in t:
        a,b,c=state(child)
        d=add(a,b); T=add(d,c)
        A=mul(A,T)
        B=add(mul(B,d),mul(C,a))
        C=mul(C,b)
    return A,B,C
@lru_cache(None)
def metrics(t):
    A,B,C=state(t);D=add(A,B);T=add(D,C)
    a=Q(A[1],D[1]) if A[0]==D[0] else Q(0)
    if D[0]>T[0]: return 3,a,Q(D[1],T[1]),None
    s=Q(T[1],D[1])
    return (1 if a else 2),a,s,(Q(A[1],D[1]) if not a else None)
def size(t):return 1+sum(map(size,t))
@lru_cache(None)
def trees(n):
    if n==1:return ((),)
    def forests(rem,lo,idx):
        if rem==0:yield ();return
        for k in range(lo,rem+1):
            for j,t in enumerate(trees(k)):
                if k==lo and j<idx:continue
                for tail in forests(rem-k,k,j):yield (t,)+tail
    return tuple(forests(n-1,1,0))
def path(n):return () if n==1 else (path(n-1),)
P1,P2,P3,P4,P5=(path(i) for i in range(1,6));E3=(P1,)*3
def rt(*ts):return tuple(sorted(ts,key=lambda t:(size(t),trees(size(t)).index(t))))
X5=rt(rt(P1,P2));X8=rt(rt(P4,P2));X10=rt(rt(P4,E3))
EQS={P2,P3,X5,X8,X10};CORE={P4,rt(X5),rt(X8)}

def padd(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def pmul(a,b):
    if not a or not b:return ()
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return tuple(c)
@lru_cache(None)
def poly(t):
    A,B,C=(0,1),(),(1,)
    for ch in t:
        a,b,c=poly(ch);d=padd(a,b);T=padd(d,c)
        A=pmul(A,T);B=padd(pmul(B,d),pmul(C,a));C=pmul(C,b)
    return A,B,C
def jets(p,q):
    v=next(i for i,x in enumerate(q) if x)
    assert all(x==0 for x in p[:v])
    p0=Q(p[v] if v<len(p) else 0);p1=Q(p[v+1] if v+1<len(p) else 0)
    q0=Q(q[v]);q1=Q(q[v+1] if v+1<len(q) else 0)
    return p0/q0,(p1*q0-p0*q1)/(q0*q0)
def jetmul(a,b):return a[0]*b[0],a[0]*b[1]+a[1]*b[0]
def ratios(t):
    a,b,c=poly(t);d=padd(a,b);T=padd(d,c)
    return jets(d,T),jets(b,T)
def coretable():
    G9=rt(X8)
    cases={'C0':(P5,), 'C0+X10':(P5,X10),'C2A':(rt(P4,P2),),'C2B':(rt(rt(X5)),),'C2C':(rt(G9),),'C0+X5':(P5,X5),'C0+X8':(P5,X8)}
    expected=[(6,Q(1,5),Q(11,2),Q(16,5)),(16,Q(1,25),Q(11,2),Q(102,5)),(8,Q(1,5),Q(15,2),Q(16,5)),(8,Q(1,5),Q(11,2),Q(16,5)),(11,Q(1,10),Q(19,2),Q(103,10)),(11,Q(1,10),Q(11,2),Q(87,10)),(14,Q(1,20),Q(11,2),Q(197,10))]
    assert ratios(P3)==((Q(1,2),Q(3,4)),(Q(1,2),Q(-1,4)))
    for (name,children),want in zip(cases.items(),expected):
        A=B=(Q(1),Q(0))
        for child in children:
            R,S=ratios(child);A=jetmul(A,R);B=jetmul(B,S)
        d=A[0]-B[0];h=(3*A[0]+B[0])/(2*d);b=(A[1]-B[1])/d
        row=(1+sum(map(size,children)),d,h,b)
        assert row==want,(name,row,want)
        assert 1/d==Q(5,4)*f(row[0]);print(name,*row)
def main():
    gap=Q(0);eqs=set();cores=set();counts=[]
    smallmax={}
    for n in range(1,15):
        ts=trees(n); counts.append(len(ts)); local=Q(0);lmax=Q(0);jmax=Q(0)
        for t in ts:
            typ,a,s,b=metrics(t)
            if typ==3:
                lmax=max(lmax,s)
                assert s<=Q(9,4)*f(n-1)
                assert 1+s<=Q(5,2)*f(n-1)
                if 1+s==Q(5,2)*f(n-1):cores.add(t)
            else:
                assert s<=f(n)
                if s==f(n):eqs.add(t)
                else:local=max(local,s/f(n))
                if typ==2:
                    assert b<=Q(5,4)*f(n)
                    jmax=max(jmax,s+b)
        gap=max(gap,local);smallmax[n]=lmax
        print(n,len(ts),local,lmax,jmax,flush=True)
    assert counts==[1,1,2,4,9,20,48,115,286,719,1842,4766,12486,32973]
    assert eqs==EQS,(eqs,EQS)
    assert cores==CORE,(cores,CORE)
    assert gap==Q(9,10),gap
    assert [smallmax[n] for n in (1,4,5,6,7,8,9)]==[1,4,2,4,8,5,9]
    print('PASS',sum(counts),'rooted trees, largest strict s/f',gap,'equality types',len(eqs),'III cores',len(cores))
    strict=Q(0)
    for m in (1,4,5,6,7,8,9):
        for t in trees(m):
            typ,a,l,_=metrics(t)
            if typ==3:
                r=(1+l)/(2*f(m-1))
                if r<Q(5,4):strict=max(strict,r)
    assert strict==Q(6,5)
    print('strict small-core upper',strict)
    coretable()
    M,L=100,Q(9,4)
    for i in range(6):
        M,L=4*M+1,max(Q(127,100),(1+L)/2+Q(1,50),(3*L+1)/4+Q(1,50),4*L/5+Q(1,50))
        print('bootstrap',i+1,M,L)
    assert M==410965 and L<Q(13,10)
    J=max(Q(126,100),(1+L)/2+Q(1,100),(3*L+1)/4+Q(1,100),4*L/5+Q(1,100))
    assert J==Q(63,50)
    print('J bound',2*M,J)
if __name__=='__main__':main()

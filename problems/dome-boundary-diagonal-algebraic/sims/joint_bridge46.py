#!/usr/bin/env python3
"""Exact joint-bridge certificate; Python 3, standard library only.
An interval (lo, hi) denotes [lo/S, hi/S]. No floating point is used.
"""
from math import isqrt
S = 1 << 30
N, W = 24, 16

def p(n): return n*S, n*S
def ceil(n,d): return -((-n)//d)
def add(a,b): return a[0]+b[0], a[1]+b[1]
def neg(a): return -a[1],-a[0]
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    z=[x*y for x in a for y in b]
    return min(z)//S,ceil(max(z),S)
def div(a,d): return a[0]//d,ceil(a[1],d)
def sq(a):
    z=[a[0]**2,a[1]**2]
    return (0 if a[0]<=0<=a[1] else min(z)//S),ceil(max(z),S)
def inv(a):
    assert a[0]>0
    return S*S//a[1],ceil(S*S,a[0])
def rt(a):
    assert 0<=a[0]<=a[1]
    l,h=isqrt(a[0]*S),isqrt(a[1]*S)
    return l,h+(h*h!=a[1]*S)
def meet(a,b): return max(a[0],b[0]),min(a[1],b[1])
def empty(a): return a[0]>a[1]

a=[p(1),div(add(rt(p(6)),rt(p(2))),4),div(rt(p(3)),2),div(rt(p(2)),2),div(p(1),2),div(sub(rt(p(6)),rt(p(2))),4),p(0)]
cs=[a[t] if t<=6 else neg(a[12-t]) for t in (min(k,N-k) for k in range(N))]
sn=[cs[(k-6)%N] for k in range(N)]
cp=[[mul(x,y) for y in cs] for x in cs]
sp=[[mul(x,y) for y in sn] for x in sn]

def check(A,B,C,D,E):
    pos,negs=[0]*N,[0]*N
    bx=[mul(B,c) for c in cs]; cy=[mul(C,c) for c in cs]
    for i in range(N):
        for j in range(N):
            z=add(add(add(A,bx[i]),cy[j]),add(mul(D,cp[i][j]),mul(E,sp[i][j])))
            if z[0]>S//2: pos[i]|=1<<j
            if z[1]<S//2: negs[i]|=1<<j
    for i in range(N):
        u=v=0
        for k in range(W):
            u|=pos[(i+k)%N];v|=negs[(i+k)%N]
        if u.bit_count()<=N-W or v.bit_count()<=N-W: return False
    return True

def certify(sign):
    stats=dict(nodes=0,passed=0,pruned=0,split=0,max_depth=0)
    def visit(q,v,depth):
        stats['nodes']+=1;stats['max_depth']=max(stats['max_depth'],depth)
        t=sq(v);den=add(p(1),t)
        c=mul(sub(p(1),t),inv(den));c=meet(c if sign==1 else neg(c),(-S,S))
        d=meet(mul(add(v,v),inv(den)),(0,S))
        w=meet(sub(add(p(1),sq(q)),mul(add(q,q),c)),(S//3,4*S))
        if empty(w): stats['pruned']+=1;return
        s=rt(inv(w));r=mul(q,s);bound=(0,rt(p(3))[1]);r=meet(r,bound);s=meet(s,bound)
        if empty(r) or empty(s): stats['pruned']+=1;return
        R=rt(sub(p(1),div(sq(r),4)));T=rt(sub(p(1),div(sq(s),4)))
        A=meet(div(mul(mul(r,s),c),4),div(sub(add(sq(r),sq(s)),p(1)),8))
        if empty(A): stats['pruned']+=1;return
        B=div(mul(mul(s,R),d),2);C=div(mul(mul(r,T),d),2);E=mul(R,T);D=neg(mul(E,c))
        if check(A,B,C,D,E): stats['passed']+=1;return
        assert depth<36,('unresolved',sign,q,v,depth)
        stats['split']+=1
        if q[1]-q[0]>=v[1]-v[0]:
            m=sum(q)//2;assert q[0]<m<q[1]
            visit((q[0],m),v,depth+1);visit((m,q[1]),v,depth+1)
        else:
            m=sum(v)//2;assert v[0]<m<v[1]
            visit(q,(v[0],m),depth+1);visit(q,(m,v[1]),depth+1)
    visit((0,S),(0,S),0)
    assert stats['nodes']==stats['passed']+stats['pruned']+stats['split']==2*stats['split']+1
    return stats

if __name__=='__main__':
    for sign,expected in [(-1,(81,41,0,40,8)),(1,(409,203,2,204,11))]:
        out=certify(sign);print(sign,out)
        assert tuple(out.values())==expected
    print('PASS joint bridge certificate')

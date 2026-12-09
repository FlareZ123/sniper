#!/usr/bin/env python3
"""Exact interval certificate: all non-edge fourth-order solids, real q,E>=2."""
from functools import lru_cache
S=1<<48
class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):
        self.l=l; self.h=l if h is None else h
        if self.l>self.h: raise ValueError('empty interval')
    @staticmethod
    def rat(n,d=1):return I(n*S//d,-(-n*S//d))
    def __add__(a,b):
        if isinstance(b,int):b=I.rat(b)
        return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if isinstance(b,int):b=I.rat(b)
        p=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(p)//S,-(-max(p)//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if isinstance(b,int):b=I.rat(b)
        if b.l<=0:raise ValueError('nonpositive denominator')
        return a*I(S*S//b.h,-(-S*S//b.l))
    def __rtruediv__(a,b):return I.rat(b)/a
    def __pow__(a,n):
        if n<0 or a.l<0:raise ValueError('power')
        if n==0:return I.rat(1)
        d=S**(n-1)
        return I(a.l**n//d,-(-a.h**n//d))
    def meet(a,b):return I(max(a.l,b.l),min(a.h,b.h))
    def __repr__(a):return f'[{a.l/S:.9g},{a.h/S:.9g}]'

def check(Q,s,indices):
    one=I.rat(1); two=I.rat(2); c=I.rat(4,3)
    @lru_cache(None)
    def r(j,tail):
        if j<1:raise ValueError('bad index')
        if tail:
            if j<4:raise ValueError('short tail')
            eps=I.rat(3,4)**(j-4)
            return I(S-eps.h,S+eps.h).meet(I(3*S//4,2*S))
        if j==1:return ((1-s)/(1-Q)).meet(I(S//2,2*S))
        return ((1+s*(1/r(j-1,False)-1))/(1-Q**j)).meet(I(3*S//4,2*S))
    @lru_cache(None)
    def u(k,tail):return I(0,(Q**k).h) if tail else Q**k
    @lru_cache(None)
    def ss(k,kt,t,tt):
        uk=u(k,kt); H=min(t//2,5)
        T=one; total=T
        for h in range(1,H+1):
            T=T*s*s*Q**(2*h-2)*uk/((1-Q**h)*(1-uk*Q**h)*r(t-2*h+1,tt)*r(t-2*h+2,tt))
            total=total+T
        if tt or H<t//2:
            b=c*s*s*uk/((1-Q)*(1-uk*Q))
            rem=b**(H+1)*Q**(H*(H+1))/(1-b*Q**(2*H+2))
            total=total+I(0,rem.h)
        return total
    @lru_cache(None)
    def x(k,kt,t,tt):
        if t==0 and not tt:return I.rat(0)
        if min(k,t)<0:raise ValueError('bad index')
        if k==0 and not kt:
            return (s*ss(1,False,t-1,tt)/((1-Q)*r(t,tt)*ss(0,False,t,tt)))**2
        uk=u(k,kt)
        return Q*(1-uk)/(1-uk*Q)*r(t+1,tt)/r(t,tt)*ss(k-1,kt,t+1,tt)*ss(k+1,kt,t-1,tt)/ss(k,kt,t,tt)**2
    def gx(X,Y,Z):
        if min(X.l,Y.l,Z.l)<0 or max(X.h,Y.h,Z.h)>S:raise ValueError('unit cube')
        def ev(a,b,d):return 1-2*a+a*a*(b+d-b*d)
        return I(ev(I(X.h),I(Y.l),I(Z.l)).l,ev(I(X.l),I(Y.h),I(Z.h)).h)
    fail=[]
    for k,kt,t,tt in indices:
        try:
            ke=k+t-1; et=kt or tt
            try:
                ge=gx(x(ke,et,1,False),x(ke-1,et,2,False),I.rat(0))
                if ge.h<0:continue
            except ValueError:pass
            xs=[]
            for j in range(-2,3):
                k0=k+j if kt else abs(k+j)
                xs.append(x(k0,kt,t+k-k0,tt))
            gs=[gx(xs[j],xs[j-1],xs[j+1]) for j in [1,2,3]]
            X=xs[2]; G=gs[1]
            if X.h>=S or G.l<=0:raise ValueError('not strictly positive lower solid')
            if (I(G.l)**2-X**3*gs[0]*gs[2]).l<=0:raise ValueError('not strictly positive order 4')
        except ValueError:fail.append((k,kt,t,tt))
    return fail

def main():
    indices=[(k,kt,t,tt) for k,kt in [(j,False) for j in range(14)]+[(14,True)]
             for t,tt in [(j,False) for j in range(2,26)]+[(26,True)] if k+t>=4]
    todo=[(I(0,S//2),I(0,S//2),indices,0)]; nodes=leaves=checks=depthmax=0
    while todo:
        Q,s,ix,depth=todo.pop(); nodes+=1; checks+=len(ix); depthmax=max(depth,depthmax)
        bad=check(Q,s,ix)
        if not bad:leaves+=1;continue
        if depth>=30:raise RuntimeError(('unproved',Q,s,bad,depth))
        if Q.h-Q.l>=s.h-s.l:
            m=(Q.h+Q.l)//2; todo.extend([(I(Q.l,m),s,bad,depth+1),(I(m,Q.h),s,bad,depth+1)])
        else:
            m=(s.h+s.l)//2; todo.extend([(Q,I(s.l,m),bad,depth+1),(Q,I(m,s.h),bad,depth+1)])
    print(f'PASS: {len(indices)} index classes; {nodes} boxes, {leaves} terminal boxes, {checks} index-box tests, max depth {depthmax}')
if __name__=='__main__':main()

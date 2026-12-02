#!/usr/bin/env python3
"""Exact parity-ball cover, monotone injection and narrow-strip diagnostics."""
from itertools import product

def periodic(K,w):
    a,r=divmod(w-1,K);a+=1
    if r==0:
        p=2*K;pts=[(K*j,K*(j%2)) for j in range(a)]
    else:
        p=2*(K*(a+1)-r)
        pts=[(K*j,(K*j+2*K*s)%p) for j in range(a) for s in range(a-j)]
        pts += [(K*j+r,(2*K*a-K*j-r+2*K*s)%p) for j in range(a) for s in range(j+1)]
    return p,pts

def cover(K,w):
    p,pts=periodic(K,w);D={}
    for y,x in pts:
        assert (y+x)%2==0
        for z in range(max(0,y-K+1),min(w,y+K)):
            h=K-1-abs(z-y)
            for q in range(x-h,x+h+1,2):
                k=(z,q%p);assert k not in D,(K,w,k)
                D[k]=(y,x+(q%p-q))
    assert len(D)==w*p//2
    for y,x in product(range(w),range(p)):
        assert ((y+x-K+1)%2==0)==((y,x) in D)
    def inject(y,x,s,sign):
        q=x-s+sign*(K-1);j=q%p;z,t=D[y,j]
        v=t+q-j+s
        assert 0<=sign*(v-x)<=2*K-2,(K,w,y,x,s,sign,v)
        assert abs(z-y)+abs(v-sign*(K-1)-x)<=K-1
        return z,v
    tests=0
    for s in (0,1,p//2,p-1):
        for y in range(w):
            for x in range(-p,p,2):
                xx=x+((y+s-x)&1)
                for sign in (-1,1):inject(y,xx,s,sign);tests+=1
        for y,x in pts:
            for sign in (-1,1):assert inject(y,x+s,s,sign)==(y,x+s)
    return tests

def narrow(K,w,n):
    W=w-1
    if W<K:return 1+(n-1)//(2*K-W)
    r=W-K;S=3*K-r
    q,t=divmod(n-1,S)
    return 3*q+1+int(t>=K-r)+int(t>=2*K-r)

def exact(K,w,N):
    M=[[],[]]
    for p in (0,1):
        for x in range(1<<w):
            if any(i%2!=p for i in range(w) if x>>i&1):continue
            if any(x&(x<<d) for d in range(1,2*K)):continue
            M[p].append(x)
    allm=M[0]+M[1];pc={x:x.bit_count() for x in allm};lim=2*K-2
    ban={x:[0]*(lim+1) for x in allm}
    for x in allm:
        for d in range(1,lim+1):
            f=x
            for j in range(1,2*K-d):f|=(x<<j)|(x>>j)
            ban[x][d]=f
    D=[{(0,)*lim:0},{(0,)*lim:0}]
    for n in range(1,N+1):
        for p in (0,1):
            T={};ms=M[(n-1+p)%2]
            for s,v in D[p].items():
                f=0
                for d,x in enumerate(reversed(s),1):f|=ban[x][d]
                ss=s[1:]
                for x in ms:
                    if not x&f:
                        t=ss+(x,) if lim else ();z=v+pc[x]
                        if z>T.get(t,-1):T[t]=z
            D[p]=T
        m=max(max(d.values()) for d in D)
        assert m==narrow(K,w,n),(K,w,n,m,narrow(K,w,n))
    return N

if __name__=='__main__':
    tests=cases=0
    for K in range(1,13):
        for w in range(1,51):tests+=cover(K,w);cases+=1
    print('perfect cover cases',cases,'injection checks',tests)
    cnt=0
    for K in range(1,6):
        for w in range(1,2*K+1):cnt+=exact(K,w,40)
    print('exact narrow rectangles',cnt)

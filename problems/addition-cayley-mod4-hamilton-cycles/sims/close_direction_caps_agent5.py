#!/usr/bin/env python3
"""Exact close-direction cap switches, Agent5."""
from stripe_padding_agent5 import certify

def flips(h,j):
    assert h>=1 and 0<=j<h
    if j==0:return []
    if h>=2*j+2:X=range(j-1,-1,-2)
    elif h>=6*(h-j)-1:X=range(j-1,2*j-h-1,-2)
    else:return None
    return [2*x+e for x in X for e in (0,1)]

def count(h,v,flips):
    r=2*h-1;s=r+2;D=r+s
    flips=set(flips);assert all(0<=t<r and t not in (h-1,h) for t in flips)
    idx={t:D+i for i,t in enumerate(sorted(flips))}
    p=list(range(D+len(flips)))
    def f(x):
        while x!=p[x]:p[x]=p[p[x]];x=p[x]
        return x
    def add(x,y):p[f(x)]=f(y)
    for t in range(D):add(t,(2*v-t)%D)
    for d in (r,s):
        for t in range((d-1)//2):
            u=d-1-t
            if (t in flips)==(u in flips):add(idx.get(t,t),idx.get(u,u))
    for t in flips:
        for u in (t+r,t+s,D-1-t):add(idx[t],idx.get(u,u))
    return len({f(i) for i in range(len(p))})

def word(n,h):
    m=(n-1)//2;D=4*h;assert n%4==1 and m>=2*D
    j=(m%(2*h))//2;F=flips(h,j)
    if F is None:return None
    F=set(F);return ''.join(str((i%2)^((m-i) in F)) for i in range(m+1))

if __name__=='__main__':
    cnt=direct=0
    for h in range(1,201):
        for j in range(h):
            F=flips(h,j)
            if F is None:continue
            assert count(h,2*j,F)==2;cnt+=1
            if h<=40:
                for q in (4,5):
                    m=q*(2*h)+2*j;n=2*m+1
                    w=word(n,h);assert w is not None
                    certify(n,2*h-1,4*h,w);direct+=1
    print('all PASS:',cnt,'compressed cap checks;',direct,'direct primal Hamilton cycles')

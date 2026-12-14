#!/usr/bin/env python3
"""Literal tests of the inherited exterior prefix and parity mask for ANY word."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
from math import factorial, comb
import argparse


def carries(c):
    out=[];q=0
    for a in c:
        q=max(0,q+a-1);out.append(q)
    return out


def compressed(c):
    q=0
    for a in c:
        if a==0 and q==0:return False
        q=max(0,q+a-1)
    return True


@lru_cache(None)
def moves(c):
    n=len(c);q=carries(c)
    s=max((i for i,a in enumerate(c) if a==1),default=-1)
    out=[]
    for j in range(max(s,0),n):
        if not (c[j]==2 or j==s):continue
        b=j
        while b<n and q[b]>0:b+=1
        if b==n:b+=q[-1]-1
        d=b-j
        out.append((d,j,b,c[:j]+(c[j]-1,)+c[j+1:]))
    return out


def histories(c):
    if not any(c):yield (),(),()
    else:
        for d,j,b,c2 in moves(c):
            for w,l,e in histories(c2):yield (d,)+w,(j,)+l,(b,)+e


def ext_path(c,w,e):
    n=len(c);path=[]
    b=n+e-1
    for x in w:
        if b<=n:break
        j=b-x
        possible=[m for m in moves(c) if m[:3]==(x,j,b)]
        if not possible:break
        _,_,_,c=possible[0]
        path.append(j);b-=1
    return tuple(path)


def test(nmax):
    states=nh=nf=classes=multi=ambig=0;maxm=0;badbefore=0
    maxmask=0;example=None
    for n in range(nmax+1):
        for c in product(range(3),repeat=n):
            if not compressed(c):continue
            q=carries(c);e=q[-1] if n else 0;t=c.count(2)
            assert sum(c)-e==n
            inherited=[sum(a==1 and q[j]%2==pi for j,a in enumerate(c)) for pi in range(2)]
            fibers={}
            for w,l,ep in histories(c):
                nh+=1
                if w not in fibers:
                    fibers[w]=[ext_path(c,w,e),[{},{}],[set(),set()]]
                path,group,ms=fibers[w]
                firstint=next((i for i,b in enumerate(ep) if b<=n),len(w))
                assert l[:firstint]==path[:firstint]
                extinherited=[i for i,(j,b) in enumerate(zip(l,ep)) if c[j]==1 and b>n]
                if extinherited:
                    last=extinherited[-1]
                    assert last<firstint
                    before=Counter(l[:last])
                    for j,k in before.items():
                        if c[j]==2:
                            assert k==2
                            assert all(x>2 for x,j0 in zip(w,l) if j==j0)
                            badbefore+=1
                for pi in range(2):
                    I=tuple((i,j) for i,(x,j,b) in enumerate(zip(w,l,ep)) if x%2==pi and c[j]==1 and b>n)
                    m=len(I);V=inherited[pi]-m;O=t+V
                    T=tuple(i for i,(x,b) in enumerate(zip(w,ep)) if x%2!=pi and x>2 and b>n)
                    delta=int(pi==1 and any(x==2 and b==n+1 for x,b in zip(w,ep)))
                    s=len(T)+delta
                    L=e-int(e>0)-s-m;k=O-L
                    assert L==sum(x%2==pi and b>n and c[j]==2 for x,j,b in zip(w,l,ep))
                    assert V<=k and 0<=L<=t
                    z=sum(x==pi for x in w)
                    assert z<=k
                    key=m,T,delta
                    if key not in group[pi]:group[pi][key]=[0,I]
                    rec=group[pi][key];rec[0]+=1
                    assert rec[1]==I
                    ms[pi].add(m)
            states+=1
            for w,(path,group,ms) in fibers.items():
                nf+=1
                J=[sum(x%2==pi and x>2 for x in w) for pi in range(2)]
                for pi in range(2):
                    assert len(ms[pi])<=min(J)+1,(c,w,pi,J,ms[pi])
                    if len(ms[pi])>1:
                        ambig+=1
                        if len(ms[pi])>maxm:
                            maxm=len(ms[pi]);example=(c,w,pi,sorted(ms[pi]))
                    # Prefix through the mth inherited target exterior event is common, even over complement masks.
                    seen={}
                    N=cap=0
                    for (m,T,delta),(count,I) in group[pi].items():
                        classes+=1
                        if m in seen:assert seen[m]==I
                        else:seen[m]=I
                        V=inherited[pi]-m;O=t+V
                        L=e-int(e>0)-len(T)-delta-m;k=O-L;z=sum(x==pi for x in w)
                        bound=comb(O-z,L)*(factorial(k)//factorial(V))
                        assert count<=bound,(c,w,pi,m,T,delta,count,bound)
                        cap+=bound;N+=count
                    assert N<=cap
                    assert len(group[pi])<=(min(J)+1)*2**(J[1-pi]+pi)
                    maxmask=max(maxmask,len(group[pi]))
                    multi+=len(group[pi])>1
    print('PASS states',states,'histories',nh,'word fibers',nf,'mask classes',classes,
          'multi-mask parity fibers',multi,'ambiguous inherited-count parity fibers',ambig,
          'max inherited counts',maxm,'max mask classes',maxmask,
          'long doubled pairs before inherited exterior',badbefore,'example',example)


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('n',nargs='?',type=int,default=7)
    test(parser.parse_args().n)

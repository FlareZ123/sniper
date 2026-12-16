#!/usr/bin/env python3
"""Exact signed-clique / low matching cap counts and threshold diagnostics.
Depends only on phase96.py and triangular96.py (stdlib).
No asymptotic cutoff claimed: finite exceptions are reported explicitly.
"""
from math import factorial, isqrt, floor
from itertools import combinations
from phase96 import (E, split_paths, base_count, meso_cap, meso_key, split_key,
                     fquot, alpha, adjacency, literal_paths)


def decomposition(C):
    h=(isqrt(8*C+1)-1)//2
    return h,C-h*(h+1)//2


def lower_threshold(h,p):
    if p==0: return (7*h+19)//6
    if p==1: return (h+10)//6
    if p==h: return 2+(7*(h+1)+19)//6
    return max(0,(h+10)//6-2*p)


def signed_type(h,p,m):
    # m is the order of the ordinary base, M=m-2 internal anchor labels
    if p==0: return h,0,'clique'
    if p==1: return h,0,'wedge'
    if p==h: return h+1,0,'detached'
    return h,p+1,'P' if m<=(2*h-1)*(p+1)+3 else 'D'


def signed_cap(h,p,m,kind=None):
    g,w,k=signed_type(h,p,m)
    if kind is not None: k=kind
    A=m-g-2
    if k=='clique': return split_paths(g,A)-1
    if k=='wedge':
        return split_paths(g,A)-2*base_count(g-1,A,2)+split_paths(g,A-1)-1
    if k=='detached': k=None
    Z=lambda n: meso_cap(g,w,n,k)+1
    return Z(m)+2*(Z(m-1)-Z(m-2))-1


def signed_key(h,p,m,F,kind=None):
    g,w,k=signed_type(h,p,m)
    if kind is not None:k=kind
    A=m-g-2
    if k=='clique': return split_key(g,A,F)
    if k=='wedge':
        return split_key(g,A,F)-2*split_key(g-1,A,F,-1)+split_key(g,A-1,F)
    if k=='detached':k=None
    Z=lambda n:meso_key(g,w,n,F,k)
    return Z(m)+2*(Z(m-1)-Z(m-2))


def upper_star(C,m):
    M=m-2; K=M-C
    return (K-2)*E(M-1)+6*((K-3)*E(M-2)-(K-4)*E(M-3))


def upper_star_key(C,m,F):
    M=m-2; K=M-C
    return (K-2)*fquot(M-1,F)+6*((K-3)*fquot(M-2,F)-(K-4)*fquot(M-3,F))


def factorial_poly(u,v,k):
    """Sum l! [x^l] x^k(1+x)^u(1+x^2)^v; positive coefficient recurrence."""
    assert min(u,v,k)>=0,(u,v,k)
    deg=u+2*v; qm2=qm1=0; q=1; fac=factorial(k); ans=0
    for j in range(deg+1):
        ans+=q*fac
        if j==deg:break
        fac*=j+k+1
        num=(u-j)*q+(2*v-j+1)*qm1+(u+2*v-j+2)*qm2
        assert num%(j+1)==0
        qm2,qm1,q=qm1,q,num//(j+1)
    return ans


def match_words(C,m):
    return factorial_poly(m-2*C,C-2,2)


def low_cap(C,m):
    d=m-2*C
    assert d>=0
    if d<2: return match_words(C,m)-1
    r=C+1; s=d-2
    base=match_words(r,m)
    if d>=4: positive=2*factorial_poly(s-2,r-2,3)
    elif d==3: positive=2*factorial_poly(0,r-3,4)
    else: positive=2*factorial_poly(0,r-4,5)
    return base+positive-1


def literal_low():
    total=0
    for C in range(3,5):
        for d in range(6):
            m=2*C+d
            if m>13:continue
            if d<2:
                G=adjacency(m,[(2*i,2*i+1) for i in range(C)])
                assert low_cap(C,m)==literal_paths(G,0,2)-1
            else:
                r=C+1; s=d-2
                if d==2 and r<4:continue
                if d>=4:p=(2*r,2*r+1)
                elif d==3:p=(2*r-2,2*r)
                else:p=(2*r-4,2*r-2)
                G=adjacency(m,[(2*i,2*i+1) for i in range(r)])+[0]
                for x in p:G[x]|=1<<m; G[m]|=1<<x
                assert low_cap(C,m)==literal_paths(G,0,2)-1,(C,d)
            total+=1
    print('literal low safe anchors:',total,flush=True)


def literal_signed():
    total=0
    for h in range(2,5):
        for p in range(h+1):
            for m in range(7,14):
                g,w,k=signed_type(h,p,m)
                if m<g+4:continue
                F=list(combinations(range(g+1),2)); G=None
                if k=='clique':
                    G=adjacency(m,F); x,y=0,g+1
                elif k=='wedge':
                    z=g+1; pair=(z,z+1); F.extend([(1,z),(2,z)])
                    x,y=0,z
                elif k=='detached':
                    x,y=0,g+1;pair=(g+2,g+3)
                elif k=='P':
                    if m<g+w+3:continue
                    F.extend((i,g+1+i) for i in range(w))
                    x,y=0,g+2; pair=(g+1+w,g+2+w)
                else:
                    if m<g+2*w+3:continue
                    F.extend((g+1+2*i,g+2+2*i) for i in range(w))
                    x,y=0,g+1;pair=(g+1+2*w,g+2+2*w)
                if G is None:
                    G=adjacency(m,F)+[0]
                    for v in pair:G[v]|=1<<m;G[m]|=1<<v
                val=literal_paths(G,x,y)-1
                assert val==signed_cap(h,p,m),(h,p,m,k,val,signed_cap(h,p,m))
                total+=1
    print('literal signed safe anchors:',total,flush=True)


def literal_upper():
    total=0
    for m in range(7,12):
        M=m-2
        for t in range(4,m):
            C=M-t-1
            # large hub m-1 has t neighbors among m-1 core vertices,
            # small hub m shares three, no edge between hubs.
            G=adjacency(m,[(m-1,i) for i in range(t,m-1)])+[0]
            for i in range(3):G[i]|=1<<m;G[m]|=1<<i
            assert upper_star(C,m)==literal_paths(G,m-1,3)-1,(m,t,C)
            total+=1
    print('literal upper star anchors:',total,flush=True)


def test_lower(lo=8,hi=50,all_p=False):
    total=0; errors=[]
    for h in range(lo,hi+1):
        ps=range(h+1) if all_p else sorted(set([0,1,2,h//12,max(2,h//12-1),min(h-1,h//12+1),h//2,h-1,h]))
        for p in ps:
            C=h*(h+1)//2+p; d0=lower_threshold(h,p)
            ds=sorted(set([0,1,2,3,4,max(0,d0-2),max(0,d0-1),d0,d0+1,d0+2]))
            for d in ds:
                m=2*C+d; v=signed_cap(h,p,m); l=low_cap(C,m)
                sign=(l>v)-(l<v); expected=1 if d<d0 else -1
                if sign!=expected:errors.append((h,p,d,d0,sign))
                total+=1
        if h%5==0: print('lower through h',h,'tests',total,'exceptions',len(errors),flush=True)
    print('lower test total',total,'exceptions',len(errors),'last',errors[-25:],flush=True)
    print('largest exception h',max((e[0] for e in errors),default=0),flush=True)


def test_tails(lo=8,hi=24):
    total=0; errors=[]
    a=alpha()
    for h in range(lo,hi+1):
        for p in sorted(set([0,1,2,h//4,h//2,h-1,h])):
            C=h*(h+1)//2+p;m=floor(C/a)+2
            g,w,k=signed_type(h,p,m);F=m-2-4*g-10
            key=signed_key(h,p,m,F);v=signed_cap(h,p,m)
            K=m+2*g+8;den=factorial(K)
            num=factorial(F)*key*E(K)-(v+1)*den
            assert 2*abs(key)*factorial(F)<factorial(K+1)
            sign=(-1)**(g+int(k=='D'))
            # actual sign certified even if abs tail < 1
            bound=2*abs(key)*factorial(F)
            if sign*num*(K+1)<=bound:errors.append((h,p,k))
            s=upper_star(C,m);d=upper_star_key(C,m,F)-key
            expected=((d>0)-(d<0)) if d else sign
            assert expected==(s>v)-(s<v),(h,p,m,k)
            total+=1
    print('signed tails and upper key checks:',total,'tail exceptions:',errors,flush=True)


def test_large_samples():
    for h in (30,33,39,45,51,60,63,75):
        for p in (0,1,2,h//12,h):
            C=h*(h+1)//2+p;d0=lower_threshold(h,p)
            for d in set([max(0,d0-1),d0]):
                m=2*C+d;v=signed_cap(h,p,m);l=low_cap(C,m)
                assert (l>v)-(l<v)==(1 if d<d0 else -1),(h,p,d,d0)
        print('larger sample passes h',h,flush=True)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--literal',action='store_true');p.add_argument('--lower',nargs=2,type=int);p.add_argument('--all',action='store_true');p.add_argument('--tails',nargs=2,type=int);p.add_argument('--large',action='store_true');a=p.parse_args()
    if a.literal: literal_low();literal_signed();literal_upper()
    if a.lower:test_lower(*a.lower,all_p=a.all)
    if a.tails:test_tails(*a.tails)
    if a.large:test_large_samples()

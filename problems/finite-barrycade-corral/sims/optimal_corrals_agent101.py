#!/usr/bin/env python3
"""Deterministic explicit corrals for every h>=1 and n>=2*h-1.
A101 four affine families, A101 terrace patch, A95 reflected even tiles and
short-tile finite certificates. No randomness or solver dependency.
"""
import argparse


def bipartite(t, j):
    """Graceful on 1..2t; alternates low/high; begins j, ends t+j."""
    bases = {2: {2: [2,3,1,4], 3: [2,6,1,4,3,5]},
             3: {3: [3,4,2,5,1,6], 4: [3,6,4,5,1,8,2,7],
                 5: [3,7,1,10,2,9,4,6,5,8]}}
    assert j in bases and t >= j
    sizes=[]; remaining=t
    while remaining not in bases[j]:
        sizes.append(j); remaining-=j
    sizes.append(remaining)
    g=[]; a=0
    for b in sizes:
        g += [x+a if x<=b else x+2*t-a-2*b for x in bases[j][b]]
        a += b
    assert len(g)==2*t and g[0]==j and g[-1]==t+j
    return g


def outer(q,t,j):
    return [x if x<=t else x+2*q-2*t for x in bipartite(t,j)]


def zig(l,u,r):
    assert r>=1 and u-l>=2*r-1
    return [x for i in range(r) for x in (l+i,u-i)]


def graceful(q):
    """All q>=12, also q=9,10; g starts (q+B,B,q+1)."""
    if q%4==1:
        k=(q-9)//4; assert k>=0
        B=2*k+5
        g=[q+B,B,q+1]+outer(q,2*k+4,2)
        g+=zig(2*k+6,6*k+13,k+1)+[3*k+7]+zig(3*k+8,5*k+12,k+2)
    elif q%4==2:
        k=(q-10)//4; assert k>=0
        B=2*k+6
        g=[q+B,B,q+1]+outer(q,2*k+3,2)
        g += [2*k+5,6*k+17,2*k+4,6*k+15]
        g += zig(2*k+7,6*k+14,k+1)+[3*k+8]+zig(3*k+9,5*k+13,k+2)
    elif q%4==0:
        k=(q-12)//4; assert k>=0
        B=2*k+6
        g=[q+B,B,q+1]+outer(q,2*k+4,3)
        g += [2*k+7,6*k+20,2*k+5,6*k+19]
        g += zig(2*k+8,6*k+17,k+1)+[3*k+9]+zig(3*k+10,5*k+16,k+3)
    else:
        k=(q-15)//4; assert k>=0
        B=2*k+9
        g=[q+B,B,q+1]+outer(q,2*k+4,3)
        g += [2*k+7,6*k+23]+zig(2*k+5,6*k+26,2)+[2*k+8,6*k+22]
        g += zig(2*k+10,6*k+21,k+2)+[3*k+12]+zig(3*k+13,5*k+19,k+3)
    assert 1<B<q and g[:3]==[q+B,B,q+1]
    assert sorted(g)==list(range(1,2*q+1))
    assert sorted(abs(x-y) for x,y in zip(g,g[1:]))==list(range(1,2*q))
    return g


def odd_terrace(h):
    q=(h-1)//2; n=4*q+1; W=h*n
    g=graceful(q);p=q+1-g[1]
    assert 1<=p<q
    T=g+[x+2*q for x in reversed(g)]
    v=[-q,-p-q,-p,-p-2*q,-p-3*q]
    i=T.index(v[0]%n);T=T[i:]+T[:i]
    assert T[:5]==[x%n for x in v]
    widths=[(y-x)%n for x,y in zip(T,T[1:]+T[:1])]
    assert sorted(widths)==list(range(1,n))
    A,B,C,D,N=n-p,q,n-2*q,n-q,n
    pair=[[A,N,B,C,D],[B,N,A,C,D]]
    triple=[[A,N,D,B,C],[B,A,N,C,D],[B,N,A,C,D]]
    rows=triple+pair*((h-3)//2)
    return [((-q+k*n)%W,r+widths[4:]) for k,r in enumerate(rows)]


ATOMS={'a':(0,),'b':(1,0),'c':(1,2,0),'d':(2,0,1),
       'e':(2,1,0),'f':(1,3,0,2)}
SMALL={7:'ddae',9:'daeace',11:'bceacce',13:'aedaceaeae',
       15:'acedbeaedae',17:'beaeaebeaface',23:'beafacfaeacfbeace'}


def small_tile(h):
    n=2*h-1;L=n-2;B=[0,1]+list(range(2,L,2))
    if h==5:f=[5,3,8,11,13,9,7]
    else:
        r=[]
        for a in SMALL[h]:
            k=len(r);r.extend(k+x for x in ATOMS[a])
        f=[L+1]+[2*x+3 for x in r]
    I=sorted(set(range(L))-set(B))
    assert len(f)==L and sorted(f)==sorted(I+[L+s for s in B])
    assert sorted(y-x for x,y in enumerate(f))==sorted(set(range(1,n+1))-{3,L})
    x=0;seen=set()
    while x not in seen:seen.add(x);x=f[x]%L
    assert x==0 and len(seen)==L
    paths={};pi={}
    for s in B:
        x=s;path=[]
        while x<L:
            y=f[x];assert y>x;path.append(y-x);x=y
        assert x-L in B;paths[s]=path;pi[s]=x-L
    out=[]
    for s in B:
        x=s;r=[]
        for _ in range(h):r+=paths[x];x=pi[x]
        assert x==s
        r+=([L,3] if s==1 else [3,L])
        out.append((s,r))
    return out


def even_tile(h):
    n=2*h-1;m=h//2
    if h==2:A=[[3],[1,2]]
    else:
        A=[]
        for s in range(h):
            if s==0:r=[h,2*h-2]
            elif s<m:
                a=2*s-1;r=[2*h-2-a,a]
            elif s==m:r=[n]
            elif s==m+1:r=[h-2,h-1]
            else:
                a=2*(h-s);r=[a,2*h-2-a]
            A.append(r)
    pi=[s+sum(r)-n for s,r in enumerate(A)]
    assert sorted(pi)==list(range(h))
    R=lambda s:h-1-s
    B=[None]*h
    for s,r in enumerate(A):B[R(pi[s])]=r[::-1]
    out=[]
    for s in range(h):
        x=s;r=[]
        for _ in range(m):
            r+=A[x];x+=sum(A[x])-n
            r+=B[x];x+=sum(B[x])-n
        assert x==s;out.append((s,r))
    return out


def above_optimal(h,n):
    """A101 short rotation, then mono fences; n>=2h."""
    L=2*h+2;P=[]
    for j in range(1,h):
        a=2*j if j<(h+1)//2 else 2*j+1
        P.append([2*h-a+1,a+1])
    P.append([h+1,1])
    return [(s,[x for i in range(h) for x in P[(s+i)%h]]+list(range(2*h+1,n+1))) for s in range(h)]


def construct(h,n):
    assert h>=1 and n>=2*h-1
    if h==1:return [(0,list(range(1,n+1)))]
    if n>=2*h:return above_optimal(h,n)
    if h%2==0:return even_tile(h)
    if h==3:return [(0,[1,2,3,4,5]),(8,[1,2,3,5,4]),(12,[1,4,3,2,5])]
    if h==5 or h in SMALL:return small_tile(h)
    return odd_terrace(h)


def verify(h,n,rows):
    assert len(rows)==h;W=n*(n+1)//2
    seen=bytearray(W);count=0
    for s,r in rows:
        assert sorted(r)==list(range(1,n+1));x=s
        for d in r:
            assert not seen[x%W],(h,n,s,x%W)
            seen[x%W]=1;count+=1;x+=d
        assert x==s+W
    assert count==h*n
    if n==2*h-1:assert all(seen)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--stop',type=int,default=300)
    p.add_argument('--graceful-stop',type=int,default=2000)
    a=p.parse_args()
    for q in range(9,a.graceful_stop+1):
        if q!=11:graceful(q)
    count=0
    for h in range(1,a.stop+1):
        for n in (2*h-1,2*h,2*h+3):
            verify(h,n,construct(h,n));count+=1
    print('PASS',count,'literal corrals; affine graceful permutations through',a.graceful_stop)

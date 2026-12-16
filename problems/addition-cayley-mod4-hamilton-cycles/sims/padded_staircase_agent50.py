#!/usr/bin/env python3
"""Check padded staircase switch theorem against layered graph and actual edges."""
from math import gcd
from random import Random
from staircase_agent50 import DSU, rows

def word(r,h,q,T): return [T,T+r]*(q+1)+[T+i*r for i in range(2,h)]

def macro(r,s,m,Ts):
    D=r+s;k=len(Ts);X=(m+k*r)%D;ds=DSU(D*(k+1))
    for x in range(D):ds.join(x,-x%D)
    for j,T in enumerate(Ts,1):
        for x in range(D):
            z=(x-T)%D
            if z>=r:ds.join((j-1)*D+x,j*D+x)
            if z>=D-r:ds.join((j-1)*D+x,j*D+(x+2*r)%D)
    for a in (r,s):
        for t in range(a):ds.join(k*D+(X-t)%D,k*D+(X-a+1+t)%D)
    return ds.c-1

def physical(r,s,Ts):
    D=r+s; prev=0;cuts=[]
    for j,T in enumerate(Ts):
        prev+=D+((T-j*r-prev)%D);cuts.append(prev)
    return cuts

def primal(r,s,m,Ts):
    D=r+s;n=2*m+1;cuts=physical(r,s,Ts)
    assert cuts[0]>=D and m+1-cuts[-1]>=D
    assert all(v-u>=D for u,v in zip(cuts,cuts[1:]))
    cutset=set(cuts);color=[];p=0
    for i in range(m+1):
        if i in cutset:p^=1
        color.append((i+p)%2)
    center=s*pow(2,-1,n)%n
    def fold(x):
        x%=n;return min(x,n-x)
    ds=DSU(n); degree=[0]*n
    for a in (0,r,D):
        for v in range(n):
            w=(a-v)%n
            if w<=v:continue
            def face(x):
                z=x if a==0 else (-x if a==r else x-r)
                return fold(z-center)
            if color[face(v)]!=color[face(w)]:
                degree[v]+=1;degree[w]+=1;ds.join(v,w)
    assert degree==[2]*n
    return ds.c

def jacobsthal(n):
    good=[i for i in range(n) if gcd(i,n)==1]
    return max(b-a for a,b in zip(good,good[1:]+[good[0]+n]))

def choose(r,s,m):
    D=r+s;d=s-r;J=jacobsthal(d//2)
    assert gcd(r,s)==1 and (J+1)*r<=d
    h=next(h for h in range(2,J+2) if gcd(d,(2*h+1)*r+1)==2)
    q=(-m//2*pow(r,-1,D//2))%(D//2)
    return h,q,word(r,h,q,1)

def main():
    R=Random(5012685);M=P=H=0
    for _ in range(10000):
        r=R.randrange(1,40,2);s=R.randrange(3*r,250,2);D=r+s;d=s-r
        h=R.randrange(2,min(D//r-2,12)+1);q=R.randrange(0,10)
        T,M0,a=R.choice(rows(r,s,h));m=(M0-2*q*r)%D;Ts=word(r,h,q,T)
        expected=gcd(d,a)//2
        assert macro(r,s,m,Ts)==expected,(r,s,h,q,T,m,a)
        M+=1
        if R.randrange(8)==0 and gcd(r,s)==1:
            need=physical(r,s,Ts)[-1]+D-1;m+=max(0,(need-m+D-1)//D)*D
            assert primal(r,s,m,Ts)==expected
            P+=1;H+=expected==1
    U=0
    for _ in range(500):
        r=R.randrange(1,20,2);s=R.randrange(3*r,150,2);D=r+s;d=s-r
        if gcd(r,s)!=1 or (jacobsthal(d//2)+1)*r>d:continue
        m=R.randrange(0,D,2);h,q,Ts=choose(r,s,m)
        need=physical(r,s,Ts)[-1]+D-1;m+=max(0,(need-m+D-1)//D)*D
        assert primal(r,s,m,Ts)==1
        U+=1
    print(f'{M} padded macro identities; {P} primal checks ({H} Hamilton); {U} arbitrary-phase Hamilton constructions: PASS')
if __name__=='__main__':main()

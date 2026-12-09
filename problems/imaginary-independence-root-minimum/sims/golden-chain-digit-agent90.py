#!/usr/bin/env python3
"""Exact bounded-order chain-graph search for x^4+3*x^2+1."""
import argparse, time, math

def mul_y(r):
    a,b,c,d=r
    return (-5*d,a+10*d,b-9*d,c+4*d)

def div_y_after_digit(r,c):
    a,b,d,e=r
    assert (c-a)%5==0
    k=(c-a)//5
    return (b-10*k,d+9*k,e-4*k,k)

ZERO=(0,0,0,0)
INV=(-4,6,-3,1)

def min_order(m,t,j):
    return m+t+max(0,m-j,m-t)

def search_t(t,L,target):
    nodes=0;failures=0;witness=None;path=[]
    def rec(h,r,m,j):
        nonlocal nodes,failures,witness
        nodes+=1
        if min_order(m,t,j)>L:return False
        if r==ZERO:
            if m and path and path[0]>0:
                witness=(m,t,j,path[:]);return True
            return False
        if h>=L:return False
        base=r[0]%5
        if (h==0 or h>=t) and base==0:base=5
        cap=min(L//2,L-t)-m
        for c in range(base,cap+1,5):
            jj=j+int(j==h and c>0)
            if min_order(m+c,t,jj)>L:break
            nr=div_y_after_digit(r,c)
            path.append(c)
            if rec(h+1,nr,m+c,jj):return True
            path.pop()
        failures+=1
        return False
    rec(0,target,0,0)
    return witness,nodes,failures

def run(L):
    target=INV;total=0;st=time.monotonic()
    for t in range(1,L):
        target=mul_y(target)
        w,n,f=search_t(t,L,target);total+=n
        if w:
            print('FOUND limit',L,'t',t,'witness',w,'nodes',total,'seconds',round(time.monotonic()-st,3),flush=True)
            return w,total
    print('EXCLUDED',L,'nodes',total,'seconds',round(time.monotonic()-st,3),flush=True)
    return None,total

def verify_explicit():
    m,n=60,68
    deg=[4,5,6,8,9,10,11,12,13,14,15,16,17,18,20,24,25,26,27,28,
         29,30,31,32,33,35,36,37,38,39,40,41,42,43,44,45,46,47,49,50,
         51,52,53,54,55,56,57,58,59,60,61,62,64,65,66,67,68,68,68,68]
    assert len(deg)==m and deg==sorted(deg) and 0<deg[0]<=deg[-1]==n
    heights=[i+n-d for i,d in enumerate(deg)]
    assert [heights.count(h) for h in range(56,65)]==[5,15,14,11,0,0,1,11,3]
    assert min(heights)==56 and max(heights)==64
    C=[0]*(m+n+1)
    for k in range(n+1):C[k]+=math.comb(n,k)
    for e in heights:
        for k in range(e+1):C[k+1]+=math.comb(e,k)
    while C[-1]==0:C.pop()
    r=C[:]
    for k in range(len(r)-1,3,-1):
        a=r[k];r[k]=0;r[k-2]-=3*a;r[k-4]-=a
    assert not any(r)
    print('EXPLICIT WITNESS',m+n,'independence degree',len(C)-1,'zero exact remainder')

def main():
    p=argparse.ArgumentParser();p.add_argument('lo',type=int);p.add_argument('hi',nargs='?',type=int);a=p.parse_args()
    for L in range(a.lo,(a.hi or a.lo)+1):
        w,n=run(L)
        if w:break
    verify_explicit()
if __name__=='__main__':main()

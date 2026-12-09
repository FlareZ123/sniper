#!/usr/bin/env python3
"""Exact finite part of the 2K2 four-star residue theorem.
All arithmetic is integral. Coefficient lists are ascending.
The three-core theorem guarantees q has three real roots; the proof
guarantees simple roots and no common root with A in this parameter range.
For R = A*S mod q, the trace moment matrix is V diag(R(roots)) V^T.
Thus its seven principal minors test exactly whether every residue is
nonnegative, not merely a floating-point root approximation.
"""
from itertools import product

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    return c

def scale(a,c):return [v*c for v in a]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]+=u*v
    return c

def rem(a,q):
    a=a[:]
    for i in range(len(a)-1,2,-1):
        u=a[i]
        for j in range(3):a[i-3+j]-=u*q[j]
    return (a+[0]*3)[:3]

def traces(q):
    c,b,a,_=q;s=[3,-a,a*a-2*b]
    for k in range(3,7):s.append(-a*s[k-1]-b*s[k-2]-c*s[k-3])
    return s

def psd(q,R,ts=None):
    if ts is None:ts=traces(q)
    u,v,w=R;m=[u*ts[i]+v*ts[i+1]+w*ts[i+2] for i in range(5)]
    a,b,c,d,e=m
    return min(a,c,e,a*c-b*b,a*e-c*c,c*e-d*d,
               a*(c*e-d*d)-b*(b*e-c*d)+c*(b*d-c*c))>=0

def calc(da,db,dc,t,s,w):
    a=[-da,1];b=[-db,1];c=[-dc,1]
    A=add(mul(b,c),[0,-1])
    B=add(mul(a,c),[-s]);C=add(mul(a,b),[-t])
    q=add(mul(a,A),add(scale(c,-t),add(scale(b,-s),[-w])))
    h=[add(B,c),add(C,b),add(add(B,C),add(add(a,b),add(c,[3])))]
    base=rem(mul(A,mul([0,1],A)),q)
    v=[rem(mul(A,f),q) for f in h]
    return q,base,v,traces(q)

def main():
    checked=0;bad=set();param=0
    for da in (2,3):
        for db in range(1,32):
            for dc in range(db,32):
                for t in range(1,min(da,db)+1):
                    for s in range(1,min(da,dc)+1):
                        for w in range(max(0,t+s-da),min(t,s)+1):
                            if t==s==w==1:continue # direct formula
                            param+=1
                            q,base,v,ts=calc(da,db,dc,t,s,w)
                            for i,j,k in product([0,t-w],[0,s-w],[0,w]):
                                R=[base[a]+i*v[0][a]+j*v[1][a]+k*v[2][a]
                                   for a in range(3)]
                                checked+=1
                                if not psd(q,R,ts):
                                    bad.add((da,db,dc,t,s,w,i,j,k,tuple(q),tuple(R)))
    expected={
        (2,1,2,1,1,0,0,1,0,(-1,8,-6,1),(0,-1,3)),
        (2,1,2,1,2,1,0,1,0,(-1,7,-6,1),(1,-8,8))
    }
    print('parameter tuples',param,'corners',checked,'distinct failures',len(bad))
    print(*sorted(bad),sep='\n')
    assert param==7529 and checked==60232 and bad==expected
    print('PASS: exactly the two stated exceptional corners')

if __name__=='__main__':main()

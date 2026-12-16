#!/usr/bin/env python3
"""Unique prime-binary opposite-tie suffix path and center mass diagnostic."""
from math import gcd
from unequal_fork74 import poly_value

def mul(x,y,mask):
    z=0
    if x.bit_count()<y.bit_count():x,y=y,x
    while y:
        bit=y&-y;z^=x<<(bit.bit_length()-1);y^=bit
    return z&mask

def candidates(a,b,d,N):
    h=a+d;s=a+b;v=b+d
    K=N+d+s+1;mask=(1<<(K+h+1))-1
    P=1;Pb=1;S=[]
    for j in range(N+1):
        A=mul((1^P)>>h,Pb,mask)
        A=A^(A<<(s+h));B=P^(P<<s);R=A^B
        if R>>j&1:
            if S:
                U=S[-1];c=j-U-h-s
                if c>0:
                    M=j+d+s
                    assert M==2*d+3*a+2*b+c+U
                    R2=R^(A<<(M-b))^(B<<j)
                    yield S[:],c,M, bool(R2&((1<<M)-1))
            S.append(j);P=(P^(P<<(h+j)))&mask;Pb=(Pb^(Pb<<(v+j)))&mask

def main():
    totals=0;bad=[];long=0
    for a in range(1,9):
        for b in range(1,9):
            if a==b:continue
            for d in range(1,9):
                if gcd(gcd(a,b),d)>1:continue
                for S,c,M,rejected in candidates(a,b,d,600):
                    totals+=1
                    if len(S)%2:long+=1
                    if not rejected:
                        ws=[S[i]-S[i-1] for i in range(len(S)-1,0,-1)]+[d]
                        val=poly_value([d+a+b,a],[a,b],c,ws,2,2,1)
                        bad.append((a,b,d,c,M,S,val))
    print('candidate centers:',totals,'odd path:',long,'low coefficient survivors:',len(bad))
    for b in bad[:12]:print(b)

if __name__=='__main__':main()

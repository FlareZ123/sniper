#!/usr/bin/env python3
"""Independent exact diagnostics for A34's ordered Kemeny clique thresholds.
The universal polynomial identities and positivity are in the Lean artifact;
this bounded test is not used as a proof of the unbounded theorem.
"""
import argparse
from fractions import Fraction

def score(k,n):
    q=k*(k-1)+2*(n-k); b=n-k
    return (12*(b-1)*q*q+(18-24*b*b)*q+4*b*(4*b*b-1)+12*(k-1)**3,6*q*q)

def F(k,t):
    return (16*t**4+32*(k*k+1)*t**3+4*(3*k**4-3*k**3+6*k*k+9*k-7)*t*t
            -4*(3*k**5+5*k*k+8)*t-3*k*(k**4+3)*(k*k+k+2))

def argmax(n):
    if n==2:return [1]
    lo,hi=2,n-1
    while lo<hi:
        k=(lo+hi)//2
        if F(k,n-k-1)>=0:lo=k+1
        else:hi=k
    if lo>2 and F(lo-1,n-lo)==0:return [lo-1,lo]
    return [lo]

def integer_threshold(k):
    lo,hi=1,k*k
    assert F(k,0)<0<F(k,hi)
    while lo<hi:
        t=(lo+hi)//2
        if F(k,t)>=0:hi=t
        else:lo=t+1
    assert F(k,lo-1)<0<=F(k,lo)
    return k+1+lo,F(k,lo)==0

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=1500);ap.add_argument('--max-k',type=int,default=10000);a=ap.parse_args()
    count=0;ties=[]
    for n in range(3,a.max_n+1):
        prev=None;best=None;choices=[];past_nonpositive=False
        for k in range(2,n):
            v=score(k,n)
            if prev is not None:
                diff=v[0]*prev[1]-prev[0]*v[1]
                # score denominators are 6*q^2, so the exact identity is 24*(k-2)*F(k-1,n-k)
                assert diff==24*(k-2)*F(k-1,n-k),(n,k,diff)
                if past_nonpositive:assert diff<0,(n,k,diff)
                past_nonpositive|=diff<=0
                count+=1
            if best is None or v[0]*best[1]>best[0]*v[1]:best=v;choices=[k]
            elif v[0]*best[1]==best[0]*v[1]:choices.append(k)
            prev=v
        assert choices==argmax(n),(n,choices,argmax(n))
    print('PASS exact adjacent differences:',count,'; all maximizing sizes through n=',a.max_n)
    last=0
    for k in range(2,a.max_k+1):
        n,tie=integer_threshold(k)
        assert n>last,(k,n,last)
        if tie:ties.append((k,n))
        last=n
    print('PASS ordered integer thresholds through k=',a.max_k,'; integer ties observed:',ties)
    print('PASS exact small values:',[(n,argmax(n),str(Fraction(*score(argmax(n)[0],n)))) for n in range(2,13)])

if __name__=='__main__':main()

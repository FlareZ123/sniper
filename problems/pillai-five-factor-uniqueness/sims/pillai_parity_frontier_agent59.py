#!/usr/bin/env python3
"""Exact compatibility minima by parity and uncapped three-/four-prefix quotient sieve.
Standard library only.  The lists are necessary relaxations, not existence claims.
"""
from fractions import Fraction
from math import gcd,isqrt,prod
from functools import lru_cache
import argparse

@lru_cache(maxsize=200000)
def prime(p):
    if p<2:return False
    if p==2:return True
    if p%2==0:return False
    return all(p%d for d in range(3,isqrt(p)+1,2))

def nextp(p):
    p+=1
    while not prime(p):p+=1
    return p

def firstp(low):return nextp(low-1)
def comp(A,B,c,p):return B%p!=0 and gcd(A*c,2*p-1)==1

def first_minima(A,B,c,r,low):
    m=[];p=low-1
    while len(m)<r:
        p=nextp(p)
        if comp(A,B,c,p):m.append(p)
    return m

def optimize(k,prefix,low,c=1,objective='ratio'):
    """Minimum over actual pairwise-compatible k-tuples extending prefix.
    Only coordinatewise lower bounds are used for pruning; greedy is an incumbent.
    """
    prefix=tuple(prefix);A=prod(prefix);B=prod(2*p-1 for p in prefix)
    assert gcd(A*c,B)==1
    assert len(prefix)<=k and (not prefix or low>prefix[-1])
    def val(A,B):return A if objective=='product' else Fraction(B,A)
    ga,gb=A,B;greedy=list(prefix);p=low-1
    while len(greedy)<k:
        p=nextp(p)
        if comp(ga,gb,c,p):
            greedy.append(p);ga*=p;gb*=2*p-1
    best=val(ga,gb);bt=tuple(greedy);nodes=0
    def dfs(P,A,B,low):
        nonlocal best,bt,nodes
        nodes+=1;r=k-len(P)
        if r==0:
            v=val(A,B)
            if v<best:best=v;bt=P
            return
        p=low-1
        while True:
            p=nextp(p)
            if val(A*p**r,B*(2*p-1)**r)>=best:break
            if not comp(A,B,c,p):continue
            m=first_minima(A,B,c,r,p)
            if val(A*prod(m),B*prod(2*x-1 for x in m))>=best:break
            dfs(P+(p,),A*p,B*(2*p-1),p+1)
    dfs(prefix,A,B,low)
    return best,bt,nodes

def c_lower(r,step,res):
    # smallest integer congruent to res mod step and strictly greater than r
    a=r.numerator//r.denominator+1
    return a+(res-a)%step

def minima_table(k0,k1):
    for k in range(k0,k1+1):
        for label,prefix,low,step,res in [('even',(2,),3,2,0),('odd',(),3,8,2),('odd-no3',(),5,8,2),('odd-with3',(3,),4,8,2)]:
            pr,pt,pn=optimize(k,prefix,low,objective='product')
            rr,rt,rn=optimize(k,prefix,low,objective='ratio')
            print('MIN',k,label,'product',pr,'tuple',','.join(map(str,pt)),'ratio',rr,'tuple',','.join(map(str,rt)),'quotient>=',c_lower(rr,step,res),'nodes',pn,rn,flush=True)

def prefixes(k,c,depth,parity):
    out=[];nodes=0;mincuts=0;crtcut=0
    def dfs(P,A,B):
        nonlocal nodes,mincuts,crtcut
        nodes+=1;r=k-len(P);D=2**r*B-c*A
        if D<=0 or gcd(c*A,B)!=1:return
        low=max(P[-1]+1 if P else 2,2**(r-1)*B//D+1)
        high=(r*2**(r-1)*B-1)//D
        if low>high:return
        if len(P)==depth:
            m=first_minima(A,B,c,r,low)
            if m[0]>high:return
            if B*prod(2*x-1 for x in m)>=c*A*prod(m):return
            # Exact compatible ratio optimum conditional on this minimum next prime.
            v,_,_=optimize(k,P,low,c)
            if v>=c:mincuts+=1;return
            # If available, use the extremal suffix-product cap and fixed-c transform CRT.
            M=prod(m[:-1]);R=prod(2*x-1 for x in m[:-1]);den=2*B*R-c*A*M
            if den>0:
                Qlo=prod(m);Qhi=M*(B*R-1)//den
                if Qhi<Qlo:crtcut+=1;return
                Tlo=max(prod(2*x-1 for x in m),(c*A*Qlo-1+B-1)//B)
                Thi=(c*A*Qhi-1)//B
                z=(-pow(B,-1,c*A))%(c*A)
                mod=c*A//gcd(c*A,4)*4
                zs=[t for t in range(z,mod,c*A) if t%4==1]
                if not zs or Tlo>Thi:crtcut+=1;return
                assert len(zs)==1
                t=zs[0]+max(0,(Tlo-zs[0]+mod-1)//mod)*mod
                if t>Thi:crtcut+=1;return
            out.append((P,low,high));return
        p=low-1
        while True:
            p=nextp(p)
            if p>high:break
            if not P:
                if parity=='odd' and p==2:continue
                if parity=='even' and p!=2:break
                if p!=2 and c%8!=2:continue
                if c%3==0 and p!=3:continue
                if p==2 and c>=3*2**(k-2):continue
            if not comp(A,B,c,p):continue
            if B*(2*p-1)**r>=c*A*p**r:break
            dfs(P+(p,),A*p,B*(2*p-1))
    dfs((),1,1)
    return out,nodes,mincuts,crtcut

def main():
    ap=argparse.ArgumentParser();sub=ap.add_subparsers(dest='mode',required=True)
    m=sub.add_parser('minima');m.add_argument('lo',type=int);m.add_argument('hi',type=int)
    p=sub.add_parser('prefix');p.add_argument('k',type=int);p.add_argument('c',type=int,nargs='+');p.add_argument('--depth',type=int,default=3);p.add_argument('--parity',choices=['any','odd','even'],default='any');p.add_argument('--list',action='store_true')
    a=ap.parse_args()
    if a.mode=='minima':minima_table(a.lo,a.hi);return
    assert 2<=a.depth<=a.k-2
    for c in a.c:
        v,n,mc,cc=prefixes(a.k,c,a.depth,a.parity)
        print('PREFIX',a.k,c,a.depth,a.parity,'count',len(v),'nodes',n,'mincuts',mc,'crtcut',cc,flush=True)
        if a.list:
            for P,l,h in v:print(' ',','.join(map(str,P)),l,h)
        else:
            from collections import Counter
            print(' first primes',sorted(Counter(P[0] for P,_,_ in v).items()),flush=True)
if __name__=='__main__':main()

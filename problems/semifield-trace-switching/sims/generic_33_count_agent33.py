#!/usr/bin/env python3
"""Exact generic 3+3 enumeration via base-field quintic-factor test."""
from generic_triple_count_agent33 import Field
from itertools import product
import argparse

def count_lambda(F,lam):
    q=F.q;add,mul,neg=F.add,F.mul,F.neg
    D=[1,0,lam];D2=F.polymul(D,D)
    C=0;total=0
    for p0,p1 in [(1,u) for u in range(q)]+[(0,1)]:
        P=F.trim([p0,p1])
        if len(F.gcd(P,D))!=1:continue
        H0=F.polymul([0,0,1],F.polymul(P,[p1,neg[mul[lam][p0]]]))
        for a,b,c in product(range(q),repeat=3):
            total+=1
            H=F.sub(F.polymul(F.trim([c,a,b]),D2),H0)
            if len(H)==6:
                good=len(F.gcd(H,F.sub(F.powmod([0,1],q*q,H),[0,1])))==1
            elif len(H)==7:good=F.degree5_factor(H)
            else:good=False
            C+=good
    return C,total

def cyclicmul(a,b):
    p=len(a);c=[0]*p
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[(i+j)%p]+=x*y
    return c

def moments(F):
    q,p=F.q,F.p;add,mul=F.add,F.mul
    def power(x,n):
        r=1
        while n:
            if n&1:r=mul[r][x]
            x=mul[x][x];n//=2
        return r
    def tr(x):
        t=0
        for _ in range(F.n):t=add[t][x];x=power(x,p)
        assert 0<=t<p
        return t
    sums={2:[0]*p,4:[0]*p,6:[0]*p}
    for k in range(1,q):
        K=[0]*p
        for x in range(1,q):K[tr(add[x][mul[k][F.inv[x]]])]+=1
        K2=cyclicmul(K,K);K4=cyclicmul(K2,K2);K6=cyclicmul(K4,K2)
        for n,v in [(2,K2),(4,K4),(6,K6)]:
            sums[n]=[a+b for a,b in zip(sums[n],v)]
    ret={}
    for n,v in sums.items():
        assert len(set(v[1:]))==1
        ret[n]=v[0]-v[1]
    return ret

def verify(q):
    F=Field(q)
    if F.p==2:
        C,total=count_lambda(F,1);actual=5*C;pred=q*q*(q*q-(-1)**F.n)
        assert actual==pred,(q,C,actual,pred)
        print(q,'even C',C,'G33',actual,'global/N',actual//2,'cases',total,'PASS',flush=True)
    else:
        squares={F.mul[x][x] for x in range(1,q)}
        split=F.neg[1];nonsplit=next(x for x in range(1,q) if F.neg[x] not in squares)
        C1,total1=count_lambda(F,split);C2,total2=count_lambda(F,nonsplit)
        assert (5*(C1+C2))%2==0
        actual=5*(C1+C2)//2
        M=moments(F);s=1 if F.neg[1] in squares else -1;h=int(F.p==3)
        S6=M[6]-5*q*M[4]+6*q*q*M[2]-q**3*(q-1)
        assert M[2]==q*q-q-1
        assert (S6+1)%q==0
        pred=q**4+q+(S6+1)//q-h*(q*q+q-s)
        assert actual==pred,(q,C1,C2,actual,pred,M,S6)
        print(q,'odd C split/ns',C1,C2,'M2,4,6',M,'S6',S6,'G33',actual,'global/N',actual//2,'cases',total1+total2,'PASS',flush=True)
    assert actual%2==0

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('q',type=int,nargs='+');args=p.parse_args()
    for q in args.q:verify(q)

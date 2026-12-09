#!/usr/bin/env python3
"""Exhaustive all-s exact order certificate (Agent42); Python stdlib only."""
from fractions import Fraction as F
from math import lcm
from collections import Counter
import random

def templates(p,a):
    budget=F(a+5-4*p,15)
    g=lambda d:F((d-4)*(d-5),15*(d+1))
    h=lambda d:F((d-1)*(d-2),3*(d+1))
    top=[(d,g(d)) for d in (2,3) if g(d)<=budget]
    d=6
    while g(d)<=budget:
        top.append((d,g(d)));d+=1
    tail=[];d=3
    while h(d)<=budget:
        tail.append((d,h(d)));d+=1
    assert all(d<=5 for d,_ in tail)
    scale=lcm(15,*[v.denominator for _,v in top+tail])
    B=int(budget*scale)
    tt=sorted([(0,d,int(v*scale)) for d,v in top]+[(1,d,int(v*scale)) for d,v in tail],key=lambda z:-z[2])
    def rec(i,left,V,T,dev,ct):
        if i==len(tt):
            yield V,T,dev,ct;return
        side,d,c=tt[i]
        for x in range(left//c+1):
            if side==0:
                yield from rec(i+1,left-x*c,V+((d,x),) if x else V,T,dev+x*(d-5),ct+x)
            else:
                yield from rec(i+1,left-x*c,V,T+((d,x),) if x else T,dev,ct)
    for b in range(B//(4*scale//15)+1):
        for V,T,dev,ct in rec(0,B-b*(4*scale//15),(),(),0,0):
            h4=dev-(a+p+b)
            if h4<0:continue
            A=h4+ct
            B2=2+p+b+sum((d-1)*x for d,x in T)
            max_tail=max([2]+[d for d,x in T])
            fixed_top=[d for d,x in V]+([4] if h4 else [])
            if fixed_top and min(fixed_top)<max_tail:continue
            J=sum((d-2)*x for d,x in T)
            yield V,T,h4,A,B2,J

def histogram(s,p,a,tem):
    V,T,h4,A,B2,J=tem
    assert s>=max(6+p,A,B2,2*J+4)
    D=max([5]+[d for d,x in V]+[d for d,x in T])
    h=[0]*(D+1)
    h[4]=h4;h[5]=s-A;h[2]=s-B2
    for d,x in V+T:h[d]+=x
    h[1]=2+sum((d-2)*h[d] for d in range(3,D+1))
    assert sum(h)==5*s+a
    assert sum(d*x for d,x in enumerate(h))==2*(sum(h)-1)
    return h

def hh_hist(h):
    h=h.copy()
    K=0;stable=True
    for d in range(len(h)-1,2,-1):
        q,r=divmod(h[d],d+1)
        K+=q;h[d]=r;h[d-1]+=d*q
        if not r:continue
        need=d+1-r
        h[d]=0;K+=1
        add=[]
        for j in range(d-1,1,-1):
            x=min(need,h[j])
            if x:
                if (d>5 and j<5) or (d<=5 and j!=d-1):stable=False
                h[j]-=x;add.append((j-1,x));need-=x
            if not need:break
        if need:return K,False
        for j,x in add:h[j]+=x
        h[d-1]+=r-1
    return K+h[2]//3+1,stable

def hh_literal(ds):
    d=sorted(ds,reverse=True);k=0
    while True:
        k+=1
        a=d.pop(0)
        assert a<=len(d)
        for i in range(a):d[i]-=1
        if min(d)==0:return k
        d.sort(reverse=True)

def certify(p,a,residues,only_s=None):
    counts=[0,0,0,0]
    for tem in templates(p,a):
        counts[0]+=1
        V,T,h4,A,B,J=tem
        min_s=max(6+p,A,B,2*J+4)
        if only_s is not None:
            if only_s>=min_s:
                s=only_s;h=histogram(s,p,a,tem)
                k,stable=hh_hist(h);counts[1]+=1;counts[3]=max(counts[3],s)
                assert k<s,(p,a,s,tem,k)
            continue
        D=max([5]+[d for d,x in V]+[d for d,x in T])
        bound=max(min_s,A+sum(range(6,D+1))+12,B+3)
        for r in residues:
            s=min_s+(r-min_s)%6
            while True:
                h=histogram(s,p,a,tem)
                k,stable=hh_hist(h)
                counts[1]+=1;counts[3]=max(counts[3],s)
                assert k<s,(p,a,s,tem,k)
                if stable:
                    counts[2]+=1
                    # independent direct shift diagnostic, redundant with analytic proof.
                    k1,st1=hh_hist(histogram(s+6,p,a,tem))
                    assert st1 and k1==k+6
                    break
                assert s<bound+6,(s,bound,tem)
                s+=6
    return tuple(counts)

ROWS=[
(0,-5,(0,2,4),None),(0,-3,(0,2,4),None),(0,-1,(2,),None),(0,1,(2,),None),
(1,0,(1,3,5),None),(1,2,(1,3,5),None),(1,4,(1,3,5),None),(1,6,(3,5),None),(1,8,(3,5),None),(1,10,(),9),
(0,-4,(0,2,4),None),(0,-2,(0,2,4),None),(0,0,(2,4),None),(0,2,(2,4),None),
(1,-1,(1,3,5),None),(1,1,(1,3,5),None),(1,3,(1,3,5),None),(1,5,(3,),None),(1,7,(3,),None),(1,9,(),9)]
EXPECTED=[
(1,3,3,10),(35,193,105,26),(282,553,282,32),(1445,2837,1445,44),
(4,15,12,13),(63,338,189,23),(416,2279,1248,33),(1969,7087,3938,45),(7485,26842,14970,57),(24440,3059,0,9),
(8,40,24,18),(106,606,318,28),(661,2557,1322,38),(2949,11379,5898,50),
(1,3,3,11),(21,101,63,21),(173,958,519,31),(944,1747,944,39),(3937,7185,3937,51),(13771,2121,0,9)]

def witness(s,q):
    p=s%2
    e=s-2-p
    if q==0:
        if not p:
            u=0 if s%6==0 else 4
            top=[6]*u+[5]*(s-u)
        elif s==9:top=[7]*3+[6]*6
        else:
            u=10 if s%6==3 else 6
            top=[6]*u+[5]*(s-u)
    elif not p:
        if s%6 in (0,4):top=[5]*(s-1)+[4]
        else:top=[6]*3+[5]*(s-3)
    elif s==9:top=[7]*7+[5,4]
    else:
        u=7 if s%6==1 else 11
        top=[6]*u+[5]*(s-u)
    assert len(top)==s and min(top)>=4
    ds=top+[2]*e+[1]*(2+sum(d-2 for d in top))
    h=Counter(ds);h=[h[j] for j in range(max(h)+1)]
    return len(ds),hh_hist(h),ds

def main():
    rng=random.Random(42)
    for _ in range(1000):
        n=rng.randrange(3,150);cnt=[0]*n
        for _ in range(n-2):cnt[rng.randrange(n)]+=1
        ds=[x+1 for x in cnt]
        h=Counter(ds);h=[h[j] for j in range(max(h)+1)]
        assert hh_hist(h)[0]==hh_literal(ds)
    print("PASS 1000 seeded literal HH comparisons")
    for args,expected in zip(ROWS,EXPECTED):
        c=certify(*args)
        assert c==expected,(args,c,expected)
        print(args,c)
    print("PASS 58,711 templates; 69,903 instances; 35,220 stable residue certificates")
    offsets={0:(0,5,4,9,4,5),1:(-1,6,3,10,-1,10)}
    for q in (0,1):
        for s in (6,7,8,9,10,11,15):
            n,(k,stable),ds=witness(s,q)
            assert k==s and hh_literal(ds)==s and n%2==q
            assert stable or s==9
            assert n==5*s+(11+q if s==9 else offsets[q][s%6])
    print("PASS fourteen explicit minimum bases")
if __name__=="__main__":main()

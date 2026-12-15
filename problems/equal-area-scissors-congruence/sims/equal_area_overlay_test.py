#!/usr/bin/env python3
"""Exact rational diagnostics; not a substitute for continuum/topology proof."""
from bisect import bisect_right
from fractions import Fraction as F
import random

def neighbors(p):
    x,y=p
    return ((x-1,y),(x+1,y),(x,y-1),(x,y+1))

def connected(S):
    if not S:return False
    todo=[next(iter(S))];seen=set(todo)
    while todo:
        for p in neighbors(todo.pop()):
            if p in S and p not in seen:seen.add(p);todo.append(p)
    return seen==S

def disk(S,n):
    if not connected(S):return False
    complement={(x,y) for x in range(-1,n+1) for y in range(-1,n+1)}-S
    if not connected(complement):return False
    for x in range(n+1):
        for y in range(n+1):
            a,b,c,d=[p in S for p in ((x-1,y-1),(x,y-1),(x,y),(x-1,y))]
            if a==c and b==d and a!=b:return False
    return True

def partition(n,rng):
    groups=[{(x,y)} for x in range(n) for y in range(n)]
    target=rng.randint(2,max(2,n*n//3))
    while len(groups)>target:
        label={p:i for i,S in enumerate(groups) for p in S}
        adjacent=sorted({tuple(sorted((i,label[q]))) for p,i in label.items()
                         for q in neighbors(p) if q in label and label[q]!=i})
        rng.shuffle(adjacent)
        for i,j in adjacent:
            if disk(groups[i]|groups[j],n):
                groups[i]|=groups[j];groups.pop(j);break
        else:break
    return {p:i for i,S in enumerate(groups) for p in S},len(groups)

def rank(rows):
    basis={}
    for r in rows:
        a={i:F(x) for i,x in enumerate(r) if x}
        while a:
            p=min(a);c=a[p]
            if p not in basis:
                basis[p]={i:x/c for i,x in a.items()};break
            for i,x in basis[p].items():
                v=a.get(i,F(0))-c*x
                if v:a[i]=v
                else:a.pop(i,None)
    return len(basis)

def overlay(n,rng):
    A,na=partition(n,rng);B,nb=partition(n,rng)
    ax=[F(i,n) for i in range(n+1)];ay=ax
    bx=[F(0)]+[F(i,n)+F(1,3*n) for i in range(1,n)]+[F(1)]
    by=[F(0)]+[F(i,n)+F(1,4*n) for i in range(1,n)]+[F(1)]
    xs=sorted(set(ax+bx));ys=sorted(set(ay+by))
    pairs={};weights={}
    for x,(l,r) in enumerate(zip(xs,xs[1:])):
        for y,(b,t) in enumerate(zip(ys,ys[1:])):
            mx=(l+r)/2;my=(b+t)/2
            a=A[bisect_right(ax,mx)-1,bisect_right(ay,my)-1]
            c=B[bisect_right(bx,mx)-1,bisect_right(by,my)-1]
            pairs[x,y]=(a,c);weights[x,y]=(r-l)*(t-b)
    labels={};ends=[];areas=[]
    for p,pair in pairs.items():
        if p in labels:continue
        e=len(ends);ends.append(pair);labels[p]=e;todo=[p];area=F(0)
        while todo:
            z=todo.pop();area+=weights[z]
            for w in neighbors(z):
                if pairs.get(w)==pair and w not in labels:
                    labels[w]=e;todo.append(w)
        areas.append(area)
    E=len(ends);cycles=[]
    for x in range(1,len(xs)-1):
        for y in range(1,len(ys)-1):
            p=[(x-1,y-1),(x,y-1),(x,y),(x-1,y)]
            aa=[pairs[z][0] for z in p];bb=[pairs[z][1] for z in p]
            av=aa[0]==aa[3] and aa[1]==aa[2] and aa[0]!=aa[1]
            ah=aa[0]==aa[1] and aa[2]==aa[3] and aa[0]!=aa[2]
            bv=bb[0]==bb[3] and bb[1]==bb[2] and bb[0]!=bb[1]
            bh=bb[0]==bb[1] and bb[2]==bb[3] and bb[0]!=bb[2]
            if (av and bh) or (ah and bv):
                v=[0]*E
                for i,z in enumerate(p):v[labels[z]]+=(-1)**i
                assert sum(x!=0 for x in v)==4
                cycles.append(v)
    D=[[int(a==i) for a,b in ends] for i in range(na)]+[[int(b==j) for a,b in ends] for j in range(nb)]
    assert sum(areas)==1
    assert all(sum(x*y for x,y in zip(row,v))==0 for row in D for v in cycles)
    assert rank(D)==na+nb-1,(na,nb,E)
    assert rank(cycles)==E-rank(D),(na,nb,E,len(cycles),rank(cycles))
    irrational=[sum((i+1)*v[e] for i,v in enumerate(cycles)) for e in range(E)]
    assert all(sum(x*y for x,y in zip(row,irrational))==0 for row in D)
    return E,len(cycles),E-len(set(ends))

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def area(poly):return abs(sum(det(x,y) for x,y in zip(poly,poly[1:]+poly[:1])))/2
def patch(r,s,d,t):return [(F(0),F(0)),mul(d,r),mul(t,add(r,s)),mul(d,s)]

def geometry(rng):
    for _ in range(1000):
        z=F(rng.randint(1,50),rng.randint(1,50))
        r=(F(1),F(0));s=((1-z*z)/(1+z*z),2*z/(1+z*z))
        assert dot(r,r)==dot(s,s)==1 and det(r,s)>0
        nr=mul(-1,r);ns=mul(-1,s);v=add(r,s)
        reflect=lambda x:add(mul(2*dot(v,x)/dot(v,v),v),mul(-1,x))
        assert reflect(r)==s and reflect(s)==r
        d=F(rng.randint(1,10),100);t=d*F(rng.randint(51,99),100);u=d*F(rng.randint(51,99),100)
        K=[patch(r,s,d,t),patch(s,nr,d,u),patch(nr,ns,d,t),patch(ns,r,d,u)]
        for i,p in enumerate(K):
            assert area(p)==d*(t if i%2==0 else u)*det(r,s)
            assert all(det(add(p[(j+1)%4],mul(-1,p[j])),add(p[(j+2)%4],mul(-1,p[(j+1)%4])))>0 for j in range(4))
        assert set(map(reflect,K[0]))==set(K[0])
        assert set(map(reflect,K[1]))==set(K[3])
        assert set(map(reflect,K[2]))==set(K[2])
        assert set(map(lambda x:mul(-1,x),K[0]))==set(K[2])
        assert set(map(lambda x:mul(-1,x),K[1]))==set(K[3])
        eps=min(t-d/2,d-t,u-d/2,d-u)/2
        assert area(patch(r,s,d,t+eps))+area(patch(s,nr,d,u-eps))==area(K[0])+area(K[1])
        B=F(rng.randint(2,30));c=B*F(rng.randint(1,99),100);h=F(rng.randint(1,30));M=(c/2,h/2);N=((B+c)/2,h/2);C=(c,h);X=(c,h/2)
        A=(F(0),F(0));R=(B,F(0));L=[A,R,N,M]
        J=lambda m,x:add(mul(2,m),mul(-1,x))
        assert J(M,C)==A and J(N,C)==R and J(M,X)==(0,h/2) and J(N,X)==(B,h/2)
        assert area(L)+area([M,C,X])+area([N,C,X])==B*h/2

def main():
    rng=random.Random(491573)
    geometry(rng);totals=[0,0,0]
    for _ in range(160):
        a=overlay(rng.randint(3,8),rng)
        totals=[x+y for x,y in zip(totals,a)]
    assert totals[1]>0 and totals[2]>0,totals
    print('PASS: 1000 exact rational patch/triangle geometry cases; 160 nonconvex polyomino overlay pairs;',totals,'(cells, crossing generators, extra parallel edges)')
if __name__=='__main__':main()

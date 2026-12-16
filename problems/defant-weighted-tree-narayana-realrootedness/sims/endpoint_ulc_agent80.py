"""Exact coefficient certificate for the endpoint ULC lemma and independent examples.
Only Python standard library. The proof of arbitrary incidence count is in the manuscript.
"""
from collections import defaultdict
from itertools import product
from math import comb
from random import Random

def constant(c): return {(0,)*5:c} if c else {}
def add(*ps):
    out=defaultdict(int)
    for p in ps:
        for a,b in p.items(): out[a]+=b
    return {a:b for a,b in out.items() if b}
def scale(p,c):return {a:c*b for a,b in p.items() if c*b}
def mul(p,q):
    out=defaultdict(int)
    for a,b in p.items():
        for c,d in q.items():out[tuple(x+y for x,y in zip(a,c))]+=b*d
    return {a:b for a,b in out.items() if b}
def power(p,k):
    out=constant(1)
    for _ in range(k):out=mul(out,p)
    return out

def coefficient_certificate():
    d,*hs=[{tuple(int(i==j) for j in range(5)):1} for i in range(5)]
    S=lambda k:add(*(power(h,k) for h in hs))
    H,S2,S3,S4=(S(k) for k in range(1,5));u=add(d,H);B=add(H,S2)
    p=add(scale(add(power(u,4),scale(power(u,3),3),scale(power(u,2),-1),scale(u,-3),mul(add(scale(power(u,2),-2),scale(u,3)),B),scale(mul(u,add(S3,S2)),8),scale(add(S4,S3),-4)),3),scale(power(B,2),-1))
    groups={}
    for a,c in p.items():
        key=(a[0],tuple(sorted((i for i in a[1:] if i),reverse=True)))
        assert key not in groups or groups[key]==c
        groups[key]=c
    expected={
      (0,(1,)):-9,(0,(2,)):5,(0,(3,)):22,(0,(4,)):8,
      (0,(1,1)):10,(0,(1,1,1)):18,(0,(1,1,1,1)):72,(0,(2,1)):40,(0,(2,1,1)):24,(0,(2,2)):4,(0,(3,1)):24,
      (1,()):-9,(1,(1,)):3,(1,(1,1)):30,(1,(1,1,1)):72,(1,(2,)):48,(1,(2,1)):24,(1,(3,)):24,
      (2,()):-3,(2,(1,)):21,(2,(1,1)):36,(2,(2,)):12,(3,()):9,(3,(1,)):12,(4,()):3,
    }
    assert groups==expected,(groups,expected)
    assert all(c>0 for (de,he),c in groups.items() if (de and he) or len(he)>=2)
    pure_d=scale(mul(mul(mul(d,add(d,constant(-1))),add(d,constant(1))),add(d,constant(3))),3)
    pure_h=add(*(mul(mul(h,add(scale(h,2),constant(-1))),add(scale(power(h,2),4),scale(h,13),constant(9))) for h in hs))
    assert all(v>=0 for v in add(p,scale(pure_d,-1),scale(pure_h,-1)).values())
    print('Exact support coefficient table and factorizations passed')

def check_graph(d,edges):
    n=len(d); D=sum(d)+sum(m for u,v,m in edges)
    if D<2:return
    vals=[]
    for ks in product(*(range(m+1) for u,v,m in edges)):
        x=list(d)
        for (u,v,m),k in zip(edges,ks): x[u]+=k;x[v]+=m-k
        T=sum(a*(a+1)//2 for a in x)
        g=sum(a*a*(a*a-1)//12 for a in x)
        fs=[a*(a+1)//2 for a in x]
        b2=g+sum(fs[i]*fs[j] for i in range(n) for j in range(i))
        vals.append((T,b2))
    M=len(vals); b1=sum(t for t,b in vals); b2=sum(b for t,b in vals)
    gap=(D-1)*b1*b1-2*D*M*b2
    equality=all(d[i]+sum(m for u,v,m in edges if i in (u,v))<=1 for i in range(n))
    assert (gap==0 if equality else gap>0),(d,edges,gap)

if __name__=='__main__':
    coefficient_certificate()
    r=Random(52980)
    for _ in range(1000):
        n=r.randint(1,5);d=[r.randrange(4) for i in range(n)]
        pairs=[(u,v) for u in range(n) for v in range(u+1,n)];r.shuffle(pairs)
        edges=[(u,v,r.randint(1,3)) for u,v in pairs[:r.randint(0,min(5,len(pairs)))]]
        check_graph(d,edges)
    print('1000 exact randomized simple-graph checks passed')

"""Exact independent certificate for the two permutation-nine sextics.
Python 3 standard library only; no optimization, tolerances, or input files.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from math import comb

OLD=(196192,-1350458,1751613,2072032,2696453,-6515526,-5573536,91315,-857125,8241432,1970274)
SMALL=(49,-330,414,489,718,-1515,-1484,26,-238,2000,537)
TR=tuple((a,b,9-a-b) for a in range(1,4) for b in range(a,5) if b<=9-a-b)

def add(*ps):
    p=defaultdict(int)
    for q in ps:
        for k,v in q.items():p[k]+=v
    return {k:v for k,v in p.items() if v}
def mul(p,q):
    r=defaultdict(int)
    for k,v in p.items():
        for l,w in q.items():r[tuple(i+j for i,j in zip(k,l))]+=v*w
    return {k:v for k,v in r.items() if v}
def sc(c,p):return {k:c*v for k,v in p.items() if c*v}
def pw(p,n):
    q={(0,)*len(next(iter(p))):1}
    for _ in range(n):q=mul(p,q)
    return q
def coord(n,j):return {tuple(int(i==j) for i in range(n)):1}
def polynomial(C,z,ys,mults,margin=0):
    p={j:add(*(sc(m,pw(y,j)) for m,y in zip(mults,ys))) for j in range(2,7)}
    t=p[2];z2=pw(z,2)
    fs=[pw(z,6),mul(pw(z,4),t),mul(pw(z,3),p[3]),mul(z2,pw(t,2)),mul(z2,p[4]),mul(mul(z,t),p[3]),mul(z,p[5]),pw(t,3),mul(t,p[4]),pw(p[3],2),p[6]]
    return add(*(sc(c,f) for c,f in zip(C,fs)),sc(-margin,pw(add(z2,t),3)))
def profile(C,margin,tr):
    k,l,h=tr;A,B,Z=[coord(3,j) for j in range(3)]
    return polynomial(C,sc(9,Z),[sc(h,A),sc(h,B),add(sc(-k,A),sc(-l,B))],tr,margin)
def chart(p,axis):return {tuple(v for j,v in enumerate(k) if j!=axis):c for k,c in p.items()}
def cost(i,j,c):return abs(c) if i%2 or j%2 else max(0,-c)
def bound(p):
    c=lambda i,j:p.get((i,j),0)
    if c(0,0)>sum(cost(i,j,w) for (i,j),w in p.items() if i or j):return True
    a,b,d,u,v=c(2,0),c(0,2),c(1,1),c(1,0),c(0,1)
    D=4*a*b-d*d
    if a>0 and D>0:
        R=sum(cost(i,j,w) for (i,j),w in p.items() if i+j>=3)
        N=b*u*u-d*u*v+a*v*v
        if D*(c(0,0)-R)>N:return True
    return False
TRANS={s:{i:tuple(comb(i,r)*s**(i-r)*2**(6-i) for r in range(i+1)) for i in range(7)} for s in (-1,1)}
def child(p,axis,s):
    r=defaultdict(int)
    for (i,j),c in p.items():
        if axis==0:
            for k,v in enumerate(TRANS[s][i]):r[k,j]+=v*c
        else:
            for k,v in enumerate(TRANS[s][j]):r[i,k]+=v*c
    return {k:v for k,v in r.items() if v}
def certificate(p):
    stack=[(p,0)];n=leaves=depth=0
    while stack:
        q,d=stack.pop();n+=1;depth=max(depth,d)
        if bound(q):leaves+=1;continue
        assert d<20,('uncertified',d)
        v=[sum(abs(w)*(i,j)[k] for (i,j),w in q.items()) for k in range(2)]
        axis=int(v[1]>v[0])
        stack.extend((child(q,axis,s),d+1) for s in (-1,1))
    assert n==2*leaves-1
    return n,leaves,depth
def positivity(C,margin):
    n=l=d=0
    for tr in TR:
        for j in range(3):
            v=certificate(chart(profile(C,margin,tr),j));n+=v[0];l+=v[1];d=max(d,v[2])
    return n,l,d

def moments(z,y):
    t=sum(a*a for a in y);return (z**4,z*z*t,z*sum(a**3 for a in y),t*t,sum(a**4 for a in y))
V=moments(12,[7,7]+[-2]*7);S=(Q(3,99),Q(8,99),Q(0),Q(80,99),Q(192,891));E=(1,0,0,0,0);F=(0,0,0,4,2)
def lin(*parts):return tuple(sum(s*m[j] for s,m in parts) for j in range(5))
def derivative(C,m):
    A,B,G,T,U=m
    Lz=[30*A,12*B,6*G,2*T,2*U,0,0,0,0,0,0]
    LH=[0,16*A,0,40*B,Q(32,3)*B,28*G,Q(160,9)*G,72*T,32*U+Q(32,3)*T,18*(U-Q(T,9)),Q(80,3)*U]
    return tuple(sum(c*v for c,v in zip(C,row)) for row in (Lz,LH))
def separators():
    m=lin((Q(1,72900),V),(Q(1,10**6),S))
    f,g=derivative(OLD,m)
    assert (f,g)==(Q(-3056674121,928125),Q(-34608739249,3341250))
    a,b=-f/(30*m[0]),-g/(72*m[3])
    assert (a,b)==(Q(97813571872,253440027),Q(173043696245,261954972))
    assert a>0 and b>0
    assert derivative((OLD[0]+a,*OLD[1:7],OLD[7]+b,*OLD[8:]),m)==(0,0)
    alpha,beta=Q(4054168153,1864546695),Q(1375868,4603819)
    assert alpha>0 and beta>0
    assert tuple(derivative(SMALL,m) for m in (V,S,E,F))==((-6048,-15936),(Q(244814,297),Q(2218784,297)),(1470,-5280),(6784,Q(200224,3)))
    assert derivative(SMALL,lin((1,V),(1,S),(alpha,E),(beta,F)))==(0,0)
    print('strict separators: PASS')

def rank(C,p=1000003):
    z=coord(9,0);ys=[coord(9,j) for j in range(1,9)];ys.append(sc(-1,add(*ys)))
    f=polynomial(C,z,ys,[1]*9)
    cols=[]
    for i,j in combinations_with_replacement(range(9),2):
        d={}
        for k,v in f.items():
            if k[i] and k[j]-(i==j)>0:
                l=list(k);l[i]-=1;l[j]-=1;d[tuple(l)]=v*k[i]*(k[j]-(i==j))%p
        cols.append(d)
    rows=sorted(set().union(*(c.keys() for c in cols)))
    mat=[[c.get(r,0) for c in cols] for r in rows];det=1
    for j in range(45):
        i=next(i for i in range(j,len(rows)) if mat[i][j])
        mat[j],mat[i]=mat[i],mat[j];rows[j],rows[i]=rows[i],rows[j]
        v=mat[j][j];det=det*v%p;inv=pow(v,-1,p);assert v*inv%p==1
        for k in range(j+1,len(rows)):
            if mat[k][j]:
                c=mat[k][j]*inv%p;mat[k]=[(x-c*y)%p for x,y in zip(mat[k],mat[j])]
    assert len(f)==2979 and det==131202
    print('45x45 minor, rows in pivot order:',det,'mod',p)

if __name__=='__main__':
    assert TR==((1,1,7),(1,2,6),(1,3,5),(1,4,4),(2,2,5),(2,3,4),(3,3,3))
    for C,m,expected in [(OLD,20,(6073,3047,17)),(tuple(20*c for c in SMALL),1,(5719,2870,16))]:
        result=positivity(C,m);print('positivity:',result);assert result==expected
    separators();rank(SMALL)

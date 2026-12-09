"""Independent count and algebra replay for all four rank-six SP residual types."""
from collections import Counter
from fractions import Fraction as F
from random import Random
from math import comb
from pathlib import Path
import importlib.util
import sys
spec=importlib.util.spec_from_file_location('types',Path(__file__).with_name('rank6-sp-types-agent49.py'))
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
P,S,graph,cutkey,transfer,evalp,literal,whitney,add,mul,shift=(getattr(mod,x) for x in ('P','S','graph','cutkey','transfer','evalp','literal','whitney','add','mul','shift'))
def geom(n):return (1,)*n
def double(a,b):
    C=mul(geom(a-1),geom(b-1));D=add(shift(geom(b),a-1),shift(geom(a-1),b-1))
    return C,D,geom(a+b-1)
def nested(t,s,a,b):
    c,d,_=double(a,b);X=add(c,mul(geom(s),d))
    return mul(geom(t-1),X),add(shift(X,t-1),mul(geom(t),shift(d,s))),add(c,mul(geom(s+t),d))
def N(t,s,a,b):return P(t,S(s,P(a,b)))
branches=[None,[S(0,S(P(1,2),P(3,4))),S(5,N(6,7,8,9)),10],[S(0,P(1,2)),S(3,P(4,5)),S(6,N(7,8,9,10))],[S(0,N(1,2,3,4)),S(5,N(6,7,8,9)),10]]
exprs=[P(P(0,1),S(2,S(N(3,4,5,6),N(7,8,9,10))))]+[P(b[0],P(b[1],b[2])) for b in branches[1:]]
keys=[(1,1,2,2,4,4,8,9,16,18,28),(1,1,2,2,4,4,8,9,16,22,24),(1,1,2,2,4,4,8,9,18,20,24),(1,1,2,2,4,5,8,10,16,20,24)]

def moments(poly,z):
    terms=[F(c)*z**i for i,c in enumerate(poly)];w=sum(terms)
    mu=sum(i*t for i,t in enumerate(terms))/w
    v=sum(i*i*t for i,t in enumerate(terms))/w-mu*mu
    return mu,v

def expected(mode):
    B={i:i//2 for i in range(3,56)}
    N={i:sum(B[u]*(i-u-1) for u in range(3,i-1)) for i in range(5,56)}
    want=Counter();groups=0
    if mode==0:
        for i,ni in N.items():
            for j,nj in N.items():
                if i>j:continue
                for b,nb in B.items():
                    for ell in range(1,56-i-j-b):want[i+j+b+ell-5]+=ni*nj*nb;groups+=1
    else:
        # Unordered pairs of double types: coefficient of (B(x)^2+B(x^2))/2.
        D={t:(sum(B.get(u,0)*B.get(t-u,0) for u in range(3,t-2))+(B.get(t//2,0) if t%2==0 else 0))//2 for t in range(6,56)}
        A=[{t:1 for t in range(1,56)},
           {t:sum(B[u] for u in range(3,t)) for t in range(4,56)},
           {t:sum(D[u] for u in range(6,t)) for t in range(7,56)},
           {t:sum(B[u]*comb(t-u-1,2) for u in range(3,t-2)) for t in range(6,56)}]
        k,l,m=[(2,3,0),(1,1,3),(3,3,0)][mode-1]
        for i,ni in A[k].items():
            for j,nj in A[l].items():
                if k==l and i>j:continue
                for t,nt in A[m].items():
                    if i+j+t>55 or (l==m and j>t):continue
                    want[i+j+t-5]+=ni*nj*nt;groups+=1
    return want,groups

def count_log(path,mode):
    want,groups=expected(mode);seen={};intervals=[];total=sum(want.values());summary=None;header=False
    for line in open(path):
        t=line.split()
        if t[0]=='mode':assert mode>0 and int(t[1])==mode-1;t=t[2:]
        if t[0]=='groups':assert int(t[1])==groups and int(t[3])==total;header=True
        elif t[0]=='order':seen[int(t[1])]=int(t[2])
        elif t[0]=='interval':
            a,b,nodes,leaves,point,axis,covered,depth,upper=map(int,t[1:]);assert covered==total and upper<0 and 0<=a<b<=3926
            assert nodes>=leaves and point==axis==0
            intervals.append((a,b,nodes,leaves,point,axis,depth,upper))
        elif t[0]=='PASS':summary=tuple(map(int,t[1:]))
    assert header and seen==want and len(intervals)==31 and intervals[0][0]==0 and intervals[-1][1]==3926
    assert all(x[1]==y[0] for x,y in zip(intervals,intervals[1:]))
    assert summary==tuple(sum(x[i] for x in intervals) for i in range(2,6))+(max(x[6] for x in intervals),max(x[7] for x in intervals))
    return groups,total,len(want),len(intervals)

def main():
    rng=Random(4907);count=0
    for mode,expr in enumerate(exprs):
        n,ed=graph(expr);assert n==6 and cutkey(ed,n)==keys[mode]
        for _ in range(64):
            L=[rng.randrange(1,8) for _ in range(11)]
            for i,(u,v) in enumerate(ed):
                for j,(a,b) in enumerate(ed[:i]):
                    if {u,v}=={a,b} and L[i]==L[j]==1:L[i]=2
            h=transfer(expr,L)[2]
            if mode==0:
                for a,b in [(0,1),(5,6),(9,10)]:L[a],L[b]=sorted((L[a],L[b]))
                h=transfer(expr,L)[2]
                ell=L[2];rec=[double(*L[:2]),nested(*L[3:7]),nested(*L[7:11])]
                U=(1,);D=(1,)
                for c,d,u in rec:U=mul(U,u);D=mul(D,d)
                D=shift(D,ell+2)
            else:
                rec=[transfer(e,L) for e in branches[mode]]
                U=(1,);D=(1,)
                for c,d,u in rec:U=mul(U,add(c,d));D=mul(D,c)
                D=shift(D,1)
            for z in [F(1,8),F(2,3),F(4,5),F(15,16)]:
                assert evalp(h,z)*(1-z if mode==0 else 1)==evalp(U,z)-evalp(D,z)
                mu,vu=moments(U,z);mh,vh=moments(h,z);r=evalp(D,z)/evalp(U,z);d=sum(L)-6
                if D:md,vd=moments(D,z);delta=md-mu;xi=vd-vu
                else:delta=xi=0
                w=r/(1-r);F1=mh+vh-d-(1-z)**(-2)
                F2=mu+vu-d-1-w*(xi+delta)-w*delta*delta/(1-r) if mode==0 else mu+vu-d-(1-z)**(-2)-w*(xi+delta)-w*delta*delta/(1-r)
                assert F1==F2 and mh==mu+(z/(1-z) if mode==0 else 0)-w*delta;count+=1
            assert evalp(h,F(3,5))==whitney(ed,n,L,F(3,5))
            for q in (2,3):
                z=F(1,1-q);v=sum(L)-5
                assert (-1)**v*(1-z)*z**(-v)*evalp(h,z)==literal(ed,n,L,q)
        print('type','EFGH'[mode],count_log(sys.argv[mode+1],mode))
    print('PASS',count,'moment identities;',256,'Whitney and',512,'literal color checks')
if __name__=='__main__':main()

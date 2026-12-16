#!/usr/bin/env python3
"""Exact weighted bridge certificate for an asymmetric Sobolev graph cover.
All polynomial signs and cell exclusions are verified with integer arithmetic.
Adapted from the simplex subdivision of A73 mixed_cert73.py.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb, gcd, lcm
import argparse
H=F(5671,20000); N=16; LOW=F(487,2000); CUT=F(27,125); SHIFT=F(259,500)
DIMS=5; ZERO=(0,)*DIMS

def add(*ps):
    z=defaultdict(int)
    for p in ps:
        for k,v in p.items(): z[k]+=v
    return {k:v for k,v in z.items() if v}
def scale(p,c):return {k:v*c for k,v in p.items() if v*c}
def mul(*ps):
    z={ZERO:1}
    for p in ps:
        t=defaultdict(int)
        for a,v in z.items():
            for b,w in p.items():t[tuple(x+y for x,y in zip(a,b))]+=v*w
        z={k:v for k,v in t.items() if v}
    return z

def monomials(deg,dim=DIMS):
    if dim==1:yield (deg,);return
    for a in range(deg+1):
        for b in monomials(deg-a,dim-1):yield (a,)+b

EDGES=list(combinations(range(DIMS),2))
class Engine:
    def __init__(self,degree):
        self.degree=degree; self.keys=list(monomials(degree));loc={k:i for i,k in enumerate(self.keys)}
        self.sub={}
        for i,j in [(i,j) for i in range(DIMS) for j in range(DIMS) if i!=j]:
            cols=[]
            for a in self.keys:
                terms=[]
                for k in range(a[i]+1):
                    b=list(a);b[i]-=k;b[j]+=k
                    terms.append((loc[tuple(b)],comb(a[i],k)*2**(degree-a[j]-k)))
                cols.append(terms)
            self.sub[i,j]=cols
        self.vertex_idx=[loc[tuple(degree*int(i==j) for j in range(DIMS))] for i in range(DIMS)]
    def dense(self,polys):
        assert all(sum(a)==self.degree for p in polys for a in p)
        return tuple(tuple(p.get(a,0) for a in self.keys) for p in polys)
    def split(self,polys,i,j):
        A,B,C=polys; n=len(A); a=[0]*n;b=[0]*n;c=[0]*n
        for x,y,z,terms in zip(A,B,C,self.sub[i,j]):
            if not (x or y or z):continue
            for k,t in terms:
                a[k]+=x*t;b[k]+=y*t;c[k]+=z*t
        g=gcd(*a,*b,*c)
        if g>1:a=[x//g for x in a];b=[x//g for x in b];c=[x//g for x in c]
        return a,b,c
    def prove(self,P):
        A,B,C=P
        if all(a+b+c>=0 for a,b,c in zip(A,B,C)):return (1,1)
        if min(A)>=0:return (1,0)
        if min(B)>=0:return (0,1)
        a,b,c=map(sum,P);candidates=[]
        if b<0 and c>0:candidates.append((-2*b,c))
        if a<0 and c>0:candidates.append((c,-2*a))
        candidates.extend([(2,1),(1,2),(3,2),(2,3),(4,3),(3,4),(3,1),(1,3),(4,1),(1,4)])
        for w,t in candidates:
            g=gcd(w,t);w//=g;t//=g;w2=w*w;t2=t*t;wt=w*t
            if not all(A[i]*w2+B[i]*t2+C[i]*wt>=0 for i in self.vertex_idx):continue
            if all(a*w2+b*t2+c*wt>=0 for a,b,c in zip(A,B,C)):return (w,t)
        return None
    def cert(self,polys,domain,tag,maxnodes=3000000):
        V=tuple(tuple(int(i==j) for j in range(DIMS)) for i in range(DIMS));P=self.dense(polys)
        stack=[(P,V,0)];nodes=leaves=skip=maxd=weighted=0
        while stack:
            P,V,dep=stack.pop();nodes+=1
            if not domain(V,2**dep):skip+=1;continue
            w=self.prove(P)
            if w is not None:
                leaves+=1;weighted+=w!=(1,1);maxd=max(maxd,dep);continue
            assert nodes<maxnodes and dep<80,(tag,nodes,dep,V)
            i,j=max(EDGES,key=lambda ij:sum((a-b)**2 for a,b in zip(V[ij[0]],V[ij[1]])))
            V2=tuple(tuple(2*a for a in v) for v in V)
            mid=tuple(a+b for a,b in zip(V[i],V[j]));A,B=list(V2),list(V2);A[j]=B[i]=mid
            for ii,jj,Vn in ((j,i,tuple(B)),(i,j,tuple(A))):
                if not domain(Vn,2**(dep+1)):nodes+=1;skip+=1
                else:stack.append((self.split(P,ii,jj),Vn,dep+1))
        assert nodes==2*(leaves+skip)-1
        return leaves,skip,maxd,weighted

def active_intervals(lines):
    out=[]
    for a,b in lines:
        lo,hi=F(0),F(1)
        for c,d in lines:
            if b>d:hi=min(hi,(c-a)/(b-d))
            elif b<d:lo=max(lo,(c-a)/(b-d))
            elif a>c:lo,hi=F(1),F(0)
        out.append((lo,hi))
    return out

def reflect(lines):return [(a+b,-b) for a,b in lines]

def setup(low,cut,shift):
    hs=[H+(F(1,2)-H)*i/N for i in range(N+1)];left=[(x,1/(4*x)-x) for x in hs]
    base=left+reflect(left[:-1]);xs=[F(0)]+[(b[0]-a[0])/(a[1]-b[1]) for a,b in zip(left,left[1:])]+[F(1,2)]
    assert all(a<b for a,b in zip(xs,xs[1:])) and F(0)<cut<xs[1]
    area=2*sum(a*(d-c)+m*(d*d-c*c)/2 for (a,m),c,d in zip(left,xs,xs[1:]))
    slope=left[0][1]+(H-low)/cut
    assert F(0)<low<H and slope>=1/(4*low)-low
    assert F(1,2)<=shift<=1
    delta=H-low
    assert H+low>=F(1,2) and H+low-delta*(1-shift)>=F(1,2)
    assert 16*low*low*(1+delta*delta)>=(1-4*low*delta)**2
    UL=base+[(low,slope)];UR=reflect(UL);I=active_intervals(UL);J=active_intervals(UR)
    assert I[-1]==(F(0),cut) and J[-1]==(1-cut,F(1)) and J==[(1-b,1-a) for a,b in I]
    saved=(H-low)*cut/2
    assert saved>F(6111,4000000)
    if (low,cut,shift)==(LOW,CUT,SHIFT):assert area-saved<F(207,500)
    print('h,alpha',low,cut,'base area',float(area),'saving',saved,'area',float(area-saved),flush=True)
    return UL,UR,I,J

def meets(values,den,interval):
    lo,hi=interval
    return lo<=hi and min(values)*hi.denominator<=den*hi.numerator and max(values)*lo.denominator>=den*lo.numerator

def cap_impossible(values,den,low):
    return max(values)*low.denominator**2 <= 4*low.numerator**2*den

z=[{tuple(int(i==j) for j in range(DIMS)):1} for i in range(DIMS)];S=add(*z)
v,u,pv,ru,q=z;p,r=add(v,pv),add(u,ru);A,B=add(S,scale(u,-1)),add(S,scale(v,-1));AB=mul(A,B)
M=add(mul(q,add(S,scale(q,-1)),A,B),mul(p,add(p,scale(q,2)),u,B),mul(r,add(r,scale(q,2)),v,A),scale(mul(p,r,u,v),-2))
M1=mul(p,add(A,scale(p,-1)),B,S);M2=mul(r,add(B,scale(r,-1)),A,S)
MC=mul(add(M,scale(M1,-1),scale(M2,-1)),AB);M1=mul(M1,AB);M2=mul(M2,AB)

def build_cross(h,k,l1,l2):
    a,b=l1;c,d=l2
    D=lcm(h.denominator,k.denominator,(a-h).denominator,b.denominator,(c-k).denominator,d.denominator)
    n1=add(scale(mul(A,B,S),int(h*D)),mul(p,add(scale(S,int((a-h)*D)),scale(u,int(b*D))),B))
    n2=add(scale(mul(A,B,S),int(k*D)),mul(r,add(scale(S,int((c-k)*D)),scale(v,int(d*D))),A))
    return add(mul(n1,n1),scale(M1,-D*D)),add(mul(n2,n2),scale(M2,-D*D)),add(scale(mul(n1,n2),2),scale(MC,-D*D))

def cross_domain(ui,vi,bound,low):
    def domain(V,den):
        if bound and max(w[1]+w[3] for w in V)*bound.denominator<den*bound.numerator:return False
        if cap_impossible([den-w[1] for w in V],den,low) or cap_impossible([den-w[0] for w in V],den,low):return False
        return meets([w[1] for w in V],den,ui) and meets([w[0] for w in V],den,vi)
    return domain

c,xc,yx,dy,tail=z;x=add(c,xc);y=add(x,yx);d=add(y,dy);E=add(xc,yx,dy)
NORM1=mul(x,add(S,scale(x,-1)),E,E);NORM2=mul(add(xc,yx),dy,E,S);NEG2C=scale(mul(xc,dy,E,S),2)

def build_full(h,k,l1,l2):
    a,b=l1;c0,d0=l2
    D=lcm(h.denominator,(k-h).denominator,a.denominator,b.denominator,c0.denominator,d0.denominator)
    n1=mul(E,add(scale(S,int(h*D)),scale(x,int((k-h)*D))))
    n2=add(mul(dy,add(scale(S,int(a*D)),scale(c,int(b*D)))),mul(add(xc,yx),add(scale(S,int(c0*D)),scale(d,int(d0*D)))))
    return add(mul(n1,n1),scale(NORM1,-D*D)),add(mul(n2,n2),scale(NORM2,-D*D)),add(scale(mul(n1,n2),2),scale(NEG2C,D*D))

def full_domain(ci,di,half,bound,low):
    def domain(V,den):
        if half=='left' and min(w[0]+w[1]+w[2] for w in V)*bound.denominator>den*bound.numerator:return False
        if half=='right' and max(w[0]+w[1] for w in V)*bound.denominator<den*bound.numerator:return False
        if cap_impossible([w[1]+w[2]+w[3] for w in V],den,low):return False
        return meets([w[0] for w in V],den,ci) and meets([den-w[4] for w in V],den,di)
    return domain

def run(low=LOW,cut=CUT,shift=SHIFT,which='all'):
    L,R,I,J=setup(low,cut,shift)
    e6,e4=Engine(6),Engine(4)
    cases=[('cross-good',H,H,L,L,I,I,F(0)),('cross-bad',low,low,R,R,J,J,shift),('cross-same-left',low,H,R,L,J,I,1-shift)]
    for name,h,k,U,W,UI,WI,bound in cases:
        if which not in ('all','cross',name):continue
        polys=leaves=skip=maxd=weighted=0
        for i,(l1,ui) in enumerate(zip(U,UI)):
            if name=='cross-good' and i!=len(U)-1:continue
            if ui[0]>ui[1]:continue
            for j,(l2,vi) in enumerate(zip(W,WI)):
                if vi[0]>vi[1] or (vi[0]>1-bound) or ui[0]+vi[0]>1:continue
                P=build_cross(h,k,l1,l2)
                l,s,dep,w=e6.cert(P,cross_domain(ui,vi,bound,low),(name,i,j));polys+=1;leaves+=l;skip+=s;maxd=max(maxd,dep);weighted+=w
                if l>1000 or dep>40:print(name,i,j,l,s,dep,w,flush=True)
        print('PASS',name,polys,leaves,skip,maxd,weighted,flush=True)
    full_cases=[('full-good',H,low,L,I,None,F(0)),('full-bad-left',low,H,R,J,'left',1-shift),('full-bad-right',low,H,R,J,'right',shift),('full-same-left',low,H,L,I,'left',shift),('full-same-right',H,low,R,J,'right',1-shift)]
    for name,h,k,U,UI,half,bound in full_cases:
        if which not in ('all','full',name):continue
        polys=leaves=skip=maxd=weighted=0
        for i,(l1,ci) in enumerate(zip(U,UI)):
            if ci[0]>ci[1] or (half=='left' and ci[0]>bound):continue
            for j,(l2,di) in enumerate(zip(U,UI)):
                if di[0]>di[1] or ci[0]>di[1] or (half=='right' and di[1]<bound):continue
                P=build_full(h,k,l1,l2)
                l,s,dep,w=e4.cert(P,full_domain(ci,di,half,bound,low),(name,i,j));polys+=1;leaves+=l;skip+=s;maxd=max(maxd,dep);weighted+=w
                if l>1000 or dep>40:print(name,i,j,l,s,dep,w,flush=True)
        print('PASS',name,polys,leaves,skip,maxd,weighted,flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--h',type=F,default=LOW);ap.add_argument('--cut',type=F,default=CUT);ap.add_argument('--shift',type=F,default=SHIFT);ap.add_argument('--case',default='all');args=ap.parse_args();run(args.h,args.cut,args.shift,args.case)

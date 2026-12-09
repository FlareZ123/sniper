from fractions import Fraction as F
from dataclasses import dataclass
from functools import total_ordering
import json
from bisect import bisect_left
from pathlib import Path

@total_ordering
@dataclass(frozen=True)
class Q:
    a:F=F(0); b:F=F(0)
    def __post_init__(self):
        object.__setattr__(self,'a',F(self.a));object.__setattr__(self,'b',F(self.b))
    @staticmethod
    def c(v):return v if isinstance(v,Q) else Q(v)
    def __add__(self,v):v=Q.c(v);return Q(self.a+v.a,self.b+v.b)
    __radd__=__add__
    def __neg__(self):return Q(-self.a,-self.b)
    def __sub__(self,v):return self+-Q.c(v)
    def __rsub__(self,v):return Q.c(v)+-self
    def __mul__(self,v):v=Q.c(v);return Q(self.a*v.a+6*self.b*v.b,self.a*v.b+self.b*v.a)
    __rmul__=__mul__
    def __truediv__(self,v):v=Q.c(v);d=v.a*v.a-6*v.b*v.b;return self*Q(v.a/d,-v.b/d)
    def __rtruediv__(self,v):return Q.c(v)/self
    def sign(self):
        a,b=self.a,self.b
        if b==0:return (a>0)-(a<0)
        if a==0:return (b>0)-(b<0)
        if a>0 and b>0:return 1
        if a<0 and b<0:return -1
        return ((a*a>6*b*b)-(a*a<6*b*b))*(1 if a>0 else -1)
    def __eq__(self,v):v=Q.c(v);return self.a==v.a and self.b==v.b
    def __lt__(self,v):return (self-Q.c(v)).sign()<0
    def __bool__(self):return bool(self.a or self.b)
    def __abs__(self):return self if self>=0 else -self
    def __float__(self):return float(self.a)+6**.5*float(self.b)
    def __repr__(self):return f'({self.a},{self.b})'

Z=Q(); O=Q(1)
r=Q(3,1);A=r-1;d=2*r/3

def clip(poly):
    out=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        fp=r-p[0]-p[1];fq=r-q[0]-q[1]
        if fp>=0:out.append(p)
        if fp*fq<0:
            v=fp/(fp-fq);out.append((p[0]+v*(q[0]-p[0]),p[1]+v*(q[1]-p[1])))
    return out

def triangles():
    xx=[Q(i) for i in range(5)]+[A];tri=[]
    for a,b in zip(xx,xx[1:]):
        for c,e in zip(xx,xx[1:]):
            if a+c>=r:continue
            for poly in [[(a,c),(b,c),(a,e)],[(b,e),(a,e),(b,c)]]:
                pol=clip(poly)
                if len(pol)<3:continue
                if len(pol)==3:tri.append(pol)
                else:
                    p=tuple(sum(v[i] for v in pol)/len(pol) for i in range(2))
                    for i in range(len(pol)):tri.append([p,pol[i],pol[(i+1)%len(pol)]])
    return [sorted(t) for t in tri]

def system():
    tri=triangles();dic={tuple(t):i for i,t in enumerate(tri)};N=len(tri)*3
    tt=sorted(set([Z,O,A,r]+[v for t in tri for x,y in t for v in (x,y,x+y)]))
    eq=[[Z]*N for _ in range(6*(len(tt)-1))];rhs=[];pairs=[]
    for j,T in enumerate(tri):
        for mode in range(3):
            ps=[x if mode==0 else y if mode==1 else x+y for x,y in T];qs=[y if mode==0 else x for x,y in T]
            lo,hi=min(ps),max(ps)
            if hi==lo:continue
            for k0 in range(bisect_left(tt,lo),bisect_left(tt,hi)):
                x0,x1=tt[k0:k0+2];mid=(x0+x1)/2
                edges=[]
                for a,b in [(0,1),(0,2),(1,2)]:
                    if min(ps[a],ps[b])<mid<max(ps[a],ps[b]):edges.append((a,b))
                assert len(edges)==2,(T,mode,mid,ps,edges)
                for h,x in enumerate((x0,mid,x1)):
                    lamb=[Z]*3;ends=[]
                    for a,b in edges:
                        v=(x-ps[a])/(ps[b]-ps[a]);assert 0<=v<=1
                        ends.append((1-v)*qs[a]+v*qs[b]);lamb[a]+=1-v;lamb[b]+=v
                    vals=[abs(ends[1]-ends[0])*l/2 for l in lamb]
                    for v,val in enumerate(vals):
                        if val:
                            c=3*j+v;row=6*k0+2*h
                            if mode==0:eq[row][c]+=val;eq[row+1][c]+=val
                            else:eq[row+1][c]+=val if mode==1 else -val
    for x0,x1 in zip(tt,tt[1:]):
        mid=(x0+x1)/2
        for x in (x0,mid,x1):
            low=mid<A
            rhs.extend([O if low else Z,d-x-max(Z,1-x) if low else d-r+max(Z,x-A)])
    for j,T in enumerate(tri):
        Tp=sorted([(y,x) for x,y in T]);k0=dic[tuple(Tp)]
        if j>k0:continue
        for i,(x,y) in enumerate(T):
            ip=Tp.index((y,x));pairs.append((3*j+i,3*k0+ip))
    return tri,tt,eq,rhs,pairs

def verify(tri,tt,eq,rhs,pairs,v):
    assert len(v)==len(tri)*3
    assert all(z>=0 for z in v)
    assert all(v[i]+v[j]<=1 for i,j in pairs)
    assert all(sum(a*b for a,b in zip(row,v))==b for row,b in zip(eq,rhs))
    print('EXACT PASS',len(tri),'triangles',len(tt)-1,'intervals',len(eq),'equalities',len(pairs),'pair inequalities',flush=True)
if __name__ == '__main__':
    v = [Q(F(a), F(b)) for a,b in json.loads(Path(__file__).with_name('midpoint-threshold-cert.json').read_text())]
    verify(*system(), v)

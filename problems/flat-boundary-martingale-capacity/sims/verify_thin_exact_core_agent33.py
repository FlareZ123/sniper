"""Exact polynomial mesh for the thin-isosceles switch core. Stdlib verifier."""
from fractions import Fraction as Q
from itertools import product
from math import gcd,lcm
import json,sys

class K:
    # (a+b*l+c*l^2)/d, l^3=6*l^2-2
    __slots__=('a','b','c','d')
    def __init__(self,a=0,b=0,c=0,d=1):
        if isinstance(a,K): self.a,self.b,self.c,self.d=a.a,a.b,a.c,a.d;return
        a,b,c,d=Q(a),Q(b),Q(c),Q(d)
        ds=lcm(a.denominator,b.denominator,c.denominator)*d
        den=lcm(a.denominator,b.denominator,c.denominator)
        x,y,z=a*den,b*den,c*den
        assert x.denominator==y.denominator==z.denominator==1
        # all divide by ds, clear its denominator
        x,y,z=x.numerator*ds.denominator,y.numerator*ds.denominator,z.numerator*ds.denominator
        w=ds.numerator
        if w<0:x,y,z,w=-x,-y,-z,-w
        g=gcd(gcd(gcd(abs(x),abs(y)),abs(z)),w)
        self.a,self.b,self.c,self.d=x//g,y//g,z//g,w//g
    @staticmethod
    def raw(a,b,c,d):
        r=object.__new__(K)
        if d<0:a,b,c,d=-a,-b,-c,-d
        g=gcd(gcd(gcd(abs(a),abs(b)),abs(c)),d)
        r.a,r.b,r.c,r.d=a//g,b//g,c//g,d//g
        return r
    def __bool__(self):return bool(self.a or self.b or self.c)
    def __hash__(self):return hash((self.a,self.b,self.c,self.d))
    def __eq__(self,v):
        v=K(v);return (self.a,self.b,self.c,self.d)==(v.a,v.b,v.c,v.d)
    def __neg__(self):return K.raw(-self.a,-self.b,-self.c,self.d)
    def __add__(self,v):
        v=K(v);a,b,c,d=self.a,self.b,self.c,self.d;e,f,g,h=v.a,v.b,v.c,v.d
        return K.raw(a*h+e*d,b*h+f*d,c*h+g*d,d*h)
    __radd__=__add__
    def __sub__(self,v):return self+-K(v)
    def __rsub__(self,v):return K(v)+-self
    def __mul__(self,v):
        v=K(v);a,b,c,d=self.a,self.b,self.c,self.d;e,f,g,h=v.a,v.b,v.c,v.d
        cross=b*g+c*f;top=c*g
        return K.raw(a*e-2*cross-12*top,a*f+b*e-2*top,a*g+b*f+c*e+6*cross+36*top,d*h)
    __rmul__=__mul__
    def inv(self):
        a,b,c,d=self.a,self.b,self.c,self.d
        # first row of adjugate transposed, i.e. cofactors of row 1
        x=a*(a+6*b+36*c)+2*c*(b+6*c)
        y=-b*(a+6*b+36*c)-2*c*c
        z=b*(b+6*c)-a*c
        det=a*x-2*c*y+(-2*b-12*c)*z
        assert det!=0
        return K.raw(d*x,d*y,d*z,det)
    def __truediv__(self,v):return self*K(v).inv()
    def __rtruediv__(self,v):return K(v)*self.inv()
    def __lt__(self,v):return (self-K(v)).sign()<0
    def __le__(self,v):return (self-K(v)).sign()<=0
    def __gt__(self,v):return (self-K(v)).sign()>0
    def __ge__(self,v):return (self-K(v)).sign()>=0
    def sign(self):
        if not self:return 0
        if self.b==self.c==0:return 1 if self.a>0 else -1
        lo,hi=root_box[0],root_box[1]
        while True:
            mn=self.a+self.b*(lo if self.b>=0 else hi)+self.c*(lo*lo if self.c>=0 else hi*hi)
            mx=self.a+self.b*(hi if self.b>=0 else lo)+self.c*(hi*hi if self.c>=0 else lo*lo)
            if mn>0:return 1
            if mx<0:return -1
            mid=(lo+hi)/2
            if poly(mid)<0:lo=mid
            else:hi=mid
            root_box[:]=lo,hi
    def __float__(self):return float((self.a+self.b*root_mid+self.c*root_mid*root_mid)/self.d)
    def __repr__(self):return 'K(%d,%d,%d,%d)'%(self.a,self.b,self.c,self.d)

def poly(x):return x*x*x-6*x*x+2
root_box=[Q(594338091256261,10**14),Q(594338091256263,10**14)]
assert poly(root_box[0])<0<poly(root_box[1]) and 5<root_box[0]<root_box[1]<6
root_mid=sum(root_box)/2
l=K(0,1);a=l/2;Z=K(0);O=K(1)
assert l*l*l-6*l*l+2==0 and l*l.inv()==1

def mesh():
    pts=sorted({Z,l}|{K(k) for k in range(1,6)}|{l-k for k in range(1,6)})
    slabs=[x for x in pts if x>=1]
    cells=[];verts=[]
    for i,(x0,x1) in enumerate(zip(pts[:-1],pts[1:])):
        for j,(y0,y1) in enumerate(zip(pts[:-1],pts[1:])):
            if j<i or x0+y0>=l or x1+y1<=1:continue
            for k,(z0,z1) in enumerate(zip(slabs[:-1],slabs[1:])):
                if max(x0+y0,z0)>=min(x1+y1,z1):continue
                cells.append((i,j,k,x0,x1,y0,y1,z0,z1))
                vv=[]
                for x,y in product([x0,x1],[y0,y1]):
                    if z0<=x+y<=z1:vv.append((x,y))
                for z in [z0,z1]:
                    for x in [x0,x1]:
                        if y0<=z-x<=y1:vv.append((x,z-x))
                    for y in [y0,y1]:
                        if x0<=z-y<=x1:vv.append((z-y,y))
                verts.append(vv)
    knotx=set(pts+[O,l-1,a]);knotz=set(slabs)
    for vv in verts:
        for x,y in vv:knotx.update([x,y,l-x,l-y]);knotz.add(x+y)
    knotx=sorted(knotx);knotz=sorted(knotz)
    assert knotx[0]==0 and knotx[-1]==l and knotz[0]==1 and knotz[-1]==l
    def row_vec(z,mid,which):
        vals={}
        def append(ci,x,y,w,x0,y0):
            if w<=0:return
            for j,v in [(3*ci,w),(3*ci+1,w*(x-x0)),(3*ci+2,w*(y-y0))]:
                vals[j]=vals.get(j,Z)+v
        for ci,(_,_,_,x0,x1,y0,y1,z0,z1) in enumerate(cells):
            if which=='sum':
                if not z0<mid<z1:continue
                lo=max(x0,z-y1);hi=min(x1,z-y0);x=(lo+hi)/2;y=z-x
                append(ci,x,y,(hi-lo)*(1 if x0==y0 else 2),x0,y0)
            else:
                if x0<mid<x1:
                    lo=max(y0,z0-z);hi=min(y1,z1-z);append(ci,z,(lo+hi)/2,hi-lo,x0,y0)
                if x0!=y0 and y0<mid<y1:
                    lo=max(x0,z0-z);hi=min(x1,z1-z);append(ci,(lo+hi)/2,z,hi-lo,x0,y0)
        return {k:v for k,v in vals.items() if v}
    E=[];I=[]
    for ci,(_,_,_,x0,x1,y0,y1,z0,z1) in enumerate(cells):
        if x0==y0:E.append(({3*ci+1:O,3*ci+2:-O},Z))
    for z0,z1 in zip(knotz[:-1],knotz[1:]):
        mid=(z0+z1)/2
        for z in [z0,mid,z1]:E.append((row_vec(z,mid,'sum'),O))
    for x0,x1 in zip(knotx[:-1],knotx[1:]):
        if x0>=a:continue
        mid=(x0+x1)/2
        for x in [x0,mid,x1]:
            target=a-x-2*max(Z,1-x)
            v=row_vec(x,mid,'col')
            for k,w in row_vec(l-x,l-mid,'col').items():v[k]=v.get(k,Z)-w
            E.append(({k:w for k,w in v.items() if w},target))
    for ci,(_,_,_,x0,x1,y0,y1,z0,z1) in enumerate(cells):
        for x,y in verts[ci]:
            for s in [-1,1]:
                I.append(({k:v for k,v in [(3*ci,K(s)),(3*ci+1,s*(x-x0)),(3*ci+2,s*(y-y0))] if v},K(0 if s==-1 else 1)))
    return cells,verts,E,I

def eliminate(rows,n):
    piv={}
    for rid,(row,b) in enumerate(rows):
        r=dict(row)
        while r:
            j=min(r);v=r[j]
            if j not in piv:
                z=v.inv();piv[j]=({k:w*z for k,w in r.items() if k!=j},b*z)
                break
            p,q=piv[j];del r[j];b-=v*q
            for k,w in p.items():
                ww=r.get(k,Z)-v*w
                if ww:r[k]=ww
                elif k in r:del r[k]
        else:
            if b: raise ValueError(('inconsistent row',rid,b))
    return piv

def reconstruct(piv,n,free):
    x=[None]*n
    f=[j for j in range(n) if j not in piv]
    assert len(f)==len(free)
    for j,w in zip(f,free):x[j]=K(Q(w))
    for j in sorted(piv,reverse=True):
        r,b=piv[j];x[j]=b-sum((v*x[k] for k,v in r.items()),Z)
    return x

def verify(E,I,x):
    for i,(r,b) in enumerate(E):
        assert sum((v*x[k] for k,v in r.items()),Z)==b,('eq',i)
    for i,(r,b) in enumerate(I):
        assert sum((v*x[k] for k,v in r.items()),Z)<=b,('ineq',i)

def main():
    from pathlib import Path
    cells,verts,E,I=mesh();n=3*len(cells)
    print('cells',len(cells),'eq',len(E),'ineq',len(I),'n',n,flush=True)
    path=Path(__file__).with_name('thin-exact-core-agent33-cert.json') if len(sys.argv)<2 else Path(sys.argv[1])
    cert=json.loads(path.read_text());mask=int(cert['mask'],16)
    assert mask>>len(I)==0
    piv=eliminate(E+[v for i,v in enumerate(I) if (mask>>i)&1],n)
    x=reconstruct(piv,n,cert['free']);verify(E,I,x)
    print('PASS',len(E),'equalities',len(I),'inequalities')
if __name__=='__main__':main()

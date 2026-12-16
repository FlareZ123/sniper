"""Exact core certificate for the reflected-row dual of isosceles midpoint transport.
The verifier is stdlib-only; optional --discover uses SciPy to propose a basis.
"""
from fractions import Fraction as Q
from itertools import product
from math import gcd,lcm,isqrt
from pathlib import Path
import json,sys

class K:
    __slots__=('a','b','c','d')
    def __init__(self,a=0,b=0,c=0,d=1):
        if isinstance(a,K):self.a,self.b,self.c,self.d=a.a,a.b,a.c,a.d;return
        a,b,c=Q(a)/d,Q(b)/d,Q(c)/d
        den=lcm(a.denominator,b.denominator,c.denominator)
        self.a,self.b,self.c,self.d=int(a*den),int(b*den),int(c*den),den
    @staticmethod
    def raw(a,b,c,d):
        if d<0:a,b,c,d=-a,-b,-c,-d
        g=gcd(gcd(gcd(abs(a),abs(b)),abs(c)),d)
        z=object.__new__(K);z.a,z.b,z.c,z.d=a//g,b//g,c//g,d//g;return z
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
        # M R^3 = 6 M R^2 + B R + C
        return K.raw(M*a*e+C*cross+6*C*top,
                     M*(a*f+b*e)+B*cross+(6*B+C)*top,
                     M*(a*g+b*f+c*e)+6*M*cross+(36*M+B)*top,M*d*h)
    __rmul__=__mul__
    def inv(self):
        a,b,c,d=self.a,self.b,self.c,self.d
        m00,m10,m20=M*a,M*b,M*c
        m01,m11,m21=C*c,M*a+B*c,M*(b+6*c)
        m02,m12,m22=C*(b+6*c),B*b+(6*B+C)*c,M*(a+6*b+36*c)+B*c
        x=m11*m22-m12*m21;y=m12*m20-m10*m22;z=m10*m21-m11*m20
        det=m00*x+m01*y+m02*z;assert det
        return K.raw(M*d*x,M*d*y,M*d*z,det)
    def __truediv__(self,v):return self*K(v).inv()
    def __rtruediv__(self,v):return K(v)*self.inv()
    def sign(self):
        if not self:return 0
        if not self.b and not self.c:return 1 if self.a>0 else -1
        lo,hi=root_box
        while True:
            mn=self.a+self.b*(lo if self.b>=0 else hi)+self.c*(lo*lo if self.c>=0 else hi*hi)
            mx=self.a+self.b*(hi if self.b>=0 else lo)+self.c*(hi*hi if self.c>=0 else lo*lo)
            if mn>0:return 1
            if mx<0:return -1
            mid=(lo+hi)/2
            if poly(mid)<0:lo=mid
            else:hi=mid
            root_box[:]=lo,hi
    def __lt__(self,v):return (self-K(v)).sign()<0
    def __le__(self,v):return (self-K(v)).sign()<=0
    def __gt__(self,v):return (self-K(v)).sign()>0
    def __ge__(self,v):return (self-K(v)).sign()>=0
    def __float__(self):return float((self.a+self.b*root_mid+self.c*root_mid*root_mid)/self.d)
    def __repr__(self):return 'K(%d,%d,%d,%d)'%(self.a,self.b,self.c,self.d)

def poly(x):return M*x**3-6*M*x*x-B*x-C

def divisors(n):
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            yield i
            if i*i!=n:yield n//i

def initialize(h):
    global M,B,C,root_box,root_mid,R,T,W,D,Z,O,H
    h=Q(h);assert 0<h<=1
    b=(3*h*h-6)/2;c=(h**3-3*h*h)/2;M=lcm(b.denominator,c.denominator);B=int(M*b);C=int(M*c)
    # The cubic is irreducible by the rational root test (the selected samples only).
    assert C and all(poly(Q(s*i,j)) for i in divisors(abs(C)) for j in divisors(M) for s in [-1,1])
    lo,hi=Q(5),Q(6);assert poly(lo)<0<poly(hi)
    # P' = 3M R^2 - 12M R - B is positive for R>=5 (B<0).
    assert B<0
    for _ in range(100):
        mid=(lo+hi)/2
        if poly(mid)<0:lo=mid
        else:hi=mid
    root_box=[lo,hi];root_mid=(lo+hi)/2
    R=K(0,1);H=K(h);Z=K(0);O=K(1);T=R-1;W=2*R-1+H;D=(R*R+W+H-H*H/2)/(2*R)
    assert R*R*R-6*R*R-K(Q(B,M))*R-K(Q(C,M))==0
    assert R*R.inv()==1
    assert D*R*R/2-R*R*R/6==R*W/2-H*H*(3-H)/24

def add(row,i,z):
    if z:
        w=row.get(i,Z)+z
        if w:row[i]=w
        elif i in row:del row[i]

def mesh(reflected=False):
    # All geometry and slice breakpoints are exact in Q(R).
    xx=sorted({Z,T,H/2,1-H/2}|{K(i) for i in range(1,5)})
    zz=sorted({Z,R,T,T+H,H/2,1-H/2}|{K(i) for i in range(1,6)}|({R-K(i) for i in range(1,6)} if reflected else set()))
    zz=[z for z in zz if Z<=z<=R];pol=[]
    for i,j,k in product(range(len(xx)-1),range(len(xx)-1),range(len(zz)-1)):
        a,b=xx[i:i+2];c,e=xx[j:j+2];lo,hi=zz[k:k+2]
        if hi<=a+c or lo>=b+e:continue
        V=set((x,y) for x,y in product([a,b],[c,e]) if lo<=x+y<=hi)
        for z in [lo,hi]:
            V.update((x,z-x) for x in [a,b] if c<=z-x<=e)
            V.update((z-y,y) for y in [c,e] if a<=z-y<=b)
        assert len(V)>=3
        pol.append((i,j,k,a,b,c,e,lo,hi,sorted(V)))
    dic={(i,j,k):p for p,(i,j,k,*_) in enumerate(pol)}
    tt=sorted({Z,R,T,T+H,H/2,1-H/2,O}|{v for *_,V in pol for x,y in V for v in [x,y,x+y]})
    E=[];I=[]
    def Khigh(x):
        if x<H/2:return 1+H-2*x
        if x<1-H/2:return 1+H/2-x
        if x<1:return 2*(1-x)
        return Z
    for l,h in zip(tt,tt[1:]):
        mid=(l+h)/2
        for x in [l,mid,h]:
            if mid<T:b0=O;b1=D-x-Khigh(x)
            else:
                a=R-x+(x-T)/2 if mid<T+H else R-x+H/2
                b0=Z;b1=D-T-a
            E.extend([({},b0),({},b1)])
    for p,(i,j,k,a,b,c,e,lo,hi,V) in enumerate(pol):
        p2=dic[j,i,k]
        for x,y in V:
            row={};add(row,3*p,-O);add(row,3*p+1,a-x);add(row,3*p+2,c-y);I.append((row,Z))
            if p<=p2:
                row={}
                for j0,v in [(3*p,O),(3*p+1,x-a),(3*p+2,y-c),(3*p2,O),(3*p2+1,y-c),(3*p2+2,x-a)]:add(row,j0,v)
                I.append((row,O))
        for m in range(3):
            v=[(x,y,x+y)[m] for x,y in V];pmin,pmax=min(v),max(v)
            for i0,(l,h) in enumerate(zip(tt,tt[1:])):
                if l<pmin or h>pmax:continue
                for z,x in enumerate([l,(l+h)/2,h]):
                    if m==0:u=max(c,lo-x);w=min(e,hi-x);X=x;Y=(u+w)/2
                    elif m==1:u=max(a,lo-x);w=min(b,hi-x);X=(u+w)/2;Y=x
                    else:u=max(a,x-e);w=min(b,x-c);X=(u+w)/2;Y=x-X
                    assert w>=u
                    ww=w-u;row=6*i0+2*z
                    for off,v in enumerate([ww,ww*(X-a),ww*(Y-c)]):
                        if m==0:add(E[row][0],3*p+off,v)
                        add(E[row+1][0],3*p+off,v if m<2 else -v)
    return pol,tt,E,I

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
            for k,w in p.items():add(r,k,-v*w)
        else:
            if b:raise ValueError(('inconsistent row',rid,b))
    return piv

def reconstruct(piv,n,free):
    x=[None]*n;cols=[j for j in range(n) if j not in piv]
    assert len(cols)==len(free)
    for j,w in zip(cols,free):x[j]=K(Q(w))
    for j in sorted(piv,reverse=True):
        r,b=piv[j];x[j]=b-sum((v*x[k] for k,v in r.items()),Z)
    return x

def verify(E,I,x):
    for i,(r,b) in enumerate(E):assert sum((v*x[k] for k,v in r.items()),Z)==b,('eq',i)
    for i,(r,b) in enumerate(I):assert sum((v*x[k] for k,v in r.items()),Z)<=b,('ineq',i)

def discover(h,reflected=False):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import lil_matrix
    initialize(h);pol,tt,E,I=mesh(reflected);n=3*len(pol)
    def sparse(rows):
        A=lil_matrix((len(rows),n));b=[]
        for i,(r,w) in enumerate(rows):
            for j,v in r.items():A[i,j]=float(v)
            b.append(float(w))
        return A.tocsr(),np.array(b)
    e,b=sparse(E);u,v=sparse(I)
    print('alpha',h,'cells',len(pol),'knots',len(tt),'n',n,'E/I',len(E),len(I),flush=True)
    r=linprog(np.zeros(n),A_eq=e,b_eq=b,A_ub=u,b_ub=v,bounds=(None,None),method='highs')
    print(r.message,flush=True)
    assert r.success
    for tol in [1e-8,1e-7,1e-6]:
        active=[i for i,s in enumerate(r.ineqlin.residual) if abs(s)<tol]
        print('active',len(active),'tol',tol,flush=True)
        try:piv=eliminate(E+[I[i] for i in active],n)
        except ValueError as ex:print('basis failed',str(ex)[:100]);continue
        free=[str(Q(float(r.x[j])).limit_denominator(10**8)) for j in range(n) if j not in piv]
        print('rank',len(piv),'free',len(free),flush=True)
        x=reconstruct(piv,n,free);verify(E,I,x)
        result={'alpha':str(h),'reflected':reflected,'mask':hex(sum(1<<i for i in active)),'free':free}
        print('PASS',result,flush=True);return result
    raise RuntimeError('No exact basis found')

def check(cert):
    initialize(Q(cert['alpha']));pol,tt,E,I=mesh(cert['reflected']);n=3*len(pol)
    mask=int(cert['mask'],16);assert 0<=mask<1<<len(I)
    piv=eliminate(E+[I[i] for i in range(len(I)) if mask>>i&1],n)
    x=reconstruct(piv,n,cert['free']);verify(E,I,x)
    print('PASS alpha',cert['alpha'],'cells',len(pol),'knots',len(tt),'equalities',len(E),'inequalities',len(I),'coefficients',n,flush=True)

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--discover':
        result=discover(Q(sys.argv[2]),'--reflected' in sys.argv);Path('/tmp/nearhinge_'+sys.argv[2].replace('/','_')+'.json').write_text(json.dumps(result,indent=2)+'\n')
    else:
        p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('reflected-row-core-agent33-cert.json')
        for cert in json.loads(p.read_text()):check(cert)

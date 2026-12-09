"""Exact rational reduction of the A181199 order-three recurrence.

All operations are over QQ(n); no interpolation or fitting. Run alongside
a181199_source_agent28.py, which checks the kernel, source formula, and finite
exceptional range. See the Pfaffian recurrence manuscript for all identities.
"""
from collections import Counter
from math import comb, prod
from sympy import QQ
from sympy.polys.fields import field
from a181199_source_agent28 import Ps, n as nsym

K,n=field('n',QQ)
zero,one=K(0),K(1)

def Q(a,b=1):return K(QQ(a,b))
def trim(a):
    a=list(a)
    while a and not a[-1]:a.pop()
    return a

def add(a,b):
    out=[zero]*max(len(a),len(b))
    for i,x in enumerate(a):out[i]+=x
    for i,x in enumerate(b):out[i]+=x
    return trim(out)

def scale(a,c):return trim([x*c for x in a])
def mul(a,b,limit=None):
    if not a or not b:return []
    l=len(a)+len(b)-1 if limit is None else min(len(a)+len(b)-1,limit)
    out=[zero]*l
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:l-i]):
                if i+j<l and y:out[i+j]+=x*y
    return trim(out)

def shift(a,x,limit=None):
    l=len(a) if limit is None else min(limit,len(a))
    out=[zero]*l
    for i,c in enumerate(a):
        for j in range(min(i+1,l)):
            out[j]+=c*comb(i,j)*x**(i-j)
    return trim(out)

def val(a,x):
    r=zero
    for c in reversed(a):r=r*x+c
    return r

def mono(k,c):return [zero]*k+[c] if c else []

def lin(key):return key[0]*n+key[1]
def linearprod(keys):
    a=[one]
    for key in keys:a=mul(a,[lin(key),one])
    return a

def divpoly(a,b):
    a=trim(a);b=trim(b);out=[zero]*max(0,len(a)-len(b)+1)
    assert b and b[-1]==one
    while len(a)>=len(b):
        k=len(a)-len(b);c=a[-1];out[k]=c
        for i,v in enumerate(b):a[k+i]-=c*v
        a=trim(a)
    return trim(out),a

class PF:
    def __init__(self):self.poly=[];self.poles={}
    def addpoly(self,a):self.poly=add(self.poly,a)
    def addpole(self,key,pow,c):
        if not c:return
        k=(key,pow);v=self.poles.get(k,zero)+c
        if v:self.poles[k]=v
        elif k in self.poles:del self.poles[k]
    def addterm(self,num,keys,c=one):
        if not c or not num:return
        num=scale(num,c)
        rem=[]
        for key in keys:
            z=lin(key)
            if not val(num,-z):
                num,r=divpoly(num,[z,one]);assert not r
            else:rem.append(key)
        if not rem:
            self.addpoly(num);return
        den=linearprod(rem)
        poly,rr=divpoly(num,den);self.addpoly(poly)
        if not rr:return
        for key,d in Counter(rem).items():
            z=lin(key);aa=shift(rr,-z,d);bb=[one]
            for k in rem:
                if k!=key:bb=mul(bb,[lin(k)-z,one],d)
            cs=[]
            assert bb[0]
            for j in range(d):
                cj=((aa[j] if j<len(aa) else zero)-sum((bb[i]*cs[j-i] for i in range(1,min(j+1,len(bb)))),zero))/bb[0]
                cs.append(cj);self.addpole(key,d-j,cj)
    def eval(self,x):
        return val(self.poly,x)+sum((c/(x+lin(key))**j for (key,j),c in self.poles.items()),zero)
    def empty(self):return not self.poly and not self.poles

p=n+2;z=2*n;N=n+3

def moments(D):
    M=[]
    for r in range(D+1):
        pol=add(mul([p,-one],shift(mono(r,one),one)),mul([p,one],mono(r,one)))
        assert len(pol)==r+1 and pol[r]==2*p-r
        M.append((p*(int(r==0)-1)-sum((pol[i]*M[i] for i in range(r)),zero))/pol[r])
    return M
M=moments(12)

def shift_scalar(zz,j):
    r,t=one,zero
    for h in range(j):
        u=zz+h;rho=(u-p)/(p+u+1);beta=p/(u*(u+1)*(p+u+1))
        r*=rho;t=t*rho+beta
    return r,t

def beta(i):return [(Q(-2,15),(4,4*i)),(Q(2,15),(-2,-2*i)),(Q(3,40),(3,3*i)),(Q(-3,40),(-1,-i))]
def alpha(i,k):
    return [[(Q(-3,40),(3,3*i)),(Q(1,30),(2,2*i))],[(Q(2,15),(4,4*i)),(Q(1,30),(1,i))],[(Q(3,40),(-1,-i)),(Q(-3,40),(1,i))],[(Q(-2,15),(-2,-2*i)),(Q(2,15),(2,2*i))]][k-1]

def H(i):
    h=[one]
    for j in range(i,3):h=mul(h,[(n+j)**2,zero,-one])
    return h

def Upoly(h):
    out=[]
    for j in range(1,len(h)):
        for r in range(j):out=add(out,mono(r,h[j]*(-1)**r*M[j-1-r]))
    return out

def make_RT():
    R=PF();T=[PF() for _ in range(4)]
    for i in range(4):
        print('construct shift',i,flush=True)
        q=n+i;h=H(i);u=Upoly(h);hz=shift(h,2*q);uz=shift(u,2*q);hh=mul(h,hz)
        coef=K.from_expr(Ps[i].subs(nsym,n.as_expr()))*prod((n+j for j in range(i,3)),start=one)/prod((5*n+j for j in range(5*i+1,16)),start=one)/q**3
        rn=linearprod([(1,t-2) for t in range(2*i)])
        rd=[(3,t+3) for t in range(2*i)]
        for c,key in beta(i):
            R.addterm(mul(hh,rn),[key]+rd,coef*c)
            T[0].addterm(mul(h,uz),[key],coef*c)
            for t in range(2*i):
                qn=linearprod([(1,j-2) for j in range(t+1,2*i)])
                qd=[(2,t),(2,t+1)]+[(3,j+3) for j in range(t,2*i)]
                T[0].addterm(mul(hh,qn),[key]+qd,coef*c*p)
        for k in range(1,5):
            hval=val(h,k*q);v=val(u,k*q)
            if hval:
                if k==1:
                    assert i==3;v+=one/(N*(2*N-1))
                else:
                    r,t=shift_scalar(k*n,k*i)
                    for c,key in alpha(i,k):T[k-1].addterm(h,[key],coef*c*hval*r)
                    v+=hval*t
            for c,key in alpha(i,k):T[0].addterm(h,[key],coef*c*v)
    return R,T

def reduce_R(R):
    U=mul([p,-one],[z-p,one]);V=mul([p,one],[p+z,one])
    h=PF()
    def residue(key):return R.poles.get((key,1),zero)
    def subpole(key,c):
        if not c:return
        h.addpole(key,1,c)
        R.addterm(U,[(key[0],key[1]+1)],-c)
        R.addterm(V,[key],-c)
    for j in range(-6,0):
        key=(-2,j);c=residue(key)
        subpole(key,c/val(V,-lin(key)))
    for j in range(12,0,-1):
        key=(4,j);c=residue(key)
        subpole((4,j-1),c/val(U,-lin(key)))
    for j in range(9,2,-1):
        key=(3,j);c=residue(key)
        subpole((3,j-1),c/val(U,-lin(key)))
    key=(-1,-3);c=residue(key)
    subpole(key,c/val(V,-lin(key)))
    while len(R.poly)>1:
        deg=len(R.poly)-1;c=R.poly[-1]/(4*p-deg+1);hh=mono(deg-1,c)
        h.addpoly(hh);R.addpoly(scale(add(mul(U,shift(hh,one)),mul(V,hh)),-one))
    assert R.empty(),('nonzero coupled residual',R.poly,R.poles)
    print('coupled residual identically zero',flush=True)
    return h

def J(key):
    a,j=key
    v=[zero]*6
    if a<0:
        if key==(-1,-3):
            v[0]=one/(N*(2*N-1));v[5]=-one/(2*p+1);return v
        assert a==-2 and -6<=j<=0, key
        rr,ii=shift_scalar(2*n,-j);v[0]=ii;v[1]=rr;v[4]=-2*rr;return v
    if key==(1,3):v[0]=one/(N*(2*N-1));return v
    assert a in (2,3,4) and 0<=j<=12,key
    rr,ii=shift_scalar(a*n,j);v[0]=ii;v[a-1]=rr;return v

def run():
    R,T=make_RT()
    print('R shape:',len(R.poly),list(R.poles),flush=True)
    h=reduce_R(R)
    T[0].addterm(mul([p,-one],shift(h.poly,one)),[(2,0),(2,1)],-p)
    for (key,j),c in h.poles.items():
        assert j==1
        T[0].addterm([p,-one],[(2,0),(2,1),(key[0],key[1]+1)],-p*c)
    out={}
    def addout(m,c):
        m=tuple(sorted(x for x in m if x));v=out.get(m,zero)+c
        if v:out[m]=v
        elif m in out:del out[m]
    addout((1,),p*(p+z)*h.eval(zero))
    for k,c in enumerate(J((2,1))):addout((k,),-p*(p+z+1)*h.eval(one)*c)
    C=h.poles.get(((-1,-3),1),zero)
    for k,c in enumerate(J((3,3))):addout((5,k),-C*(2*p+z+1)*c)
    for j,t in enumerate(T):
        print('reduce T',j,'degree',len(t.poly)-1,'poles',len(t.poles),flush=True)
        for i,c in enumerate(t.poly):addout((j,),c*M[i])
        for (key,order),c in t.poles.items():
            assert order==1,(j,key,order)
            for k,v in enumerate(J(key)):addout((j,k),c*v)
    assert not out,('nonzero master residual',out)
    print('all formal master coefficients identically zero',flush=True)

if __name__=='__main__':run()

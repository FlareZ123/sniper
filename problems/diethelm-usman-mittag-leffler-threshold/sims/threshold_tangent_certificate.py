#!/usr/bin/env python3
"""Independent exact-rational point/box certificate for ML threshold fold.
Only transcendental primitives are correctly rounded MPFR gamma/digamma.
All interval sums, powers, and derivative tail bounds use Fraction.
"""
from fractions import Fraction as Q
from ctypes import (Structure, c_long, c_int, c_ulong, POINTER, CDLL, c_char_p,
                    c_void_p, c_size_t, byref, string_at)
from ctypes.util import find_library
from functools import lru_cache

P = 256
N = 80
A = Q('1.5991152063230130193')
B = Q('1.5991152063230130194')
X = Q('14.00869902555538281354354371568644879398791746150110')
XL, XR = Q('14.00869'), Q('14.00871')
class Num(Structure):
    _fields_ = [('prec',c_long),('sign',c_int),('exp',c_long),('limbs',POINTER(c_ulong))]
R=POINTER(Num)
m=CDLL(find_library('mpfr'))
def fn(name,args,out=c_int):
    f=getattr(m,'mpfr_'+name); f.argtypes=args; f.restype=out; return f
init=fn('init2',[R,c_long],None)
clear=fn('clear',[R],None)
setstr=fn('set_str',[R,c_char_p,c_int,c_int])
div=fn('div',[R,R,R,c_int])
gamma=fn('gamma',[R,R,c_int])
psi=fn('digamma',[R,R,c_int])
getstr=fn('get_str',[c_void_p,POINTER(c_long),c_int,c_size_t,R,c_int],c_void_p)
free=fn('free_str',[c_void_p],None)
version=fn('get_version',[],c_char_p)
DN,UP=3,2

def exact(z):
    e=c_long(); s=getstr(None,byref(e),2,P,byref(z),0)
    assert s
    try: w=string_at(s).decode('ascii')
    finally: free(s)
    assert len(w)==P and w[0]=='1' and set(w)<=set('01')
    return Q(int(w,2))*Q(2)**(e.value-P)

@lru_cache(None)
def trans(f_name,x,mode):
    """One-sided bound at exact rational x >= 2. Both functions increasing."""
    assert x>=2 and mode in (DN,UP)
    f={'gamma':gamma,'psi':psi}[f_name]
    u,v,z=Num(),Num(),Num()
    for t in (u,v,z):init(byref(t),P)
    try:
        assert max(x.numerator.bit_length(),x.denominator.bit_length())<P
        assert setstr(byref(u),str(x.numerator).encode(),10,0)==0
        assert setstr(byref(v),str(x.denominator).encode(),10,0)==0
        div(byref(z),byref(u),byref(v),mode)
        q=exact(z)
        assert (2<=q<=x if mode==DN else x<=q)
        f(byref(z),byref(z),mode)
        return exact(z)
    finally:
        for t in (u,v,z):clear(byref(t))

@lru_cache(None)
def coeff(a,b,k):
    if k==0:return Q(1),Q(1)
    return 1/trans('gamma',b*k+2,UP),1/trans('gamma',a*k+2,DN)

def signed(acc,lo,hi,positive):
    if positive:return acc[0]+lo,acc[1]+hi
    return acc[0]-hi,acc[1]-lo

def bound(a,b,x,y,deriv):
    """Enclose F, F_x, F_alpha on [a,b] x [x,y]; all arithmetic exact.
    For k>=81, Gamma ratio <=1/(ak+2), and envelope ratio <=1/4.
    psi(s) <= log(s) <= s, so k*psi(ak+2) <=4*k^2.
    Common absolute tail envelope also covers F and F_x (x>=1).
    """
    assert Q(3,2)<=a<=b<=Q(8,5) and 1<=x<=y<=15
    assert Q(N+2,N+1)**2*y/(a*(N+1)+2)<Q(1,4)
    acc=(Q(0),Q(0))
    for k in range(N+1):
        if deriv and k==0:continue
        if deriv=='xx' and k<2:continue
        l,h=coeff(a,b,k)
        if deriv=='x':lo,hi=k*l*x**(k-1),k*h*y**(k-1)
        elif deriv=='xx':lo,hi=k*(k-1)*l*x**(k-2),k*(k-1)*h*y**(k-2)
        elif deriv=='a':
            lo=k*l*x**k*trans('psi',a*k+2,DN)
            hi=k*h*y**k*trans('psi',b*k+2,UP)
        else:lo,hi=l*x**k,h*y**k
        assert 0<=lo<=hi
        acc=signed(acc,lo,hi,k%2==(1 if deriv=='a' else 0))
    tail=Q(16,3)*(N+1)**2*y**(N+1)*coeff(a,b,N+1)[1]
    return acc[0]-tail,acc[1]+tail

def enclosed(g,lo,hi):
    assert Q(lo)<g[0]<=g[1]<Q(hi),(lo,hi,float(g[0]),float(g[1]))
    print('strict enclosure',lo,hi)

def main():
    print('MPFR',version().decode(),'precision',P,'degree',N)
    assert Q(1599,1000)<A<B<Q(8,5)
    assert XL<X<XR
    # t=X^(1/A) in (5.2,5.22): use coarse rational exponents 1.599,1.6.
    # The same enclosure applies at XL and XR and all a in [A,B].
    assert Q(26,5)**8<XL**5
    assert XR**1000<Q(261,50)**1599
    # b=-cos(theta)<delta=theta-pi/2<0.4; sin(theta)>0.92.
    assert Q(22,7)*(Q(1000,1599)-Q(1,2))<Q(2,5)
    # t_L>3.8 via cos(pi/8)<0.924 from sqrt(2)<1.415.
    assert Q(1415,1000)**2>2 and (2+Q(1415,1000))/4<Q(231,250)**2
    assert Q(314,100)*Q(9,8)/Q(231,250)>Q(19,5)
    # t_L<5.2 and t_R>5.22 from theta in (pi/2,pi/2+0.4).
    assert (Q(22,7)+Q(2,5))/Q(92,100)<Q(26,5)
    assert 2*Q(314,100)>Q(261,50)
    # q'/q is in (0,0.6) at t=X^(1/A). |F_x| <1e-40 below.
    assert Q(2,5)+Q(5,26)+5*Q('1e-40')/Q('1.8e-20')<Q(3,5)
    assert 1/Q(261,50)>5*Q('1e-40')/Q('1.8e-20')
    assert Q(8,5)*XR/Q(26,5)<5
    assert Q(3,5)*(Q(261,50)-Q(19,5))<1
    print('analytic lobe tangent constants PASS')
    enclosed(bound(A,A,X,X,''),'1.8e-20','1.9e-20')
    enclosed(bound(A,A,X,X,'x'),'-1e-40','1e-40')
    enclosed(bound(B,B,X,X,''),'-1.6e-20','-1.5e-20')
    # Signs of derivative of q at each edge of critical box: q'/C =
    # (b+1/t)F + a*x/t F_x. 0 < b+1/t < 0.6, 4 < a*x/t < 5.
    assert Q(1599,1000)*XL/Q(261,50)>4
    for z,lo,hi in [(XL,'-3e-8','-1e-8'),(XR,'1e-8','5e-8')]:
        enclosed(bound(A,B,z,z,''),'-1e-9','1e-9')
        enclosed(bound(A,B,z,z,'x'),lo,hi)
    # Parameter derivative over whole small rectangle, not at a sample.
    enclosed(bound(A,B,XL,XR,'a'),'-0.35','-0.32')
    enclosed(bound(A,B,XL,XR,'xx'),'0.0015','0.0017')
    assert Q(19)**2<Q(2)*Q('0.32')/Q('0.0017')
    assert Q(22)**2>Q(2)*Q('0.35')/Q('0.0015')
    print('PASS: independent global bracket tangent and nondegenerate fold certificate')
if __name__=='__main__':main()

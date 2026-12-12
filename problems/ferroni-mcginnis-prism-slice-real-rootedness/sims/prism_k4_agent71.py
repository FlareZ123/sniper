"""Exact certificate for all k=4 prism slices; finite samples are rational.
Floating trig values only select sample points; every claimed sign and
ordering is checked with exact integers/rationals.
"""
from fractions import Fraction as Q
from math import comb, sin, pi
from sympy import Poly, symbols, Rational, oo
x=symbols('x')

def section(a,j,n):
    p=[1]
    for _ in range(n):
        q=[0]*(len(p)+a-1)
        for i,v in enumerate(p):
            for k in range(a):q[i+k]+=v
        p=q
    return ([0]*j+p)[::a]

def coeff_lists(n):
    return [section(a,j,n) for a,j in [(4,0),(3,1),(2,1),(1,1),(2,2),(1,2),(1,3)]]

def h_coeffs(lists,a,b,c):
    d=max(map(len,lists));out=[0]*d
    for p,w in zip(lists,[1,-a,-b,-c,comb(a,2),a*b,-comb(a,3)]):
        for i,v in enumerate(p):out[i]+=v*w
    while len(out)>1 and out[-1]==0:out.pop()
    return out

def independent_counts(n,a,b,c):
    es=[]
    for m in range(n+1):
        z=4*m;count=[1]+[0]*z
        for cap in [1]*a+[2]*b+[3]*c+[4]*(n-a-b-c):
            new=[];v=0
            for i in range(z+1):
                v+=count[i]
                if i-cap*m-1>=0:v-=count[i-cap*m-1]
                new.append(v)
            count=new
        es.append(count[z])
    h=[sum((-1)**j*comb(n,j)*es[i-j] for j in range(min(n,i)+1)) for i in range(n+1)]
    while len(h)>1 and h[-1]==0:h.pop()
    return h

def ratio_certificates():
    q=Rational(707,500)
    assert q*q<2
    D=1-q*x**3+x**6;D3=1-x**4+x**8
    for expr,endpoint in [(D3**3-(1+x**3)**2*D**3,oo),
                          (D3-(1+x**3)*D,Rational(7,15)),
                          ((1+x**4)**3-(1+x)**4*(1-q*x+x*x)**3,oo)]:
        p=Poly(expr,x,domain='QQ')
        order=min(i[0] for i,v in p.terms())
        p=p.exquo(Poly(x**order,x,domain='QQ'))
        assert p.TC()>0 and p.count_roots(0,endpoint)==0
    assert Q(7,15)**3>Q(1,10)

def maximum_cube(n,p,j,c,q):
    p=Q(p);q=Q(q);c=Q(c)
    assert q>p and (3*p).denominator==(3*q).denominator==1
    return (c*n**j)**3*(p/(q-p))**int(3*p)*((q-p)/q)**int(3*q)

def analytic_bounds():
    n=80
    assert maximum_cube(n,Q(4,3),1,1,Q(n,2))<Q(3,10)**3
    assert n**3*Q(1,10)**4*Q(10,11)**n<Q(3,10)**3
    bounds=[Q(2,125),Q(11,5000),Q(1,10000),Q(1,10000),Q(1,10000)]
    for (p,j,c),b in zip([(2,1,1),(4,2,Q(1,2)),(4,1,1),(8,2,Q(1,4)),(12,3,Q(1,6))],bounds):
        assert maximum_cube(n,p,j,c,Q(2*n,3))<b**3
    assert Q(3,10)+sum(bounds)<Q(1,3)

def homogenized(p,A,B,d):
    v=0
    for j,c in enumerate(p):v+=c*A**j*B**(d-j)
    return v

def finite_samples():
    total=0;tests=0
    for n in range(8,80):
        lists=coeff_lists(n);d=3*n//4
        assert max(map(len,lists))<=d+1
        prev=Q(0)
        for l in range(1,d+1):
            if 4*l==3*n:
                assert len(lists[0])==d+1 and lists[0][-1]>0
                assert all(len(p)<d+1 for p in lists[1:])
                continue
            phi=l*pi/n
            u=Q(round(10**6*sin(phi)/sin(phi+pi/4)),10**6)
            t=-u**4
            assert t<prev;prev=t
            V,T31,T21,t1,T22,t2,t3=[homogenized(p,t.numerator,t.denominator,d) for p in lists]
            sign=(-1)**l
            for a in range(n+1):
                F=V-a*T31+comb(a,2)*T22-comb(a,3)*t3
                B=(-T21+a*t2)*(n-a);C=(-t1)*(n-a)
                assert min(sign*F,sign*(F+B),sign*(F+C))>0,(n,l,a)
                tests+=3
            total+=1
    assert (total,tests)==(2304,377622)
    print('finite phase samples',total,'vertex signs',tests,flush=True)

def finite_small():
    count=0;repeats=[]
    for n in range(2,8):
        lists=coeff_lists(n)
        for a in range(n+1):
            for b in range(n-a+1):
                for c in range(n-a-b+1):
                    if 4*n-3*a-2*b-c<=4:continue
                    h=h_coeffs(lists,a,b,c)
                    assert h==independent_counts(n,a,b,c),(n,a,b,c)
                    p=Poly.from_list(h[::-1],x)
                    assert p.TC()==1 and min(h)>=0
                    for f,mul in p.sqf_list()[1]:
                        assert f.count_roots(-oo,0)==f.degree(),(n,a,b,c,h)
                        if mul>1:repeats.append((n,a,b,c,mul,f.as_expr()))
                    count+=1
    assert count==318 and not repeats
    print('small profiles',count,'repeated factors',repeats,flush=True)
if __name__=='__main__':
    ratio_certificates();analytic_bounds();finite_small();finite_samples();print('PASS')

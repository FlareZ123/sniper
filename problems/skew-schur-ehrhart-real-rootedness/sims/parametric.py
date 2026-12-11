"""Exact parametric h* sign certificates for two-row skew Schur stretching.
No external modules. All decisions use integers/Fraction; root signs use Bernstein variation.
Run `python parametric.py FIRST LAST` (m=alphabet size-1).
"""
from math import comb,factorial,gcd,isqrt
from fractions import Fraction
from functools import reduce
import sys,time

def mul_linear(p,a,b):
    z=[0]*(len(p)+1)
    for i,c in enumerate(p):z[i]+=a*c;z[i+1]+=b*c
    return z

def product_linear(L):
    p=[1]
    for a,b in L:p=mul_linear(p,a,b)
    return p

def evalp(p,x):
    y=0
    for a in reversed(p):y=y*x+a
    return y

def translated(p,a):
    # p(a+t), ascending coefficients; Horner composition
    q=[p[-1]]
    for c in p[-2::-1]:q=mul_linear(q,a,1);q[0]+=c
    return q

def variation(a):
    last=0;v=0
    for c in a:
        if c:
            sign=1 if c>0 else -1
            if last and last!=sign:v+=1
            last=sign
    return v

def primitive(a):
    g=reduce(gcd,a)
    return [x//g for x in a] if g>1 else a

def split(a,q=1,p=2):
    # de Casteljau at q/p; both output arrays scaled by common p^degree.
    d=len(a)-1;L=[a[0]*p**d];R=[a[-1]*p**d]
    for j in range(1,d+1):
        a=[(p-q)*u+q*v for u,v in zip(a,a[1:])]
        fac=p**(d-j);L.append(a[0]*fac);R.append(a[-1]*fac)
    return primitive(L),primitive(R[::-1])

def root_intervals(f):
    """For positive-leading f, positive constant, prove all roots simple negative.
    Return ordered intervals in t=-z/(1-z), or None if count < degree.
    At a zero subdivision endpoint retry another rational split.
    """
    d=len(f)-1
    if d==0:return []
    assert f[0]>0 and f[-1]>0
    a=primitive([(-1)**i*c*factorial(i)*factorial(d-i) for i,c in enumerate(f)])
    stack=[(Fraction(0),Fraction(1),a,0)];out=[]
    while stack:
        l,u,a,depth=stack.pop();v=variation(a)
        if v==0:continue
        if v==1:
            assert a[0]*a[-1]<0
            out.append((l,u));continue
        if depth>=200:return None
        p=2
        while True:
            b,c=split(a,1,p)
            if b[-1]:break
            p+=1
            assert p<=d+2
        mid=l+(u-l)/p
        stack.append((mid,u,c,depth+1));stack.append((l,mid,b,depth+1))
    if len(out)!=d:return None
    assert all(out[i][1]<=out[i+1][0] for i in range(d-1))
    return out

def sign_points(f,tail=False):
    """Return (rational t, requested sign) strictly between all consecutive roots.
    For tail remove the simple zero at z=0; add a point before its first nonzero root.
    Endpoints t=0 and 1 handled separately by the proof.
    """
    if tail:
        assert f[0]==0 and f[1]>0
        f=f[1:]
    roots=root_intervals(f)
    if roots is None:return None
    points=[]
    if tail:
        t=roots[0][0] if roots else Fraction(1,2)
        if not t:
            # Find a positive t before the first root by Descartes variation.
            # Given all roots real/simple and isolated first root interval, a
            # positive sign inside that interval is sufficient (only one root).
            t=roots[0][1]/2
            while homogeneous_eval(f,t)<=0:t/=2
        points.append((t,-1))
    for i in range(len(roots)-1):
        t=roots[i][1]
        points.append((t,(-1)**(i+1+int(tail))))
    assert all(0<t<1 for t,_ in points)
    return points

def homogeneous_eval(f,t):
    a=t.numerator;b=t.denominator-a;d=len(f)-1
    return sum(c*(-a)**i*b**(d-i) for i,c in enumerate(f))

def h_polynomials(m,r,x):
    """h_j(y) scaled by (m!)^2, exact in the larger fringe y.
    h degree = 2m-max(floor(m/(r+x)), [x=1]).
    """
    d=2*m;s=max(m//(r+x),int(x==1));h=d-s
    vals=[]
    for n in range(d+1):
        A=1;R=1
        for i in range(1,m+1):A*=((r+x)*n+i);R*=r*n+i-1
        P=product_linear([(r*n+i,n) for i in range(1,m+1)])
        Q=product_linear([((r+x)*n+i+1,n) for i in range(1,m+1)])
        vals.append([A*a-R*b for a,b in zip(P,Q)])
    H=[]
    for j in range(d+1):
        v=[0]*(m+1)
        for i in range(j+1):
            c=(-1)**i*comb(d+1,i)
            for k,b in enumerate(vals[j-i]):v[k]+=c*b
        H.append(v)
    assert all(not any(row) for row in H[h+1:]),(m,r,x,h)
    assert H[0]==[factorial(m)**2]+[0]*m
    return H[:h+1]

def sign_polynomials(H,points):
    h=len(H)-1;m=len(H[0])-1;out=[]
    for t,sign in points:
        a=t.numerator;b=t.denominator-a
        weights=[sign*(-a)**i*b**(h-i) for i in range(h+1)]
        p=[sum(w*row[k] for w,row in zip(weights,H)) for k in range(m+1)]
        out.append(primitive(p))
    return out

def tail_cert(P,Y):
    return all((q:=translated(p,Y))[0]>0 and min(q)>=0 for p in P)

def bern_positive(p,L,U):
    if L==U:return evalp(p,L)>0
    q=translated(p,L);d=len(q)-1
    q=[a*(U-L)**i*factorial(i)*factorial(d-i) for i,a in enumerate(q)]
    # scaled Bernstein control points, d! b_i = sum q_j*C(i,j)
    return q[0]>0 and sum(q[j]*comb(d,j) for j in range(d+1))>0 and all(sum(q[j]*comb(i,j) for j in range(i+1))>=0 for i in range(1,d))

def certify(m,r,x):
    H=h_polynomials(m,r,x)
    f=[row[-1] for row in H]
    if f[-1]<=0 or f[1]<=0:return ('tail-degenerate',f)
    pts=sign_points(f,True)
    if pts is None:return ('tail-nonreal-or-multiple',f)
    P=sign_polynomials(H,pts)
    assert all(p[-1]>0 for p in P)
    Y=x
    while not tail_cert(P,Y):
        Y*=2
        if Y>2**30:return ('tail-threshold',Y)
    stack=[(x,Y-1)] if Y>x else []
    blocks=0;singletons=0;tests=0
    while stack:
        L,U=stack.pop();y=(L+U)//2
        vals=[evalp(row,y) for row in H]
        if vals[-1]<=0:return ('bad-degree',y,vals)
        pts=sign_points(vals)
        tests+=1
        if pts is None:return ('finite-nonreal-or-multiple',y,vals)
        P=sign_polynomials(H,pts)
        if all(bern_positive(p,L,U) for p in P):
            blocks+=1;singletons+=int(L==U)
        else:
            assert L<U
            stack.extend([(L,y),(y+1,U)])
    return ('OK',Y,blocks,singletons,tests)

def run_m(m):
    families=0;magic=0;blocks=0;singles=0;tests=0;ymax=0;fail=[];t=time.time()
    # r>=m-1 via magic positivity; if r<m-1 and x,y>=4(m-r),
    # coefficientwise absolute dominance proves magic positivity.
    for r in range(1,m-1):
        for x in range(1,4*(m-r)):
            if magic_all_y(m,r,x):
                magic+=1;continue
            out=certify(m,r,x)
            if out[0]!='OK':
                fail.append((r,x,out));print('FAIL',m,r,x,out[0],str(out[1:])[:200],flush=True);continue
            _,Y,B,S,T=out;families+=1;blocks+=B;singles+=S;tests+=T;ymax=max(ymax,Y)
    print('m',m,'magic',magic,'families',families,'blocks',blocks,'singleton',singles,'tests',tests,'maxY',ymax,'fail',len(fail),'seconds',round(time.time()-t,3),flush=True)
    return fail

def magic_all_y(m,r,x):
    # bivariate power coefficients of (1-t)^(2m)*(m!)^2 L(t/(1-t), x+u)
    def mul3(p,a,b,c):
        q=[[0]*(len(p[0])+int(c!=0)) for _ in range(len(p)+1)]
        for i,row in enumerate(p):
            for j,v in enumerate(row):
                q[i][j]+=a*v;q[i+1][j]+=b*v
                if c:q[i+1][j+1]+=c*v
        return q
    P=[[1]];Q=[[1]]
    for i in range(1,m+1):
        P=mul3(mul3(P,i,r+x-i,0),i,r+x-i,1)
        Q=mul3(mul3(Q,i+1,r+2*x-i-1,1),i-1,r-i+1,0)
    return all(a>=b for row1,row2 in zip(P,Q) for a,b in zip(row1,row2))

if __name__=='__main__':
    a=int(sys.argv[1]) if len(sys.argv)>1 else 3;b=int(sys.argv[2]) if len(sys.argv)>2 else a
    fail=[]
    for m in range(a,b+1):fail.extend((m,*f) for f in run_m(m))
    if fail:sys.exit(1)

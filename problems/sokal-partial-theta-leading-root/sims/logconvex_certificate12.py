"""Exact rational certificate for log-convexity of Sokal's leading root.
Python standard library only. See companion proof for analytic justification.
"""
from fractions import Fraction as Q
from math import gcd
from functools import lru_cache

RS = Q(2, 5)       # root separation disk
RT = Q(9, 5)       # t=q*xi circle
R = Q(9, 25)       # outer coefficient contour = 0.36


def exp(j):
    return (j-1)*(j-2)//2


def cmul(a,b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def cpowers(z,n):
    p=[(1,0)]
    for i in range(n): p.append(cmul(p[-1],z))
    return p


@lru_cache(maxsize=None)
def circle(rad, quadrant, u):
    """Integer triple for rad * i^quadrant * (1-u^2+2iu)/(1+u^2)."""
    a,b=u.numerator,u.denominator
    x,y=rad.numerator*(b*b-a*a),rad.numerator*2*a*b
    d=rad.denominator*(a*a+b*b)
    for _ in range(quadrant): x,y=-y,x
    g=gcd(gcd(x,y),d)
    return x//g,y//g,d//g


def sep_polynomial(q,t):
    """Return exact numerator real, imaginary and common denominator of P7."""
    a,b,d=q; c,h,f=t
    qp=cpowers((a,b),15); tp=cpowers((c,h),7)
    dp=[d**k for k in range(16)]; fp=[f**k for k in range(8)]
    x=y=0
    for j in range(8):
        e=exp(j)
        X,Y=cmul(qp[e],tp[j]); w=(-1)**j*dp[15-e]*fp[7-j]
        x+=w*X; y+=w*Y
    return x,y,dp[15]*fp[7]


def greater_modulus(v,b):
    x,y,d=v
    return (x*x+y*y)*b.denominator**2 > (d*b.numerator)**2


def certify_separation():
    # |dP7/dq|<14 and |dP7/dt|<11 on closed bidisk.
    assert 1+sum(exp(j)*RS**(exp(j)-1)*RT**j for j in range(3,8))<14
    assert 1+2*RT+sum(j*RS**exp(j)*RT**(j-1) for j in range(3,8))<11
    tail=RS**exp(8)*RT**8/(1-RS**7*RT)
    assert tail<Q(1,10**6)
    # At t=-RT, homotopy from t^2-t is nonvanishing throughout |q|<=RS.
    assert RS+sum(RS**exp(j)*RT**j for j in range(3,8))+tail<RT**2+RT
    count=0; maxdepth=0
    for i in range(4):
      for j in range(4):
        todo=[(Q(0),Q(1),Q(0),Q(1),0)]
        while todo:
          a,b,c,d,dep=todo.pop()
          count+=1; maxdepth=max(maxdepth,dep)
          u=(a+b)/2; v=(c+d)/2
          val=sep_polynomial(circle(RS,i,u),circle(RT,j,v))
          qerr=14*RS*(b-a); terr=11*RT*(d-c)
          if greater_modulus(val,qerr+terr+Q(1,10**6)):
            continue
          assert dep<40, (i,j,a,b,c,d,val)
          if qerr>=terr:
            todo.extend([(a,u,c,d,dep+1),(u,b,c,d,dep+1)])
          else:
            todo.extend([(a,b,c,v,dep+1),(a,b,v,d,dep+1)])
    print('separation cells:',count,'max depth:',maxdepth,flush=True)


def mul(a,b,n):
    out=[0]*n
    for i,x in enumerate(a[:n]):
        if x:
            for j,y in enumerate(b[:n-i]):
                if y: out[i+j]+=x*y
    return out


def shift_add(out,a,k,scale=1):
    for i,x in enumerate(a[:len(out)-k]): out[i+k]+=scale*x


def eval_F(t,n):
    """Return truncated F and F_t as integer series of length n."""
    f=[0]*n; g=[0]*n
    if n>1: f[1]=1
    p=[1]+[0]*(n-1)
    j=1
    while exp(j)<n:
        v=exp(j)
        s=(-1)**j
        shift_add(g,p,v,j*s)
        p=mul(p,t,n-v)+[0]*v if v else mul(p,t,n)
        # p is accurate up to degree n-v-1; exp(j) is nondecreasing.
        shift_add(f,p,v,s)
        j+=1
    return f,g


def invert(a,n):
    assert a[0] in (-1,1)
    b=[a[0]]
    while len(b)<n:
        m=min(2*len(b),n)
        ab=mul(a,b,m)
        e=[-x for x in ab]; e[0]+=2
        b=mul(b,e,m)
    return b


def root(initial,n):
    t=[initial]
    while len(t)<n:
        m=min(2*len(t),n)
        t=t+[0]*(m-len(t))
        f,g=eval_F(t,m)
        u=mul(f,invert(g,m),m)
        t=[x-y for x,y in zip(t,u)]
    assert all(x==0 for x in eval_F(t,n)[0])
    return t


def polynomial_at(a,z):
    v=Q(0)
    for x in reversed(a):v=v*z+x
    return v


def complex_poly(a,z):
    """Evaluate real rational coefficient polynomial at rational complex z."""
    x,y,d=z
    a0=a1=Q(0); x=Q(x,d); y=Q(y,d)
    for c in reversed(a): a0,a1=a0*x-a1*y+c,a0*y+a1*x
    return a0,a1


def schur_count(a):
    """Root count in unit disk given no boundary roots; each step by Rouche."""
    a=[Q(x) for x in a]; count=0
    while len(a)>1:
        while len(a)>1 and a[-1]==0:a.pop()
        if len(a)==1:break
        if a[0]==0:
            a=a[1:]; count+=1; continue
        assert abs(a[0])!=abs(a[-1])
        ar=a[::-1]
        if abs(a[0])>abs(a[-1]):
            b=[a[0]*x-a[-1]*y for x,y in zip(a,ar)]
            assert b[-1]==0; a=b[:-1]
        else:
            b=[a[-1]*x-a[0]*y for x,y in zip(a,ar)]
            assert b[0]==0; a=b[1:]; count+=1
        z=next(x for x in a if x)
        a=[x/z for x in a]
    return count


def certify_disc():
    # Separation makes D=(t0-t1)^2 analytic in |q|<RS, |D|<=4RT^2.
    n=121
    t0=root(0,n); t1=root(1,n)
    diff=[x-y for x,y in zip(t0,t1)]
    D=mul(diff,diff,n)
    assert D[:7]==[1,-2,-1,-4,-7,-16,-29],D[:7]
    tail=4*RT**2*(R/RS)**n/(1-R/RS)
    err=sum(abs(D[k])*R**k for k in range(7,n))+tail
    print('D versus degree-six truncation bound:',float(err),flush=True)
    assert err<Q(1,5)
    P=D[:7]
    derivative=sum(k*abs(P[k])*R**(k-1) for k in range(1,len(P)))
    # Prove |P|>1/4 on the full outer q circle using rational arcs.
    cells=0
    for quadrant in range(4):
      todo=[(Q(0),Q(1),0)]
      while todo:
        a,b,dep=todo.pop(); cells+=1
        v=complex_poly(P,circle(R,quadrant,(a+b)/2))
        bound=Q(1,4)+derivative*R*(b-a)
        if v[0]**2+v[1]**2>bound**2:continue
        assert dep<30
        m=(a+b)/2;todo.extend([(a,m,dep+1),(m,b,dep+1)])
    assert schur_count([a*R**k for k,a in enumerate(P)])==1
    print('discriminant arc cells:',cells,'Schur count=1',flush=True)
    # D is real on the real axis. Establish 0.30<rho<0.31.
    for x,sign in [(Q(3,10),1),(Q(31,100),-1)]:
        e=4*RT**2*(x/RS)**n/(1-x/RS)
        assert sign*polynomial_at(D,x)>e
    # For both intervals used in moment lower bound, show D(x)<-1/100.
    for a,b in [(Q(311,1000),Q(312,1000)),(Q(313,1000),Q(314,1000))]:
        up=sum(c*(b if c>=0 else a)**k for k,c in enumerate(D))
        e=4*RT**2*(b/RS)**n/(1-b/RS)
        print('D interval upper bound:',float(up+e),flush=True)
        assert up+e<-Q(1,100)
    return D


def certify_moments_and_finite():
    # |xi|<=RT/R=5 on contour. rho>0.3, mu mass <= 1.
    # mu(I),mu(J) >= width*0.1/(2*pi*(.314)^2)>1/10000;
    # |1/s-1/t|>= 1/.312-1/.313 > 1/100.
    Imax=Q(312,1000); Jmin=Q(313,1000); Jmax=Q(314,1000)
    assert Q(1,1000)*Q(1,10)/(2*Q(22,7)*Jmax**2)>Q(1,10000)
    assert 1/Imax-1/Jmin>Q(1,100)
    # Delta m_n >= 10^-12 * (Imax*Jmax)^(-(n-1)).
    # Error <= 500 * (R*0.30)^(-n), as detailed in proof.
    base=R*Q(3,10)/(Imax*Jmax)
    assert base>1
    N=500
    assert Q(1,10**12)*Imax*Jmax*base**N>500
    print('all n >=',N,'certified by moment margin',flush=True)
    t=root(0,N+2)
    a=t[1:]
    assert a[:10]==[1,1,2,4,9,21,52,133,351,948]
    for k in range(1,N):
        v=a[k-1]*a[k+1]-a[k]**2
        assert v>=0,(k,v)
        assert (v==0)==(k==2),(k,v)
    print('exact log-convexity verified at n=1..',N-1,flush=True)


if __name__=='__main__':
    certify_separation()
    certify_disc()
    certify_moments_and_finite()

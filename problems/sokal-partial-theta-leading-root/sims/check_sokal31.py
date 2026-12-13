"""Independent exact certificates for Sokal 1.4--1.6.
No external libraries or floating point. Coefficient-by-coefficient implicit
recurrence (not Newton), Euler logarithmic recurrence, independent bounds.
"""
from fractions import Fraction as Q
from math import comb, isqrt


def theta_xi(N):
    # xi=1+sum_{j>=2}(-1)^j z^{j(j-1)/2}xi^j. All RHS coefficients
    # needed at degree n have degree <n. Store each power independently.
    J=(1+isqrt(1+8*N))//2
    powers=[[1]+[0]*N for _ in range(J+1)]
    a=powers[1]
    for n in range(1,N+1):
        a[n]=sum((-1)**j*powers[j][n-j*(j-1)//2]
                 for j in range(2,J+1) if j*(j-1)//2<=n)
        for j in range(2,J+1):
            powers[j][n]=sum(a[i]*powers[j-1][n-i] for i in range(n+1))
    return a


def inverse(a):
    assert a[0]==1
    b=[1]
    for n in range(1,len(a)):
        b.append(-sum(a[j]*b[n-j] for j in range(1,n+1)))
    return b


def euler(a):
    # b=z A'/A, b_n=sum_{d|n} d c_d. Exact integral division.
    N=len(a)-1
    b=[0]*(N+1); c=[0]*(N+1)
    for n in range(1,N+1):
        b[n]=n*a[n]-sum(a[n-i]*b[i] for i in range(1,n))
        s=b[n]-sum(d*c[d] for d in range(1,n) if n%d==0)
        c[n],r=divmod(s,n)
        assert r==0
    return c


def delta(x,k):
    return [sum((-1)**(k-j)*comb(k,j)*x[i+j] for j in range(k+1))
            for i in range(len(x)-k)]


def corrections(n):
    # exact rational absolute correction majorant of A12
    return sum((Q(comb(4,j)*((n-j)//d+1), (n+1)*2**(n-(n-j)//d))
               for d in range(2,n+1) for j in range(5) if (n-j)%d==0),Q(0))


def finite_necklaces():
    a=theta_xi(80)
    assert a[:10]==[1,1,2,4,9,21,52,133,351,948]
    c=euler(a)
    cp=euler([1]+[-x for x in inverse(a)[1:]])
    p=euler([2**n for n in range(81)])
    assert c[1:13]==[1,1,2,4,10,23,61,157,426,1163,3253,9172]
    assert delta(c[1:13],4)==[3,0,15,15,82,180,590,1591]
    assert delta(p[9:28],4)==[66,6,164,133,468,605,1588,2433,5496,9543,19728,36269,72658,136980,270126]
    assert all(0<=corrections(n)<1 for n in range(5,20))
    assert 16*19<2**10 and 16*20<2**11
    assert cp[1:6]==[1,0,0,1,2]
    for k in range(5):
        v=delta(c[1:],k)
        assert all(x>0 if k in (0,2) else x>=0 for x in v)
    assert [i+1 for i,x in enumerate(delta(c[1:],4)) if not x]==[2]
    assert [i+1 for i,x in enumerate(delta(cp[1:],2)) if not x]==[3]
    assert all(x>=0 for x in delta(cp[1:],2))
    assert all(cp[n+1]>=2*cp[n] for n in range(2,80))
    print('1.4,1.5: exact exceptions, correction bounds and prefixes PASS',flush=True)


def other_branch(N):
    # F(z,t)=z-t+t^2+sum_{j>=3}(-1)^j z^e(j)t^j, t(0)=1.
    # t_n = -[known terms]; -t+t^2 has derivative 1 at constant 1.
    J=(3+isqrt(1+8*N))//2
    p=[[1]+[0]*N for _ in range(J+1)]; t=p[1]
    for n in range(1,N+1):
        t[n]=-(int(n==1)+sum(t[i]*t[n-i] for i in range(1,n))+
               sum((-1)**j*p[j][n-(j-1)*(j-2)//2] for j in range(3,J+1)
                   if (j-1)*(j-2)//2<=n))
        for j in range(2,J+1):
            p[j][n]=sum(t[i]*p[j-1][n-i] for i in range(n+1))
        assert p[2][n]-t[n]+int(n==1)+sum((-1)**j*p[j][n-(j-1)*(j-2)//2]
                   for j in range(3,J+1) if (j-1)*(j-2)//2<=n)==0
    return t


def finite_discriminant():
    N=120
    t0=[0]+theta_xi(N-1); t1=other_branch(N)
    v=[x-y for x,y in zip(t0,t1)]
    D=[sum(v[i]*v[n-i] for i in range(n+1)) for n in range(N+1)]
    assert D[:7]==[1,-2,-1,-4,-7,-16,-29]
    T=Q(2,5); Y=Q(9,5); R=Q(9,25)
    def tail(x): return 4*Y**2*(x/T)**(N+1)/(1-x/T)
    def value(x): return sum(c*x**n for n,c in enumerate(D))
    assert sum(abs(D[n])*R**n for n in range(7,N+1))+tail(R)<Q(1,5)
    assert value(Q(3,10))>tail(Q(3,10))
    assert -value(Q(31,100))>tail(Q(31,100))
    for a,b in [(Q(311,1000),Q(312,1000)),(Q(313,1000),Q(314,1000))]:
        assert sum(c*(b if c>=0 else a)**n for n,c in enumerate(D))+tail(b)<-Q(1,100)
    # Independent derivative estimate used for the positive-density lower bound.
    a,b=Q(3,10),Q(8,25); u=b/T
    derivative_tail=4*Y**2/T*u**N*((N+1)-N*u)/(1-u)**2
    assert sum(n*c*(b if c>=0 else a)**(n-1) for n,c in enumerate(D) if n)+derivative_tail<-5
    # Jacobi separation at the exact A12 radius (the winding argument is in prose).
    Q0=(1-T)*(1-T*T)*(1-T**3)*(1-T**4/(1-T))
    X=(Y/T-1)*(Y-1)*(1-Y*T)*(1-Y*T*T)*(1-Y*T**3)*(1-Y*T**4/(1-T))
    V=1-T*T/(Y*(1-T))
    tail_neg=(T*T/Y)/(1-T**3/Y)
    assert Q0>0 and X>0 and V>0 and Q0*X*V>tail_neg
    # Independent degree-six count by a rational polygon with 512 vertices.
    P=D[:7]; der=sum(abs(P[j])*j*R**(j-1) for j in range(1,7))
    def complex_mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
    vertices=[]
    for k in range(4):
        for j in range(128):
            u=Q(j,128); z=(R*(1-u*u)/(1+u*u),2*R*u/(1+u*u))
            for _ in range(k): z=(-z[1],z[0])
            v=(Q(0),Q(0))
            for c in P[::-1]:
                x,y=complex_mul(v,z); v=(x+c,y)
            # whole arc |P|>1/4 by chord bound at starting point
            assert v[0]**2+v[1]**2>(Q(1,4)+der*2*R/128)**2
            vertices.append(v)
    winding=0
    for (a,b),(c,d) in zip(vertices,vertices[1:]+vertices[:1]):
        if b<=0<d:
            if a*d-c*b>0: winding+=1
        elif d<=0<b:
            if a*d-c*b<0: winding-=1
    assert winding==1
    print('1.6: independent recurrence, all discriminant bounds, winding PASS',flush=True)


def finite_logconvex():
    a=theta_xi(500)
    zeros=[]
    for n in range(1,500):
        d=a[n-1]*a[n+1]-a[n]**2
        assert d>=0
        if d==0: zeros.append(n)
    assert zeros==[2]
    B=Q(108000,97968)
    assert B>1 and Q(97968,10**18)*B**500>500
    print('1.6: independent exact 499 inequalities and uniform tail margin PASS',flush=True)
    # A31 higher Hankel minors: constants for the uniform all-offset theorem.
    assert Q(31,100)/Q(97,100)<Q(8,25)
    assert Q(1,200)>Q(1,15)**2
    assert Q(31,36)/Q(97,100)==Q(775,873)
    assert 2*775**6<873**6
    assert 24000<2**15 and 480<2**9
    # This one exact finite minor disproves unshifted TP_3.
    assert a[1]*(a[3]*a[5]-a[4]**2)-a[2]*(a[2]*a[5]-a[3]*a[4])+a[3]*(a[2]*a[4]-a[3]**2)==-1
    print('uniform all-offset Hankel theorem: scalar constants and negative 3x3 witness PASS',flush=True)

if __name__=='__main__':
    finite_necklaces()
    finite_discriminant()
    finite_logconvex()

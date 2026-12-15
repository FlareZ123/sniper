#!/usr/bin/env python3
"""Uniform strict convexity in fractional order for every t>=26.
Assumes prior exact forcing-shape and interpolation sup-norm certificates.
Exact rational/fixed-point inequalities, no numerical quadrature.
"""
from global_contacts_agent53 import I,Q,PI,Z3,exp_neg,factorial

T=26;N=14;theta=Q(3,4);theta2=Q(7,8)

def zeta(n):
    if n==2:return PI**2/6
    if n==3:return Z3
    K=512
    a=sum((I(Q(1,k**n)) for k in range(1,K+1)),I(0))
    return a+I(Q(1,(n-1)*(K+1)**(n-1)),Q(1,(n-1)*K**(n-1)))
Z={n:zeta(n) for n in range(2,N+2)}
M=[]
for k in range(N):
    v=2*(k+1)*Z[k+2]-(k+3)-Q(k+1,12)
    if k>=2:
        v+=sum(((j+1)*(k-1-j)*Z[j+2]*Z[k-j] for j in range(k-1)),I(0))-(k-1)*k*Z[k+1]
    v*=factorial(k);assert v.pos();M.append(v)

def gamma_tail(m,a):
    return exp_neg(a)*sum((Q(factorial(m),factorial(k))*a**k for k in range(m+1)),Q(0))

# c_n(z)=(z)_n/n!, coefficient derivatives nonnegative and
# c_n(1)=1, c_n'(1)=H_n, c_n''(1)<=H_n^2.
H=[Q(0)]
for n in range(1,N+1):H.append(H[-1]+Q(1,n))
S0=1/(1-theta);S1=theta/(1-theta)**2;S2=theta*(1+theta)/(1-theta)**3
C=[S0,H[N]*S0+S1/(N+1),H[N]**2*S0+2*H[N]*S1/(N+1)+S2/(N+1)**2]

def errors(m,c,abs_moment):
    a=theta*T;b=theta2*T
    out=[]
    # all expressions below are errors times t^2, maximal at t=T=26.
    for j in range(3):
        bulk=C[j]*abs_moment/T**(N-2)
        omitted=sum(((H[n]**j if j else 1)*gamma_tail(n+m,a)/(c*T**n) for n in range(N)),I(0))*T**2
        subtract=I(T**(m+3)*4*Q(7,5)**j/c)*exp_neg(T)
        first=8*Q(21,10)**j*gamma_tail(m,a)*T**2/c
        lj=[Q(1),Q(21,10)+1,Q(21,10)**2+2*Q(21,10)+2][j]/8
        last=T**4*b**m*exp_neg(b)*lj/c
        out.append(bulk+omitted+subtract+first+last)
    return out
# f(t)<0 for t>=27/4; |f|,|f'|<=t^3 e^-t/6 for t>=15.
# Integral |f|s^N = N M_{N-1}+2 integral f_+ s^N, sup f<1/10.
Ef=errors(3,6,N*M[N-1]+Q(1,5)*Q(27,4)**(N+1)/(N+1))
Eg=errors(1,1,I(factorial(N+1)))
print('scaled regularized-moment errors f',Ef,'g',Eg,flush=True)

# normalized p=-B_f, d=B_g, z=1-nu. Taylor coefficients of c_n in z.
def coeffs(z):
    c=[(I(1),I(0),I(0))]
    for n in range(1,N):
        a,b,d=c[-1];w=z+n-1
        c.append((a*w/n,(b*w+a)/n,(d*w+2*b)/n))
    return c

def quantities(z,x):
    c=coeffs(z)
    # p/x, p_z/x, p_zz/x^2; d, d_z/x, d_zz/x^2
    p=[];d=[]
    for j in range(3):
        sp=1 if j<2 else 2;sd=j
        pp=sum((c[n][j]*n*M[n-1]*x**(n-sp) for n in range(max(1,sp),N)),I(0))
        dd=sum((c[n][j]*factorial(n+1)*x**(n-sd) for n in range(sd,N)),I(0))
        p.append(pp.widen(Ef[j]*x**(2-sp)))
        d.append(dd.widen(Eg[j]*x**(2-sd)))
    return p,d

def pred(zl,zh,xl,xh):
    z=I(zl,zh);x=I(xl,xh);nu=1-z
    (p,pz,pzz),(d,dz,dzz)=quantities(z,x)
    if not ((d-Q(1,2)).pos() and (d-2).neg()):return False
    # u=p_actual/d. u_z/x and u_zz/x^2 numerator.
    uz=pz*d-x*p*dz
    uzz=pzz*d**2-2*pz*dz*d-x*p*dzz*d+2*x*p*dz**2
    # B=A_t+nu*d, with A_t=t^2 e^-t<1, B<3.
    Bp=d-nu*x*dz
    Bpp_scaled=-2*dz+nu*x*dzz
    return (uz.pos() and uzz.pos() and (Bp-Q(1,2)).pos() and Bpp_scaled.neg()
        and (x*uz/d**2-1).neg() and (x*p/d-1).neg())

def main():
    todo=[(Q(0),Q(1),Q(0),Q(1,T))];n=0
    while todo:
        zl,zh,xl,xh=todo.pop()
        if pred(zl,zh,xl,xh):n+=1;continue
        assert zh-zl>Q(1,10**6) or T*(xh-xl)>Q(1,10**6),(zl,zh,xl,xh,quantities(I(zl,zh),I(xl,xh)))
        if zh-zl>=T*(xh-xl):
            m=(zl+zh)/2;todo.extend(((zl,m,xl,xh),(m,zh,xl,xh)))
        else:
            m=(xl+xh)/2;todo.extend(((zl,zh,xl,m),(zl,zh,m,xh)))
    print('UNIFORM TAIL R_NUNU POSITIVITY PASSED',n,'closed boxes',flush=True)
if __name__=='__main__':main()

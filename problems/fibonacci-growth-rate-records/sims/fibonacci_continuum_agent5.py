#!/usr/bin/env python3
"""Diagnostics for the continuous Fibonacci weighted-fold profile.
Exact Q(phi) arithmetic for positions/boundary identities; log values use
floating arithmetic ONLY for illustration and convergence diagnostics.
No finite numerical test is a premise of the analytic theorem.
"""
from dataclasses import dataclass
from fractions import Fraction as Q
from math import sqrt, log, log1p, exp
from random import Random

@dataclass(frozen=True)
class A:
    a: Q = Q(0)
    b: Q = Q(0)
    def __post_init__(self):
        object.__setattr__(self,"a",Q(self.a));object.__setattr__(self,"b",Q(self.b))
    def __add__(self, x):
        x = cv(x); return A(self.a+x.a, self.b+x.b)
    __radd__=__add__
    def __neg__(self): return A(-self.a,-self.b)
    def __sub__(self,x): return self+-cv(x)
    def __rsub__(self,x): return cv(x)+-self
    def __mul__(self,x):
        x=cv(x); return A(self.a*x.a+self.b*x.b,
                          self.a*x.b+self.b*x.a+self.b*x.b)
    __rmul__=__mul__
    def __truediv__(self,x):
        x=cv(x); norm=x.a*x.a+x.a*x.b-x.b*x.b
        if not norm: raise ZeroDivisionError
        return self*A((x.a+x.b)/norm,-x.b/norm)
    def __rtruediv__(self,x):return cv(x)/self
    def __pow__(self,n):
        if n<0:return (A(1)/self)**(-n)
        z=A(1);w=self
        while n:
            if n&1:z=z*w
            w=w*w;n//=2
        return z
    def sign(self):
        # 2(a+b*phi)=(2a+b)+b*sqrt(5), sign via rational comparison.
        u,v=2*self.a+self.b,self.b
        if not u:return (v>0)-(v<0)
        if not v:return (u>0)-(u<0)
        if (u>0)==(v>0):return (u>0)-(u<0)
        t=u*u-5*v*v
        return ((t>0)-(t<0))*((u>0)-(u<0))
    def __lt__(self,x):return (self-cv(x)).sign()<0
    def __le__(self,x):return (self-cv(x)).sign()<=0
    def __float__(self):
        # avoid cancellation for small phi powers via rationalized evaluation
        u,v=2*self.a+self.b,self.b
        if u*v<0:
            return float(u*u-5*v*v)/(2*(float(u)-float(v)*sqrt(5)))
        return (float(u)+float(v)*sqrt(5))/2

def cv(x):return x if isinstance(x,A) else A(Q(x))
phi=A(0,1)
cs={k:phi**(-k) for k in range(-4,181)}
c=cs.__getitem__

def admissible(x,k,kind):
    if kind=='U':return c(k+1)<=x<=c(k-1)/2
    return c(k)/2<=x<=c(k+1)

def fold_geom(x,k,kind):
    assert admissible(x,k,kind),(x,k,kind)
    if kind=='U':return c(k)-x,{k:2*x-c(k)}
    y=x-c(k+2)
    return y,{k:2*y-c(k+3),k+1:c(k+1)-2*y}

def la(a,b):
    m=max(a,b);return m+log1p(exp(-abs(a-b)))

def step(x,k,kind,w,tropical=False):
    y,coeff=fold_geom(x,k,kind)
    get=lambda i:w.get(i,0.)
    cost=sum(float(v)*get(i) for i,v in coeff.items())
    update=max if tropical else la
    z=w.copy();z[k+3]=update(get(k+3),2*get(k+1)-get(k))
    if kind=='L':z[k+4]=update(get(k+4),2*get(k+2)-get(k+1))
    return y,z,cost

def profile(x,stop=44,w=None,tropical=False,policy=0):
    """Finite prefix; exact geometric choices. At ties choose either policy."""
    x=cv(x);w={} if w is None else w.copy();total=0.;k=-2
    if x==A():return total
    while True:
        while c(k)>2*x:k+=1
        # at a largest-target tie, policy 1 chooses the lower target
        if 2*x==c(k) and policy:k+=1
        if k>=stop:return total
        if x>c(k+1):kind='U'
        elif x<c(k+1):kind='L'
        else:kind='L' if policy else 'U'
        x,w,p=step(x,k,kind,w,tropical);total+=p
        k+=1 if kind=='U' else 2


def discrete_log(n,j):
    F=[0,1]
    for _ in range(j+3):F.append(F[-1]+F[-2])
    w={};total=0.
    get=lambda s:w.get(s,0.)
    s=j+1
    while n>=4:
        while F[s]>2*n:s-=1
        f,g,h,i=F[s],F[s-1],F[s-2],F[s-3]
        if n>=g:
            t=f-n-1;total+=(n-t)*get(s)
            w[s-3]=la(get(s-3),2*get(s-1)-get(s));n=t;s-=1
        else:
            a=n-h;total+=(g-2*a-1)*get(s-1)+(2*a-i+1)*get(s)
            wi=la(get(s-3),2*get(s-1)-get(s))
            we=la(get(s-4),2*get(s-2)-get(s-1))
            w[s-3]=wi;w[s-4]=we;n=a;s-=2
    if n==1:total+=get(3)
    if n==2:total+=2*get(4)
    if n==3:total+=get(3)+2*get(5)
    return total/F[j]

def boundary_checks():
    for k in range(-1,34):
        # U/L endpoint: L equals two consecutive U folds exactly.
        x=c(k+1);y,a=fold_geom(x,k,'U');z,b=fold_geom(y,k+1,'U');z2,d=fold_geom(x,k,'L')
        assert y==c(k+2) and z==z2==c(k+3) and {**a,**b}==d
        # largest-target boundary: same residual and same nonzero cost.
        x=c(k)/2;y,a=fold_geom(x,k,'L');z,b=fold_geom(x,k+1,'U')
        assert y==z==c(k+3)/2
        assert a[k]==A() and a[k+1]==b[k+1]==c(k+2)
    # exact interval, fixed point and pure jump-two transform
    lo=1-1/(2*phi);hi=phi/2;zstar=phi*phi/(1+phi*phi)
    assert lo<zstar<hi and phi*phi*(1-zstar)==zstar
    assert phi*phi*(1-lo)==hi and phi*phi*(1-hi)==A(Q(1,2))
    # positive prefactor lower bound near the threshold departure
    eps=(c(5)-c(4)/2)/2
    assert eps>A() and c(4)/2+eps<c(5)
    assert c(4)+2*c(5)==c(3)+c(5)
    return zstar,lo,hi


def main():
    zstar,lo,hi=boundary_checks()
    print('exact field identities PASS; zero location',float(zstar))
    for k in range(-1,8):
        for x in [c(k)/2,c(k+1)]:
            # Different admissible runs can stop at slightly different final
            # scales, so residual truncation error is expected, not a proof.
            a=profile(x,60,policy=0);b=profile(x,60,policy=1)
            print('tie',k,float(x), 'difference',abs(a-b))
    assert profile(zstar,70)==0
    F=[0,1]
    for _ in range(55):F.append(F[-1]+F[-2])
    nn={3:1,4:2};psi=-1/phi
    for j in range(5,51):
        nn[j]=F[j]-1-nn[j-2]
        assert F[j-1]<=nn[j] and 2*nn[j]<F[j+1]
        assert discrete_log(nn[j],j)==0
        j0=3 if j%2 else 4;C=Q(1,10) if j%2 else Q(3,10)
        assert A(Q(2*nn[j]+1,2))-zstar*F[j]==psi**j/5+((-1)**((j-j0)//2))*C
    print("46 exact zero-size recurrences and closed offset identities PASS")
    for z in [A(Q(j,100)) for j in range(50,62)]+[1/phi]:
        assert abs(profile(z,100,{1:1.},True)-float(2*z-1/phi))<1e-4
    print("tropical departure linear segment diagnostics PASS")
    rng=Random(5);F=[0,1]
    for _ in range(65):F.append(F[-1]+F[-2])
    for j in [16,24,32,40,48,56]:
        ns=[F[j-1]-1,F[j]-1]+[rng.randint(F[j-1],F[j]-2) for _ in range(16)]
        err=max(abs(discrete_log(n,j)-profile(A(Q(2*n+1,2*F[j])),80)) for n in ns)
        print('j',j,'max sampled absolute profile error',err)
    print('zero cusp diagnostic: delta, normalized H, terminal z, tropical ratio')
    gamma=1-log(2)/(2*log(float(phi)))
    B=0.;
    for m in range(1,15):
        B=la(0.,2*B)
        # Choose a fixed departing z in [1/2,lo), then preimage m times.
        z=A(Q(3,5));delta=(z-zstar)*(-phi*phi)**(-m);t=zstar+delta
        value=profile(t,80);trop=profile(z,60,{1:1.},True)
        print(m,float(delta),value/abs(float(delta))**gamma,float(z),value/(float(c(2*m))*B),trop)

if __name__=='__main__':main()
